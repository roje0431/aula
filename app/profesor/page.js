import Link from "next/link";
import { notFound } from "next/navigation";
import { q } from "@/lib/db";
import { requireUser } from "@/lib/auth";
import { SUBJECTS, LEVELS } from "@/lib/data";
import ExerciseForm from "./ExerciseForm";
import { exerciseImage } from "@/lib/image";

export default async function Profesor({ searchParams }) {
  const user = await requireUser();
  if (user.role !== "profesor") notFound();
  const { editar, ok, materia, anio, momento } = await searchParams;
  const id = Number(editar);
  const [current] = Number.isInteger(id) && id > 0 && id <= 2147483647 ? await q("select * from exercises where id=$1", [id]) : [];
  const subject = Object.hasOwn(SUBJECTS, materia ?? "") ? materia : current?.subject ?? "matematicas";
  const pick = (v, min, max, def) => (v !== undefined && Number.isInteger(+v) && +v >= min && +v <= max ? +v : def);
  const level = pick(anio, 1, 7, current?.level ?? user.level);
  const m = pick(momento, 0, 3, current?.momento ?? 1);
  const list = await q(
    "select id, title, codigo, nivel, video_url from exercises where subject=$1 and level=$2 and momento=$3 order by nivel, unidad, codigo, id",
    [subject, level, m]);
  const base = `materia=${subject}&anio=${level}&momento=${m}`;
  return (<>
    <h1>Panel del profesor</h1>
    {ok && <p className="ok">Guardado.</p>}
    <ExerciseForm key={current?.id ?? "nuevo"} exercise={current} imageSrc={current ? exerciseImage(current) : ""} />
    <h2>Buscar ejercicios</h2>
    <form className="box" method="get">
      <label>Materia<select key={subject} name="materia" defaultValue={subject}>
        {Object.entries(SUBJECTS).map(([k, s]) => <option key={k} value={k}>{s.name}</option>)}
      </select></label>
      <label>Año<select key={level} name="anio" defaultValue={level}>
        {LEVELS.map((l, i) => <option key={l} value={i + 1}>{l}</option>)}
      </select></label>
      <label>Momento<select key={m} name="momento" defaultValue={m}>
        {["General", "Momento 1", "Momento 2", "Momento 3"].map((t, i) => <option key={t} value={i}>{t}</option>)}
      </select></label>
      <button>Ver</button>
    </form>
    <p>{list.length} ejercicios</p>
    {list.map((e) => <p key={e.id}>
      <Link href={`/profesor?${base}&editar=${e.id}`}>{e.codigo} {e.title}</Link>
      <span className="muted"> · Nivel {e.nivel} {e.video_url ? "· ▶" : ""} · </span>
      <Link href={`/aula/ejercicio/${e.id}`}>ver</Link>
    </p>)}
  </>);
}
