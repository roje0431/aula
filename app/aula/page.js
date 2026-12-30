import Link from "next/link";
import { q } from "@/lib/db";
import { requireUser } from "@/lib/auth";
import { SUBJECTS, levelName } from "@/lib/data";

export default async function Aula() {
  const user = await requireUser();
  const rows = await q(
    `select e.subject, count(*)::int as total, count(p.user_id)::int as done
     from exercises e left join progress p on p.exercise_id=e.id and p.user_id=$1
     where e.level=$2 group by e.subject`, [user.id, user.level]);
  return (<>
    <h1>Hola, {user.name}</h1>
    <p className="muted">{levelName(user.level)} · Elige una materia</p>
    <div className="grid">
      {Object.entries(SUBJECTS).map(([slug, s]) => {
        const r = rows.find((x) => x.subject === slug);
        return (<Link className="card" href={`/aula/${slug}`} key={slug}>
          <div className="big">{s.icon}</div><b>{s.name}</b>
          <div className="muted">{r?.done ?? 0} de {r?.total ?? 0} completados</div>
        </Link>);
      })}
    </div>
  </>);
}
