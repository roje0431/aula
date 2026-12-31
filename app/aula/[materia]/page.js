import Link from "next/link";
import { notFound } from "next/navigation";
import { q } from "@/lib/db";
import { requireUser } from "@/lib/auth";
import { SUBJECTS, LEVELS, levelName } from "@/lib/data";
import Rich from "@/lib/Rich";

const momentName = (m) => (m ? `Momento ${m}` : "General");

export default async function Materia({ params, searchParams }) {
  const user = await requireUser();
  const { materia } = await params;
  if (!Object.hasOwn(SUBJECTS, materia)) notFound();
  const sp = await searchParams;
  const asked = Number(sp.anio);
  // El alumno solo ve su año; el profesor puede elegir
  const level = user.role === "profesor" && asked >= 1 && asked <= 7 && Number.isInteger(asked) ? asked : user.level;
  const combos = await q("select distinct momento, nivel from exercises where subject=$1 and level=$2 order by 1,2", [materia, level]);
  const moments = [...new Set(combos.map((c) => c.momento))].sort((a, b) => (a || 9) - (b || 9));
  const moment = moments.includes(Number(sp.momento)) ? Number(sp.momento) : moments[0];
  const niveles = combos.filter((c) => c.momento === moment).map((c) => c.nivel);
  const nivel = niveles.includes(Number(sp.nivel)) ? Number(sp.nivel) : niveles[0];
  const list = combos.length ? await q(
    `select e.id, e.title, e.statement, e.unidad, e.codigo, e.video_url, p.user_id is not null as done
     from exercises e left join progress p on p.exercise_id=e.id and p.user_id=$1
     where e.subject=$2 and e.level=$3 and e.momento=$4 and e.nivel=$5 order by e.unidad, e.codigo, e.id`,
    [user.id, materia, level, moment, nivel]) : [];
  const units = [...new Set(list.map((e) => e.unidad))].sort((a, b) => a.localeCompare(b, "es", { numeric: true }));
  const href = (m, n) => `?anio=${level}&momento=${m}${n ? `&nivel=${n}` : ""}`;
  return (<>
    <Link href="/aula">← Materias</Link>
    <h1>{SUBJECTS[materia].icon} {SUBJECTS[materia].name}</h1>
    <p className="muted">{levelName(level)}</p>
    {user.role === "profesor" && <div className="tabs">
      {LEVELS.map((l, i) => <Link key={l} href={`?anio=${i + 1}`} className={level === i + 1 ? "on" : ""}>{l}</Link>)}
    </div>}
    {!combos.length ? <p>Todavía no hay ejercicios de esta materia para {levelName(level)}.</p> : (<>
      <div className="tabs">{moments.map((m) => <Link key={m} href={href(m)} className={m === moment ? "on" : ""}>{momentName(m)}</Link>)}</div>
      <div className="tabs">{niveles.map((n) => <Link key={n} href={href(moment, n)} className={n === nivel ? "on" : ""}>Nivel {n}</Link>)}</div>
    </>)}
    {units.map((u) => <section key={u}>
      {u && <h2 className="unit">{u}</h2>}
      <div className="grid">
        {list.filter((e) => e.unidad === u).map((e) => <Link className="card" key={e.id} href={`/aula/ejercicio/${e.id}`}>
          <div className="muted">{e.codigo} {e.done && "· ✅ Completado"}</div>
          <b>{e.title}</b>
          <div className="resumen"><Rich text={e.statement} /></div>
          {e.video_url && <div className="muted">▶ Con vídeo</div>}
        </Link>)}
      </div>
    </section>)}
  </>);
}
