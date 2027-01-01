"use client";
import { useState } from "react";
import Rich from "@/lib/Rich";

function speak(text) {
  if (!window.speechSynthesis) return;
  speechSynthesis.cancel();
  const u = new SpeechSynthesisUtterance(text);
  u.lang = "es-ES";
  speechSynthesis.speak(u);
}

export default function Guide({ hint, solution, title = "👩‍🏫 Profesor guiado", intro = "Intenta resolverlo y pide ayuda solo cuando la necesites." }) {
  const items = [
    ...(hint ? [{ label: "Pista", text: hint }] : []),
    ...solution.split("\n").map((t) => t.replace(/^\s*\d+[.)]\s+/, "").trim()).filter(Boolean)
      .map((text, i) => ({ label: `Paso ${i + 1}`, text })),
  ];
  const [shown, setShown] = useState(0);
  if (!items.length) return null;
  const next = items[shown];
  return (
    <section>
      <h2 className="unit">{title}</h2>
      {intro && <p className="muted">{intro}</p>}
      <div aria-live="polite">
        {items.slice(0, shown).map((it) => <div className="msg" key={it.label}>
          <b>{it.label}</b>
          <div><Rich text={it.text} /></div>
          <button type="button" className="link" onClick={() => speak(it.text.replace(/[$\\{}]/g, " "))}>🔊 Escuchar</button>
        </div>)}
      </div>
      <p>{next
        ? <button type="button" onClick={() => setShown(shown + 1)}>{next.label === "Pista" ? "Dame una pista" : `Ver ${next.label.toLowerCase()}`}</button>
        : <button type="button" onClick={() => setShown(0)}>Volver a empezar</button>}</p>
    </section>
  );
}
