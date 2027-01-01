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

## 6. Cargar los ejercicios (1.244)
En el SQL Editor de Neon ejecuta, en orden: `neon.sql`, `neon_ejercicios_1.sql`, `neon_ejercicios_2.sql` y `neon_ejercicios_3.sql`.
No borra alumnos ni progreso, y repetirlo no duplica ejercicios. Luego sube el código nuevo a GitHub para que Vercel publique.

Las figuras de los ejercicios siguen alojadas en tu proyecto de Lovable: si lo borras, dejarán de verse.

Opcional, para quitar los ejemplos iniciales (ojo: borra también los que hayas creado sin vídeo):

    delete from exercises where source_id is null and video_url = '';

## 7. Preguntas al profesor
Ejecuta `neon_preguntas.sql` en Neon y sube el código nuevo. El alumno pregunta desde cualquier ejercicio y el profesor responde en **Preguntas**.
Cada alumno puede tener hasta 5 preguntas sin responder.

La respuesta puede llevar texto (un paso por línea), una imagen y un enlace de vídeo (YouTube "no listado" o .mp4).
Si ya habías ejecutado `neon_preguntas.sql`, ejecútalo otra vez para agregar las columnas nuevas.

## 8. Imagen en ejercicios y chat para universitarios
1. Ejecuta `neon_actualizacion.sql` en Neon **antes** de publicar el código nuevo.
2. Crea una clave gratuita en https://console.groq.com (debes ser mayor de 18) y añádela en Vercel como `GROQ_API_KEY`.
3. Sube el código a GitHub.

Opcionales: `CHAT_DAILY_LIMIT` (10 por alumno), `CHAT_TOTAL_DAILY_LIMIT` (100 en total), `GROQ_MODEL`.
El plan gratuito tiene cupos que Groq puede cambiar. La mayoría de edad la declara el propio alumno.
