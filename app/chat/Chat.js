"use client";
import { useState } from "react";
import { ask } from "./actions";

function speak(text) {
  if (!window.speechSynthesis) return;
  speechSynthesis.cancel();
  const u = new SpeechSynthesisUtterance(text);
  u.lang = "es-ES";
  speechSynthesis.speak(u);
}

export default function Chat() {
  const [msgs, setMsgs] = useState([]);
  const [text, setText] = useState("");
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);

  async function send(e) {
    e.preventDefault();
    const question = text.trim();
    if (!question || busy) return;
    const next = [...msgs, { role: "user", content: question }];
    setMsgs(next); setText(""); setError(""); setBusy(true);
    const res = await ask(next).catch(() => ({ error: "Sin conexión. Intenta de nuevo." }));
    if (res.answer) setMsgs([...next, { role: "assistant", content: res.answer }]);
    else { setMsgs(msgs); setText(question); setError(res.error); }
    setBusy(false);
  }

  return (<>
    <div aria-live="polite">
      {msgs.map((m, i) => <div key={i} className={`msg ${m.role}`}>
        <div className="pre">{m.content}</div>
        {m.role === "assistant" && <button type="button" className="link" onClick={() => speak(m.content)}>🔊 Escuchar</button>}
      </div>)}
      {busy && <p className="muted">Escribiendo…</p>}
    </div>
    <form className="box" onSubmit={send}>
      <label>Tu pregunta<textarea value={text} onChange={(e) => setText(e.target.value)} rows={3} maxLength={2000} required /></label>
      {error && <p className="error" role="alert">{error}</p>}
      <button disabled={busy}>Enviar</button>
    </form>
  </>);
}
