import Link from "next/link";
import { notFound } from "next/navigation";
import { q } from "@/lib/db";
import { requireUser } from "@/lib/auth";
import { SUBJECTS, LEVELS, levelName } from "@/lib/data";

export default async function Materia({ params, searchParams }) {
  const user = await requireUser();
  const { materia } = await params;
  if (!Object.hasOwn(SUBJECTS, materia)) notFound();
  const asked = Number((await searchParams).anio);
  const level = Number.isInteger(asked) && asked >= 1 && asked <= 7 ? asked : user.level;
  const list = await q(
    `select e.id, e.title, e.video_url, p.user_id is not null as done
     from exercises e left join progress p on p.exercise_id=e.id and p.user_id=$1
     where e.subject=$2 and e.level=$3 order by e.id`, [user.id, materia, level]);
  return (<>
    <Link href="/aula">← Materias</Link>
    <h1>{SUBJECTS[materia].icon} {SUBJECTS[materia].name}</h1>
    <div className="tabs">
      {LEVELS.map((l, i) => <Link key={l} href={`?anio=${i + 1}`} className={level === i + 1 ? "on" : ""}>{l}</Link>)}
    </div>
    {!list.length && <p>Todavía no hay ejercicios para {levelName(level)}.</p>}
    <div className="grid">
      {list.map((e, i) => <Link className="card" key={e.id} href={`/aula/ejercicio/${e.id}`}>
        <div className="muted">Ejercicio {i + 1} {e.done && "· ✅ Completado"}</div>
        <b>{e.title}</b>
        <div className="muted">{e.video_url ? "▶ Con vídeo" : "Vídeo próximamente"}</div>
      </Link>)}
    </div>
  </>);
}
