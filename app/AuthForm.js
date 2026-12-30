"use client";
import Link from "next/link";
import { startTransition, useActionState, useState } from "react";
import { login, register } from "./actions";
import { LEVELS } from "@/lib/data";

export default function AuthForm({ mode }) {
  const isNew = mode === "registro";
  const [state, action, pending] = useActionState(isNew ? register : login, null);
  const [showPassword, setShowPassword] = useState(false);

  // onSubmit evita que se borren los campos cuando hay un error
  const submit = (e) => {
    e.preventDefault();
    const data = new FormData(e.currentTarget);
    startTransition(() => action(data));
  };

  return (
    <form className="box" onSubmit={submit}>
      <h1>{isNew ? "Crear cuenta" : "Ingresar"}</h1>
      {isNew && (
        <label>
          Nombre
          <input name="name" required autoComplete="name" />
        </label>
      )}
      <label>
        Correo
        <input name="email" type="email" required autoComplete="email" />
      </label>
      <label>
        Contraseña
        <div className="password-field" style={{ position: "relative", display: "flex", alignItems: "center" }}>
          <input
            name="password"
            type={showPassword ? "text" : "password"}
            required
            minLength={isNew ? 8 : 1}
            autoComplete={isNew ? "new-password" : "current-password"}
            style={{ width: "100%", paddingRight: "2.5rem" }}
          />
          <button
            type="button"
            onClick={() => setShowPassword((prev) => !prev)}
            aria-label={showPassword ? "Ocultar contraseña" : "Mostrar contraseña"}
            aria-pressed={showPassword}
            style={{
              position: "absolute",
              right: "0.5rem",
              background: "transparent",
              border: "none",
              cursor: "pointer",
              padding: "0.25rem",
              display: "inline-flex",
              alignItems: "center",
            }}
          >
            {showPassword ? (
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" aria-hidden="true">
                <path d="M17.94 17.94A10.94 10.94 0 0 1 12 20c-7 0-11-8-11-8a21.77 21.77 0 0 1 5.06-5.94" />
                <path d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19" />
                <path d="M14.12 14.12a3 3 0 1 1-4.24-4.24" />
                <line x1="1" y1="1" x2="23" y2="23" />
              </svg>
            ) : (
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" aria-hidden="true">
                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                <circle cx="12" cy="12" r="3" />
              </svg>
            )}
          </button>
        </div>
      </label>
      {isNew && (
        <label>
          Año que cursas
          <select name="level" required defaultValue="">
            <option value="" disabled>Elige…</option>
            {LEVELS.map((l, i) => (
              <option key={l} value={i + 1}>{l}</option>
            ))}
          </select>
        </label>
      )}
      {state?.error && <p className="error" role="alert">{state.error}</p>}
      <button disabled={pending}>
        {pending ? "Un momento…" : isNew ? "Registrarme" : "Entrar"}
      </button>
      <Link href={isNew ? "/login" : "/registro"}>
        {isNew ? "Ya tengo cuenta" : "Soy nuevo, quiero registrarme"}
      </Link>
    </form>
  );
}
```[cite: 3]

### Detalles clave
* **`type="button"` en el ícono:** evita que al pulsar el ojo se envíe el formulario por accidente.
* **Accesibilidad:** incluye `aria-label`, `aria-pressed` y `aria-hidden="true"` en los SVG.
* **Sin dependencias extras:** usa íconos SVG inline y mantiene la lógica de `useActionState` y `FormData` intacta[cite: 3].
