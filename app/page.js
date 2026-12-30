import Link from "next/link";
import { redirect } from "next/navigation";
import { currentUser } from "@/lib/auth";
import { SUBJECTS } from "@/lib/data";

export default async function Home() {
  if (await currentUser()) redirect("/aula");
  return (<>
    <section className="hero">
      <h1>Tu próximo paso, más lejos.</h1>
      <p>Ejercicios de matemáticas, física y química explicados en vídeo, de 1er año a la universidad.</p>
      <Link className="btn" href="/registro">Crear mi cuenta</Link>
    </section>
    <div className="grid">
      {Object.values(SUBJECTS).map((s) => <div className="card" key={s.name}><div className="big">{s.icon}</div><b>{s.name}</b></div>)}
    </div>
  </>);
}
