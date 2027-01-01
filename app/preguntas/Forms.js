"use client";
import Link from "next/link";
import { startTransition, useActionState, useState } from "react";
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

// Reduce la foto en el teléfono antes de enviarla
async function shrink(file) {
  const img = await createImageBitmap(file);
  for (let side = 1400; side >= 500; side -= 300) {
    const k = Math.min(1, side / Math.max(img.width, img.height));
    const canvas = document.createElement("canvas");
    canvas.width = Math.round(img.width * k);
    canvas.height = Math.round(img.height * k);
    const ctx = canvas.getContext("2d");
    ctx.fillStyle = "#fff";
    ctx.fillRect(0, 0, canvas.width, canvas.height);
    ctx.drawImage(img, 0, 0, canvas.width, canvas.height);
    const url = canvas.toDataURL("image/jpeg", 0.8);
    if (url.length <= 700000) return url;
  }
  throw new Error("muy grande");
}

export function AnswerForm({ id, answer, video, imageSrc }) {
  const [state, submit, pending] = useForm(answerQuestion);
  const [image, setImage] = useState("");
  const [imageError, setImageError] = useState("");
  const [loading, setLoading] = useState(false);

  async function pick(e) {
    const input = e.target;
    setImage(""); setImageError("");
    if (!input.files[0]) return;
    setLoading(true);
    try { setImage(await shrink(input.files[0])); }
    catch { input.value = ""; setImageError("No se pudo usar esa imagen. Prueba con una foto JPG o PNG."); }
    setLoading(false);
  }

  return (
    <form onSubmit={submit} className="answer">
      <input type="hidden" name="id" value={id} />
      <input type="hidden" name="image" value={image} />
      <label>Respuesta (un paso por línea)<textarea name="answer" rows={4} maxLength={4000} required defaultValue={answer ?? ""} /></label>
      <label>Imagen (opcional)<input type="file" accept="image/*" onChange={pick} /></label>
      {image && <img src={image} alt="Vista previa" className="figura" />}
      {imageError && <p className="error" role="alert">{imageError}</p>}
      {imageSrc && !image && <label className="check"><input type="checkbox" name="removeImage" /> Quitar la imagen actual</label>}
      <label>Enlace del vídeo (opcional)<input type="url" name="video" defaultValue={video} placeholder="https://youtu.be/…" /></label>
      {state?.error && <p className="error" role="alert">{state.error}</p>}
      {state?.ok && <p className="ok" role="status">Respuesta guardada.</p>}
      <button disabled={pending || loading}>{loading ? "Preparando imagen…" : pending ? "Guardando…" : answer ? "Corregir respuesta" : "Responder"}</button>
    </form>
  );
}
