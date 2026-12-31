"use client";
import Link from "next/link";
import { startTransition, useActionState } from "react";
import { sendQuestion, answerQuestion } from "./actions";

// onSubmit evita que se borre lo escrito cuando hay un error
function useForm(serverAction) {
  const [state, action, pending] = useActionState(async (prev, data) => serverAction(prev, data), null);
  const submit = (e) => {
    e.preventDefault();
    const form = e.currentTarget;
    const data = new FormData(form);
    startTransition(() => action(data));
  };
  return [state, submit, pending];
}

export function AskForm({ exerciseId }) {
  const [state, submit, pending] = useForm(sendQuestion);
  if (state?.ok) return <p className="ok" role="status">Pregunta enviada. Verás la respuesta en <Link href="/preguntas">Mis preguntas</Link>.</p>;
  return (
    <details>
      <summary>✋ Preguntar al profesor</summary>
      <form className="box" onSubmit={submit}>
        <input type="hidden" name="exercise" value={exerciseId} />
        <label>¿Qué no entendiste?<textarea name="body" rows={3} maxLength={1000} required /></label>
        {state?.error && <p className="error" role="alert">{state.error}</p>}
        <button disabled={pending}>{pending ? "Enviando…" : "Enviar pregunta"}</button>
      </form>
    </details>
  );
}

export function AnswerForm({ id, answer }) {
  const [state, submit, pending] = useForm(answerQuestion);
  return (
    <form onSubmit={submit}>
      <input type="hidden" name="id" value={id} />
      <label>Respuesta<textarea name="answer" rows={3} maxLength={4000} required defaultValue={answer ?? ""} /></label>
      {state?.error && <p className="error" role="alert">{state.error}</p>}
      {state?.ok && <p className="ok" role="status">Respuesta guardada.</p>}
      <button disabled={pending}>{answer ? "Corregir respuesta" : "Responder"}</button>
    </form>
  );
}
