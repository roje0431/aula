export const SUBJECTS = {
  matematicas: { name: "Matemáticas", icon: "📐" },
  fisica: { name: "Física", icon: "🚀" },
  quimica: { name: "Química", icon: "⚗️" },
};
export const LEVELS = ["1er año", "2do año", "3er año", "4to año", "5to año", "6to año", "Universitario"];
export const levelName = (n) => LEVELS[n - 1];
