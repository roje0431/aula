import Link from "next/link";
import { notFound } from "next/navigation";
import { q } from "@/lib/db";
import { requireUser } from "@/lib/auth";
import Guide from "./Guide";
import { AskForm } from "../../../preguntas/Forms";
import Rich from "@/lib/Rich";
import { toggleDone } from "../../../actions";

const youtubeId = (url) => url.match(/(?:youtu\.be\/|youtube\.com\/(?:watch\?(?:.*&)?v=|shorts\/|embed\/))([\w-]{11})/)?.[1];

export default async function Ejercicio({ params }) {
  const user = await requireUser();
  const id = Number((await params).id);
  if (!Number.isInteger(id) || id < 1 || id > 2147483647) notFound();
  const [e] = await q("select * from exercises where id=$1", [id]);
  if (!e || (user.role !== "profesor" && e.level !== user.level)) notFound();
  const done = (await q("select 1 from progress where user_id=$1 and exercise_id=$2", [user.id, id])).length > 0;
  const yt = youtubeId(e.video_url);
  return (<>
    <Link href={`/aula/${e.subject}?anio=${e.level}&momento=${e.momento}&nivel=${e.nivel}`}>← Ejercicios</Link>
    <h1>{e.title}</h1>
    <p className="muted">{[e.momento ? `Momento ${e.momento}` : "", e.nivel_titulo, e.codigo].filter(Boolean).join(" · ")}</p>
    <p><Rich text={e.statement} /></p>
    {e.image_url && <img src={e.image_url} alt="Figura del ejercicio" className="figura" />}
    {yt ? <iframe src={`https://www.youtube-nocookie.com/embed/${yt}`} title={e.title} allow="fullscreen; encrypted-media" allowFullScreen />
      : e.video_url ? <video src={e.video_url} controls playsInline preload="metadata" />
      : <div className="card">🎬 El vídeo de este ejercicio estará disponible pronto.</div>}
    <Guide key={e.id} hint={e.hint} solution={e.solution} />
    {user.role !== "profesor" && <AskForm key={`p${e.id}`} exerciseId={e.id} />}
    <form action={toggleDone}>
      <input type="hidden" name="id" value={e.id} />
      <button>{done ? "✅ Completado (desmarcar)" : "Marcar como completado"}</button>
    </form>
  </>);
}
