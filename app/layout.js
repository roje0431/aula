import Link from "next/link";
import "./globals.css";
import { currentUser } from "@/lib/auth";
import { logout } from "./actions";

export const metadata = { title: "Aula Virtual", description: "Tu profesor virtual de matemáticas, física y química" };

export default async function Layout({ children }) {
  const user = await currentUser();
  return (
    <html lang="es">
      <body>
        <header>
          <Link href={user ? "/aula" : "/"} className="logo">🎓 Aula Virtual</Link>
          <nav>
            {user ? (<>
              <Link href="/preguntas">Preguntas</Link>
              {(user.level === 7 || user.role === "profesor") && <Link href="/chat">Chat IA</Link>}
              {user.role === "profesor" && <Link href="/profesor">Panel</Link>}
              <form action={logout}><button className="link">Salir</button></form>
            </>) : <Link href="/login">Ingresar</Link>}
          </nav>
        </header>
        <main>{children}</main>
        <footer>A tu ritmo. Sin límites a tu curiosidad.</footer>
      </body>
    </html>
  );
}
