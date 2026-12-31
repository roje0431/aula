"use server";
import { revalidatePath } from "next/cache";
import { q } from "@/lib/db";
import { requireUser } from "@/lib/auth";

const MAX_PENDING = 5;

export async function sendQuestion(_, form) {
  const user = await requireUser();
  const body = String(form.get("body") ?? "").trim();
  const id = Number(form.get("exercise"));
  if (!body || body.length > 1000) return { error: "Escribe tu pregunta (máximo 1000 caracteres)." };
  const rows = await q(
    `insert into questions(user_id, exercise_id, body)
     select $1::int, (select id from exercises where id=$2), $3
     where (select count(*) from questions where user_id=$1::int and answer is null) < $4 returning id`,
    [user.id, Number.isInteger(id) && id > 0 && id <= 2147483647 ? id : null, body, MAX_PENDING]);
  if (!rows.length) return { error: `Ya tienes ${MAX_PENDING} preguntas sin responder. Espera la respuesta del profesor.` };
  revalidatePath("/preguntas");
  return { ok: true };
}

export async function answerQuestion(_, form) {
  const user = await requireUser();
  if (user.role !== "profesor") return { error: "Solo el profesor puede responder." };
  const answer = String(form.get("answer") ?? "").trim();
  if (!answer || answer.length > 4000) return { error: "Escribe la respuesta (máximo 4000 caracteres)." };
  await q("update questions set answer=$1, answered_at=now() where id=$2", [answer, Number(form.get("id"))]);
  revalidatePath("/preguntas");
  return { ok: true };
}
