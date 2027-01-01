export const validImage = (s) => !s || (s.length <= 700000 && /^data:image\/jpeg;base64,[A-Za-z0-9+/]+=*$/.test(s));

// La imagen subida por el profesor tiene prioridad sobre la original
export const exerciseImage = (e) =>
  e.image_data ? `/aula/ejercicio/${e.id}/imagen?v=${e.image_data.length}-${e.image_data.slice(-12).replace(/\W/g, "")}` : e.image_url;
