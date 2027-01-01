"use client";
import { startTransition, useActionState, useState } from "react";
import shrink from "@/lib/shrink";
import { saveExercise } from "../actions";
import { SUBJECTS, LEVELS } from "@/lib/data";

export default function ExerciseForm({ exercise: e, imageSrc }) {
  const [image, setImage] = useState("");
  const [imageError, setImageError] = useState("");
  const [loading, setLoading] = useState(false);

  async function pick(ev) {
    const input = ev.target;
    setImage(""); setImageError("");
    if (!input.files[0]) return;
    setLoading(true);
    try { setImage(await shrink(input.files[0])); }
    catch { input.value = ""; setImageError("No se pudo usar esa imagen. Prueba con una foto JPG o PNG."); }
    setLoading(false);
  }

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
      <label>Momento<select name="momento" defaultValue={e?.momento ?? 1}>
        {["General", "Momento 1", "Momento 2", "Momento 3"].map((t, i) => <option key={t} value={i}>{t}</option>)}
      </select></label>
      <label>Nivel<input name="nivel" type="number" min="1" max="6" required defaultValue={e?.nivel ?? 1} /></label>
      <label>Unidad o tema<input name="unidad" defaultValue={e?.unidad} /></label>
      <label>Título<input name="title" required defaultValue={e?.title} /></label>
      <label>Enunciado<textarea name="statement" required rows={3} defaultValue={e?.statement} /></label>
      <label>Pista<input name="hint" defaultValue={e?.hint} /></label>
      <label>Solución (un paso por línea)<textarea name="solution" rows={4} defaultValue={e?.solution} /></label>
      <input type="hidden" name="image" value={image} />
      {imageSrc && !image && <img src={imageSrc} alt="Imagen actual" className="figura" />}
      <label>Imagen (opcional)<input type="file" accept="image/*" onChange={pick} /></label>
      {image && <img src={image} alt="Vista previa" className="figura" />}
      {imageError && <p className="error" role="alert">{imageError}</p>}
      {imageSrc && !image && <label className="check"><input type="checkbox" name="removeImage" /> Quitar la imagen actual</label>}
      <label>Enlace del vídeo (YouTube o .mp4)<input name="video_url" defaultValue={e?.video_url} placeholder="https://youtu.be/…" /></label>
      {state?.error && <p className="error">{state.error}</p>}
      <button disabled={pending || loading}>{loading ? "Preparando imagen…" : pending ? "Guardando…" : "Guardar"}</button>
    </form>
  );
}
