import { q } from "@/lib/db";
import { currentUser } from "@/lib/auth";

export async function GET(_, { params }) {
  const user = await currentUser();
  const id = Number((await params).id);
  if (!user || !Number.isInteger(id) || id < 1 || id > 2147483647) return new Response(null, { status: 404 });
  const [row] = await q("select image_data from exercises where id=$1 and (level=$2 or $3)", [id, user.level, user.role === "profesor"]);
  if (!row?.image_data) return new Response(null, { status: 404 });
  return new Response(Buffer.from(row.image_data.split(",")[1], "base64"), {
    headers: { "Content-Type": "image/jpeg", "Cache-Control": "private, no-store", "X-Content-Type-Options": "nosniff" },
  });
}
