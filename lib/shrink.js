// Reduce la foto en el teléfono antes de enviarla
export default async function shrink(file) {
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

