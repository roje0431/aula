import Link from "next/link";
import { notFound } from "next/navigation";
import { q } from "@/lib/db";
import { requireUser } from "@/lib/auth";
import { SUBJECTS, levelName } from "@/lib/data";
import ExerciseForm from "./ExerciseForm";

export default async function Profesor({ searchParams }) {
  const user = await requireUser();
  if (user.role !== "profesor") notFound();
  const { editar, ok } = await searchParams;
  const list = await q("select * from exercises order by subject, level, id");
  const current = list.find((e) => e.id === Number(editar));
  return (<>
    <h1>Panel del profesor</h1>
    {ok && <p className="ok">Guardado.</p>}
    <ExerciseForm key={current?.id ?? "nuevo"} exercise={current} />
    <h2>Ejercicios ({list.length})</h2>
    {list.map((e) => <p key={e.id}>
      <Link href={`/profesor?editar=${e.id}`}>{e.title}</Link>
      <span className="muted"> · {SUBJECTS[e.subject].name} · {levelName(e.level)} {e.video_url ? "· ▶" : "· sin vídeo"}</span>
    </p>)}
  </>);
}
