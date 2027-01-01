import { notFound } from "next/navigation";
import { requireUser } from "@/lib/auth";
import Chat from "./Chat";
import { confirmAdult } from "./actions";

export const maxDuration = 60;

export default async function Page() {
  const user = await requireUser();
  if (user.level !== 7 && user.role !== "profesor") notFound();
  return (<>
    <h1>🤖 Chat con IA</h1>
    <p className="muted">Es una inteligencia artificial y puede equivocarse. No escribas datos personales.</p>
    {user.role === "profesor" || user.adult ? <Chat /> : (
      <form className="box" action={confirmAdult}>
        <label className="check"><input type="checkbox" name="adult" required /> Confirmo que tengo 18 años o más</label>
        <button>Entrar al chat</button>
      </form>
    )}
  </>);
}
