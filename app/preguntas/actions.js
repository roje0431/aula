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
  const video = String(form.get("video") ?? "").trim();
  if (video && (!/^https:\/\/\S+$/.test(video) || video.length > 500)) return { error: "El vídeo debe ser un enlace que empiece por https://" };
  const image = String(form.get("image") ?? "");
  if (image && (image.length > 700000 || !/^data:image\/jpeg;base64,[A-Za-z0-9+/]+=*$/.test(image))) return { error: "La imagen no es válida o es muy grande." };
  const id = Number(form.get("id"));
  if (!Number.isInteger(id) || id < 1 || id > 2147483647) return { error: "Pregunta no encontrada." };
  // Sin imagen nueva se conserva la anterior, salvo que se pida quitarla
  await q(`update questions set answer=$1, answer_video=$2,
    answer_image = case when $3 <> '' then $3 when $4 then null else answer_image end, answered_at=now() where id=$5`,
    [answer, video, image, form.get("removeImage") === "on", id]);
  revalidatePath("/preguntas");
  return { ok: true };
}
