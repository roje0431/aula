import Link from "next/link";
import { q } from "@/lib/db";
import { requireUser } from "@/lib/auth";
import { levelName } from "@/lib/data";
import Rich from "@/lib/Rich";
import Video from "@/lib/Video";
import Guide from "../aula/ejercicio/[id]/Guide";
import { AnswerForm } from "./Forms";

export default async function Preguntas() {
  const user = await requireUser();
  const teacher = user.role === "profesor";
  const list = await q(
    `select p.id, p.body, p.answer, p.answer_video, md5(p.answer_image) as img, p.exercise_id, u.name, u.level, e.title, e.codigo, e.statement
     from questions p join users u on u.id=p.user_id left join exercises e on e.id=p.exercise_id
     ${teacher ? "" : "where p.user_id=$1"}
     order by ${teacher ? "(p.answer is not null), p.created_at" : "p.created_at desc"} limit 100`,
    teacher ? [] : [user.id]);
  return (<>
    <h1>{teacher ? "Preguntas de los alumnos" : "Mis preguntas"}</h1>
    {!list.length && <p>{teacher ? "No hay preguntas todavía." : "Aún no has preguntado. Abre un ejercicio y usa “Preguntar al profesor”."}</p>}
    {list.map((p) => {
      const imageSrc = p.img ? `/preguntas/imagen/${p.id}?v=${p.img}` : "";
      const reply = p.answer && (<>
        {imageSrc && <img src={imageSrc} alt="Imagen del profesor" className="figura" loading="lazy" />}
        {p.answer_video && <Video url={p.answer_video} title="Vídeo del profesor" />}
        <Guide key={p.answer} solution={p.answer} title="👩‍🏫 Respuesta del profesor" intro="Míralo paso a paso y escúchalo." />
      </>);
      return <article className="msg" key={p.id}>
      {teacher && <div className="muted">{p.name} · {levelName(p.level)} · {p.answer ? "Respondida" : "⏳ Pendiente"}</div>}
      {p.title && <div><Link href={`/aula/ejercicio/${p.exercise_id}`}>{p.codigo} {p.title}</Link></div>}
      {teacher && p.statement && <div className="muted"><Rich text={p.statement} /></div>}
      <p className="pre"><b>Pregunta: </b>{p.body}</p>
      {teacher ? <>
          {reply && <details><summary>Ver como la ve el alumno</summary>{reply}</details>}
          <AnswerForm id={p.id} answer={p.answer} video={p.answer_video} imageSrc={imageSrc} />
        </>
        : reply || <p className="muted">⏳ Esperando respuesta</p>}
    </article>;
    })}
  </>);
}
