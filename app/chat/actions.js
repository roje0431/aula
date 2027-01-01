"use server";
import { revalidatePath } from "next/cache";
import { q } from "@/lib/db";
import { requireUser } from "@/lib/auth";

const STUDENT_LIMIT = Number(process.env.CHAT_DAILY_LIMIT || 10);
const TOTAL_LIMIT = Number(process.env.CHAT_TOTAL_DAILY_LIMIT || 100);
const allowed = (u) => u.role === "profesor" || (u.level === 7 && u.adult);

export async function confirmAdult(form) {
  const user = await requireUser();
  if (user.level === 7 && form.get("adult") === "on") await q("update users set adult=true where id=$1", [user.id]);
  revalidatePath("/chat");
}

export async function ask(history) {
  const user = await requireUser();
  if (!allowed(user)) return { error: "El chat es solo para universitarios mayores de 18 años." };
  if (!process.env.GROQ_API_KEY) return { error: "El chat aún no está activado." };

  const messages = (Array.isArray(history) ? history.slice(-7) : [])
    .filter((m) => ["user", "assistant"].includes(m?.role) && typeof m.content === "string" && m.content.trim())
    .map((m) => ({ role: m.role, content: m.content.slice(0, 2000) }));
  if (messages.at(-1)?.role !== "user") return { error: "Escribe tu pregunta." };

  const [{ total }] = await q("select coalesce(sum(n),0)::int as total from chat_usage where day=current_date");
  if (total >= TOTAL_LIMIT) return { error: "El chat alcanzó su límite de hoy. Vuelve mañana." };
  const used = await q(
    `insert into chat_usage(user_id,day,n) values($1,current_date,1)
     on conflict(user_id,day) do update set n=chat_usage.n+1 where chat_usage.n < $2 returning n`,
    [user.id, STUDENT_LIMIT]);
  if (!used.length) return { error: `Llegaste a tus ${STUDENT_LIMIT} preguntas de hoy.` };

  const system = `Eres un tutor universitario de matemáticas, física y química. Eres una inteligencia artificial.
Responde en español, paso a paso y de forma breve. Trata solo temas académicos.
Escribe en texto simple, sin Markdown, tablas ni LaTeX; usa símbolos como ², √, ×, ÷, ∫.
Si no estás seguro, dilo. No des instrucciones para experimentos o sustancias peligrosas.
Si alguien expresa que está en peligro o piensa en hacerse daño, respóndele con calidez y pídele que hable ya con alguien de confianza o llame a emergencias.`;

  try {
    const res = await fetch(`${process.env.GROQ_BASE_URL || "https://api.groq.com/openai/v1"}/chat/completions`, {
      method: "POST",
      headers: { Authorization: `Bearer ${process.env.GROQ_API_KEY}`, "Content-Type": "application/json" },
      body: JSON.stringify({
        model: process.env.GROQ_MODEL || "openai/gpt-oss-120b",
        messages: [{ role: "system", content: system }, ...messages],
        max_completion_tokens: 1500,
      }),
      signal: AbortSignal.timeout(45000),
    });
    if (!res.ok) throw new Error(`Groq ${res.status}`);
    const answer = (await res.json()).choices?.[0]?.message?.content?.trim();
    if (!answer) throw new Error("respuesta vacía");
    return { answer };
  } catch (err) {
    console.error("chat:", err.message);
    await q("update chat_usage set n=n-1 where user_id=$1 and day=current_date", [user.id]);
    return { error: "No pude responder ahora. Espera un minuto e intenta de nuevo." };
  }
}
