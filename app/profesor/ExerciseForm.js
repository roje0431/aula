"use client";
import { startTransition, useActionState } from "react";
import { saveExercise } from "../actions";
import { SUBJECTS, LEVELS } from "@/lib/data";

export default function ExerciseForm({ exercise: e }) {
  const [state, action, pending] = useActionState(saveExercise, null);
  const submit = (ev) => {
    ev.preventDefault();
    const data = new FormData(ev.currentTarget);
    startTransition(() => action(data));
  };
  return (
    <form className="box" onSubmit={submit}>
      <b>{e ? "Editar ejercicio" : "Nuevo ejercicio"}</b>
      <input type="hidden" name="id" value={e?.id ?? ""} />
      <label>Materia<select name="subject" defaultValue={e?.subject ?? "matematicas"}>
        {Object.entries(SUBJECTS).map(([k, s]) => <option key={k} value={k}>{s.name}</option>)}
      </select></label>
      <label>Año<select name="level" defaultValue={e?.level ?? 1}>
        {LEVELS.map((l, i) => <option key={l} value={i + 1}>{l}</option>)}
      </select></label>
      <label>Título<input name="title" required defaultValue={e?.title} /></label>
      <label>Enunciado<textarea name="statement" required rows={3} defaultValue={e?.statement} /></label>
      <label>Pista<input name="hint" defaultValue={e?.hint} /></label>
      <label>Solución (un paso por línea)<textarea name="solution" rows={4} defaultValue={e?.solution} /></label>
      <label>Enlace del vídeo (YouTube o .mp4)<input name="video_url" defaultValue={e?.video_url} placeholder="https://youtu.be/…" /></label>
      {state?.error && <p className="error">{state.error}</p>}
      <button disabled={pending}>{pending ? "Guardando…" : "Guardar"}</button>
    </form>
  );
}
