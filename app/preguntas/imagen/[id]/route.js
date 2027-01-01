import { q } from "@/lib/db";
import { currentUser } from "@/lib/auth";

// Solo la ven el alumno que preguntó y el profesor
export async function GET(_, { params }) {
  const user = await currentUser();
  const id = Number((await params).id);
  if (!user || !Number.isInteger(id) || id < 1 || id > 2147483647) return new Response(null, { status: 404 });
  const [row] = await q("select answer_image from questions where id=$1 and (user_id=$2 or $3)", [id, user.id, user.role === "profesor"]);
  if (!row?.answer_image) return new Response(null, { status: 404 });
  return new Response(Buffer.from(row.answer_image.split(",")[1], "base64"), {
    headers: { "Content-Type": "image/jpeg", "Cache-Control": "private, no-store", "X-Content-Type-Options": "nosniff" },
  });
}
