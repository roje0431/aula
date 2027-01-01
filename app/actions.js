"use server";
import bcrypt from "bcryptjs";
import { cookies } from "next/headers";
import { redirect } from "next/navigation";
import { revalidatePath } from "next/cache";
import { q } from "@/lib/db";
import { createSession, requireUser } from "@/lib/auth";
import { SUBJECTS } from "@/lib/data";
import { validImage } from "@/lib/image";

const str = (f, k) => String(f.get(k) ?? "").trim();
const validLevel = (n) => Number.isInteger(n) && n >= 1 && n <= 7;

export async function register(_, form) {
  const name = str(form, "name");
  const email = str(form, "email").toLowerCase();
  const password = String(form.get("password") ?? "");
  const level = Number(form.get("level"));
  if (name.length < 2 || name.length > 80) return { error: "Escribe tu nombre." };
  if (!/^\S+@\S+\.\S+$/.test(email)) return { error: "Correo no válido." };
  if (password.length < 8 || password.length > 72) return { error: "La contraseña debe tener entre 8 y 72 caracteres." };
  if (!validLevel(level)) return { error: "Elige tu año." };
  const adult = level === 7 && form.get("adult") === "on";
  const hash = await bcrypt.hash(password, 10);
  const [u] = await q(
    "insert into users(name,email,password_hash,level,adult) values($1,$2,$3,$4,$5) on conflict(email) do nothing returning id",
    [name, email, hash, level, adult]);
  if (!u) return { error: "Ese correo ya está registrado." };
  await createSession(u.id);
  redirect("/aula");
}

export async function login(_, form) {
  const email = str(form, "email").toLowerCase();
  const password = String(form.get("password") ?? "");
  const [u] = await q("select id, password_hash, locked_until > now() as locked from users where email=$1", [email]);
  if (u?.locked) return { error: "Demasiados intentos. Espera 15 minutos." };
  if (!u || !(await bcrypt.compare(password, u.password_hash))) {
    if (u) await q(
      `update users set failed = case when failed >= 4 then 0 else failed + 1 end,
       locked_until = case when failed >= 4 then now() + interval '15 minutes' else null end where id=$1`, [u.id]);
    return { error: "Correo o contraseña incorrectos." };
  }
  await q("update users set failed=0, locked_until=null where id=$1", [u.id]);
  await createSession(u.id);
  redirect("/aula");
}

export async function logout() {
  (await cookies()).delete("session");
  redirect("/");
}

export async function toggleDone(form) {
  const user = await requireUser();
  const id = Number(form.get("id"));
  const removed = await q("delete from progress where user_id=$1 and exercise_id=$2 returning 1", [user.id, id]);
  if (!removed.length) await q("insert into progress(user_id,exercise_id) values($1,$2) on conflict do nothing", [user.id, id]);
  revalidatePath(`/aula/ejercicio/${id}`);
}

export async function saveExercise(_, form) {
  const user = await requireUser();
  if (user.role !== "profesor") return { error: "Solo el profesor puede hacer esto." };
  const id = Number(form.get("id")) || null;
  const subject = str(form, "subject");
  const level = Number(form.get("level"));
  const title = str(form, "title"), statement = str(form, "statement");
  const solution = str(form, "solution"), video = str(form, "video_url"), hint = str(form, "hint");
  if (!SUBJECTS[subject] || !validLevel(level) || !title || !statement) return { error: "Completa materia, año, título y enunciado." };
  if (video && !/^(https:\/\/|\/videos\/)/.test(video)) return { error: "El vídeo debe ser un enlace https://" };
  const momento = Number(form.get("momento")), nivel = Number(form.get("nivel"));
  if (![0, 1, 2, 3].includes(momento) || !Number.isInteger(nivel) || nivel < 1 || nivel > 6) return { error: "Revisa el momento y el nivel." };
  const image = String(form.get("image") ?? "");
  if (!validImage(image)) return { error: "La imagen no es válida o es muy grande." };
  const data = [subject, level, title, statement, solution, video, hint, momento, nivel, `Nivel ${nivel}`, str(form, "unidad")];
  let savedId = id;
  if (id) await q("update exercises set subject=$1,level=$2,title=$3,statement=$4,solution=$5,video_url=$6,hint=$7,momento=$8,nivel=$9,nivel_titulo=case when nivel=$9 then nivel_titulo else $10 end,unidad=$11 where id=$12", [...data, id]);
  else [{ id: savedId }] = await q("insert into exercises(subject,level,title,statement,solution,video_url,hint,momento,nivel,nivel_titulo,unidad) values($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11) returning id", data);
  if (image) await q("update exercises set image_data=$1 where id=$2", [image, savedId]);
  else if (form.get("removeImage") === "on") await q("update exercises set image_data=null, image_url='' where id=$1", [savedId]);
  revalidatePath("/profesor");
  redirect(`/profesor?ok=1&editar=${savedId}`);
}
