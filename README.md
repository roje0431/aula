# Aula Virtual (Next.js + Neon + Vercel)

## 1. Base de datos (neon.tech)
1. Crea un proyecto.
2. Abre **SQL Editor**, pega todo `neon.sql` y pulsa **Run**.
3. Pulsa **Connect** y copia la cadena de conexión *pooled*.

## 2. Código (github.com)
Crea un repositorio privado y sube el contenido de esta carpeta (descomprime el zip primero; no subas el zip).

## 3. Publicación (vercel.com)
1. **Add New > Project** e importa el repositorio.
2. En **Environment Variables** añade:
   - `DATABASE_URL`: la cadena de Neon
   - `AUTH_SECRET`: un texto aleatorio secreto de 32 caracteres o más
3. Pulsa **Deploy**.

## 4. Hacerte profesor
Regístrate en la app y luego ejecuta en Neon (con tu correo):

    update users set role = 'profesor' where email = 'tu@correo.com';

Aparecerá **Panel**, donde puedes crear y editar ejercicios y pegar enlaces de vídeo.
Los vídeos nuevos conviene subirlos a YouTube (como "no listados") y pegar el enlace.

## 5. Profesor guiado
No necesita claves ni tiene costo de API: muestra la pista y los pasos que escribas en cada ejercicio.
