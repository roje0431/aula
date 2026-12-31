import Link from "next/link";
import { q } from "@/lib/db";
import { requireUser } from "@/lib/auth";
import { levelName } from "@/lib/data";
import Rich from "@/lib/Rich";
import { AnswerForm } from "./Forms";

export default async function Preguntas() {
  const user = await requireUser();
  const teacher = user.role === "profesor";
  const list = await q(
    `select p.id, p.body, p.answer, p.exercise_id, u.name, u.level, e.title, e.codigo, e.statement
     from questions p join users u on u.id=p.user_id left join exercises e on e.id=p.exercise_id
     ${teacher ? "" : "where p.user_id=$1"}
     order by ${teacher ? "(p.answer is not null), p.created_at" : "p.created_at desc"} limit 100`,
    teacher ? [] : [user.id]);
  return (<>
    <h1>{teacher ? "Preguntas de los alumnos" : "Mis preguntas"}</h1>
    {!list.length && <p>{teacher ? "No hay preguntas todavía." : "Aún no has preguntado. Abre un ejercicio y usa “Preguntar al profesor”."}</p>}
    {list.map((p) => <article className="msg" key={p.id}>
      {teacher && <div className="muted">{p.name} · {levelName(p.level)} · {p.answer ? "Respondida" : "⏳ Pendiente"}</div>}
      {p.title && <div><Link href={`/aula/ejercicio/${p.exercise_id}`}>{p.codigo} {p.title}</Link></div>}
      {teacher && p.statement && <div className="muted"><Rich text={p.statement} /></div>}
      <p className="pre"><b>Pregunta: </b>{p.body}</p>
      {teacher ? <AnswerForm id={p.id} answer={p.answer} />
        : p.answer ? <p className="pre"><b>👩‍🏫 Profesor: </b>{p.answer}</p>
        : <p className="muted">⏳ Esperando respuesta</p>}
    </article>)}
  </>);
}
