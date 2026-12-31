"use client";
import Link from "next/link";
import { startTransition, useActionState } from "react";
import { login, register } from "./actions";
import { LEVELS } from "@/lib/data";

export default function AuthForm({ mode }) {
  const isNew = mode === "registro";
  const [state, action, pending] = useActionState(isNew ? register : login, null);
  // onSubmit evita que se borren los campos cuando hay un error
  const submit = (e) => {
    e.preventDefault();
    const data = new FormData(e.currentTarget);
    startTransition(() => action(data));
  };
  return (
    <form className="box" onSubmit={submit}>
      <h1>{isNew ? "Crear cuenta" : "Ingresar"}</h1>
      {isNew && <label>Nombre<input name="name" required autoComplete="name" /></label>}
      <label>Correo<input name="email" type="email" required autoComplete="email" /></label>
      <label>Contraseña<input name="password" type="password" required minLength={isNew ? 8 : 1} autoComplete={isNew ? "new-password" : "current-password"} /></label>
      {isNew && <label>Año que cursas
        <select name="level" required defaultValue="">
          <option value="" disabled>Elige…</option>
          {LEVELS.map((l, i) => <option key={l} value={i + 1}>{l}</option>)}
        </select></label>}
      {state?.error && <p className="error" role="alert">{state.error}</p>}
      <button disabled={pending}>{pending ? "Un momento…" : isNew ? "Registrarme" : "Entrar"}</button>
      <Link href={isNew ? "/login" : "/registro"}>{isNew ? "Ya tengo cuenta" : "Soy nuevo, quiero registrarme"}</Link>
    </form>
  );
}
