-- Parte 1 de 3. Ejecutar en Neon después de neon.sql. Se puede repetir sin duplicar.
alter table exercises add column if not exists source_id text unique;
alter table exercises add column if not exists momento int not null default 0;
alter table exercises add column if not exists nivel int not null default 1;
alter table exercises add column if not exists nivel_titulo text not null default '';
alter table exercises add column if not exists unidad text not null default '';
alter table exercises add column if not exists codigo text not null default '';
alter table exercises add column if not exists image_url text not null default '';
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('8780b60a-c977-4ebd-b0bd-a639fa1832b7','matematicas',1,'Punto, recta, semirrecta, segmento y plano','En un trazado técnico se marca una semirrecta AB y sobre ella un punto C entre A y B. Identifica cuáles elementos tienen inicio y fin y cuáles se extienden indefinidamente.','El punto C carece de dimensión y marca una posición exacta; el plano es bidimensional e ilimitado en todas direcciones.
La semirrecta AB tiene origen en A y pasa por B, extendiéndose indefinidamente en ese sentido.
Los segmentos AC y CB tienen dos extremos definidos, por lo que poseen longitud finita medible.
Resultado final: Segmentos AC y CB tienen inicio y fin; la semirrecta tiene origen pero no fin; la recta y el plano son ilimitados.',3,1,'Nivel 1: Punto, recta, semirrecta, segmento y plano','7. Nociones Fundamentales de Geometría','GEO-N-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/8780b60a-c977-4ebd-b0bd-a639fa1832b7.jpeg?v=1797196942575'),
('e49a6e64-b645-4c00-8c48-f3add0290ab5','matematicas',1,'Presupuesto familiar y cálculos cotidianos','El presupuesto mensual de un hogar es de $480. Destina $180 a alimentación, $95 a servicios y transporte, y $65 a aseo y salud. El resto se guarda para imprevistos y ahorro. ¿Cuánto gasta en total en esos rubros, cuánto queda disponible y si desea ahorrar $150 al mes, cuánto le falta o le sobra respecto a esa meta?','1. Gasto total en los tres rubros: 180 + 95 + 65 = $340
2. Monto restante disponible: 480 - 340 = $140
3. Comparación con la meta de ahorro de $150: 150 - 140 = $10
Le faltan $10 para alcanzar la meta de ahorro mensual.
Resultado final: Gasto en los tres rubros: $340.
Disponible restante: $140.
Frente a la meta de ahorro de $150: le faltan $10.',1,5,'Nivel 5: Presupuesto familiar y cálculos cotidianos','1. Conjunto de los Números Naturales (ℕ)','NUM-N-09','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/e49a6e64-b645-4c00-8c48-f3add0290ab5.jpeg?v=1797201809447'),
('01604d1a-fe25-4039-8f3f-def64d1ef83c','matematicas',3,'Relación de orden y densidad en ℝ','Ordena de menor a mayor: -1,5; -√2; 0; 1/2 y halla un número real entre 1/2 y 1.','Aproximaciones: -1,5; -√2 ≈ -1,414; 0; 1/2 = 0,5.
Por densidad de ℝ, entre 0,5 y 1 existe por ejemplo 0,75 (o 3/4).
Resultado final: -1,5 < -√2 < 0 < 1/2; un valor intermedio es 3/4.',1,2,'Nivel 2: Relación de orden y densidad en ℝ','1. Conjunto de los Números Reales (ℝ)','U3-01-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/01604d1a-fe25-4039-8f3f-def64d1ef83c.jpeg?v=1797262540781'),
('d92bc341-38c4-4ac5-bc2b-be0100040499','matematicas',5,'División sintética (Regla de Ruffini)','Divide P(x) = 2x³ - 3x² + 4x - 5 entre (x - 2) por Ruffini.','Raíz r = 2; coeficientes: [2, -3, 4, -5].
Bajamos 2: 2 × 2 = 4 -> -3 + 4 = 1; 1 × 2 = 2 -> 4 + 2 = 6; 6 × 2 = 12 -> -5 + 12 = 7.
Resultado final: Cociente = 2x² + x + 6; residuo = 7.',1,1,'Nivel 1: División sintética (Regla de Ruffini)','1. Polinomios y Ecuaciones Algebraicas','U5-01-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/d92bc341-38c4-4ac5-bc2b-be0100040499.jpeg?v=1797280427474'),
('c6cce970-e53c-4aae-9fcc-f7339fdb9460','quimica',3,'Porcentaje masa/masa (% m/m)','Calcula % m/m = (msoluto / mdisolución) × 100% para 15 g de sal en 85 g de agua.','mdisolución = 15 + 85 = 100 g → % m/m = (15 / 100) × 100% = 15%.
Resultado final: 15% m/m.',3,3,'Nivel 3: Porcentaje masa/masa (% m/m)','8. — Disoluciones y Concentración Básica','Q3-08-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/c6cce970-e53c-4aae-9fcc-f7339fdb9460.jpeg?v=1797292315829'),
('40e4b93f-2c07-4ae0-9850-6362f88f17b6','fisica',3,'Caída libre (altura)','Calcular la altura de caída de un objeto que se deja caer (v0 = 0 m/s) durante t = 4 s con g = 9,8 m/s^2.','Datos: v0 = 0 m/s, t = 4 s, g = 9,8 m/s^2.
Fórmula: h = (1/2) * g * t^2.
t^2 = 4^2 = 16 s^2.
h = 0,5 * 9,8 * 16 = 4,9 * 16 = 78,4 m.
Resultado: 78,4 m.',0,2,'Nivel Intermedio','Caída libre (altura)','FIS3-N2-10','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/40e4b93f-2c07-4ae0-9850-6362f88f17b6.jpeg?v=1797070268793'),
('a6271f44-6bc9-4dbc-af08-cd6d51a84c34','fisica',3,'Lanzamiento vertical hacia arriba','Calcular el tiempo de subida hasta el punto más alto (vf = 0 m/s) de un proyectil lanzado hacia arriba con v0 = 19,6 m/s y g = 9,8 m/s^2.','Datos: v0 = 19,6 m/s, vf = 0 m/s, g = 9,8 m/s^2.
Fórmula: t_sub = v0 / g.
t_sub = 19,6 / 9,8 = 2 s.
Resultado: 2 s.',0,2,'Nivel Intermedio','Lanzamiento vertical hacia arriba','FIS3-N2-12','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/a6271f44-6bc9-4dbc-af08-cd6d51a84c34.jpeg?v=1797070399888'),
('62a3d0b3-ae31-4968-b9b3-c93abccc498e','fisica',3,'Segunda ley de Newton','Calcular la aceleración de un cuerpo de masa m = 10 kg al que se le aplica una fuerza neta de 35 N.','Datos: m = 10 kg, F_neta = 35 N.
Fórmula: a = F_neta / m.
a = 35 N / 10 kg = 3,5 m/s^2.
Resultado: 3,5 m/s^2.',0,2,'Nivel Intermedio','Segunda ley de Newton','FIS3-N2-13','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/62a3d0b3-ae31-4968-b9b3-c93abccc498e.jpeg?v=1797070453013'),
('42930241-5402-4fb1-af66-b96be51739b3','fisica',3,'Alcance en MRUV','Un auto parte del reposo con aceleración de 4 m/s^2 en el instante en que un camión pasa a rapidez constante de 16 m/s. Calcular en qué tiempo lo alcanza.','Datos: auto v0 = 0, a = 4 m/s^2; camión v = 16 m/s constante desde t = 0.
Condición de alcance: (1/2) * a * t^2 = v_camion * t.
0,5 * 4 * t^2 = 16t -> 2t^2 = 16t.
t(2t - 16) = 0 -> descartamos t = 0.
2t = 16 -> t = 8 s.
Resultado: 8 s.',0,3,'Nivel Avanzado','Alcance en MRUV','FIS3-N3-16',''),
('b395b7c8-479a-417e-99bd-52a83bf00308','fisica',3,'Lanzamiento vertical (altura máxima y vuelo total)','Calcular la altura máxima y el tiempo total de vuelo de un proyectil lanzado verticalmente hacia arriba con v0 = 39,2 m/s (g = 9,8 m/s^2).','Datos: v0 = 39,2 m/s, g = 9,8 m/s^2.
Fórmulas: h_max = v0^2 / (2 * g), t_vuelo = (2 * v0) / g.
h_max = (39,2)^2 / (2 * 9,8) = 1536,64 / 19,6 = 78,4 m.
t_vuelo = (2 * 39,2) / 9,8 = 78,4 / 9,8 = 8 s.
Resultado: h_max = 78,4 m; t_vuelo = 8 s.',0,3,'Nivel Avanzado','Lanzamiento vertical (altura máxima y vuelo total)','FIS3-N3-17',''),
('294994ab-73c1-4379-a94e-8066a4fae4cb','fisica',4,'Movimiento circular: frecuencia y período','Calcular la frecuencia y el período si se dan 120 revoluciones en 60 s.','Datos: n = 120 rev, t = 60 s.
Fórmulas: f = n / t y T = 1 / f.
f = 120 rev / 60 s = 2 Hz.
T = 1 / 2 = 0,5 s.
Resultado: f = 2 Hz; T = 0,5 s.',0,1,'Nivel Básico','Movimiento circular: frecuencia y período','FIS4-N1-04',''),
('c3dfe041-de8f-4e7f-aaef-773504343012','fisica',4,'Cantidad de movimiento lineal','Calcular la cantidad de movimiento lineal de un cuerpo de masa m = 1200 kg y rapidez v = 15 m/s.','Datos: m = 1200 kg, v = 15 m/s.
Fórmula: p = m * v.
p = 1200 * 15 = 18 000 kg*m/s.
Resultado: 18 000 kg*m/s.',0,1,'Nivel Básico','Cantidad de movimiento lineal','FIS4-N1-05',''),
('a55fe66d-2e61-43a3-8df3-e4414facf7a3','fisica',4,'Impulso mecánico','Calcular el impulso mecánico de una fuerza constante F = 40 N durante un intervalo Δt = 0,5 s.','Datos: F = 40 N, Δt = 0,5 s.
Fórmula: I = F * Δt.
I = 40 N * 0,5 s = 20 N*s.
Resultado: 20 N*s.',0,1,'Nivel Básico','Impulso mecánico','FIS4-N1-06',''),
('4d9326f8-1994-4483-b2ca-13d56b68dcdf','fisica',4,'Fuerza de roce cinético','Calcular la fuerza de roce cinético sobre un cuerpo de masa m = 10 kg en superficie horizontal con μc = 0,25 (g = 9,8 m/s^2).','Datos: m = 10 kg, μc = 0,25, g = 9,8 m/s^2.
Fórmulas: N = m * g y fc = μc * N.
N = 10 kg * 9,8 m/s^2 = 98 N.
fc = 0,25 * 98 N = 24,5 N.
Resultado: 24,5 N.',0,1,'Nivel Básico','Fuerza de roce cinético','FIS4-N1-07',''),
('0bb3f5df-73f9-4500-9ba5-3ebc37beb78b','fisica',4,'Vectores: suma de vectores perpendiculares','Hallar la magnitud y el ángulo de la resultante de dos fuerzas perpendiculares F1 = 12 N y F2 = 5 N.','Datos: F1 = 12 N, F2 = 5 N (perpendiculares).
Fórmulas: R = sqrt(F1^2 + F2^2) y θ = arctan(F2 / F1).
R = sqrt(12^2 + 5^2) = sqrt(144 + 25) = sqrt(169) = 13 N.
θ = arctan(5 / 12) ≈ 22,62° respecto a F1.
Resultado: R = 13 N; θ ≈ 22,62°.',0,2,'Nivel Intermedio','Vectores: suma de vectores perpendiculares','FIS4-N2-08',''),
('b31bdc31-911b-4da0-abe5-8808c0153699','fisica',4,'Aceleración centrípeta','Calcular la aceleración centrípeta en una trayectoria circular de radio r = 50 m con rapidez constante v = 10 m/s.','Datos: r = 50 m, v = 10 m/s.
Fórmula: ac = v^2 / r.
v^2 = 10^2 = 100 m^2/s^2.
ac = 100 / 50 = 2 m/s^2.
Resultado: 2 m/s^2.',0,2,'Nivel Intermedio','Aceleración centrípeta','FIS4-N2-09',''),
('3ff15e83-c513-4f00-b11a-992c00058ae8','fisica',4,'Fuerza centrípeta','Calcular la fuerza centrípeta para un cuerpo de masa m = 3 kg que gira con rapidez v = 4 m/s en un radio r = 2 m.','Datos: r = 2 m, m = 3 kg, v = 4 m/s.
Fórmula: Fc = m * v^2 / r.
m * v^2 = 3 * 4^2 = 3 * 16 = 48.
Fc = 48 / 2 = 24 N.
Resultado: 24 N.',0,2,'Nivel Intermedio','Fuerza centrípeta','FIS4-N2-10',''),
('270f0df8-00e1-44c3-a755-a2de9b670041','fisica',4,'Tiro horizontal','Un proyectil sale horizontalmente desde una altura h = 1,25 m con rapidez vx = 6 m/s. Hallar el tiempo de caída y el alcance horizontal (g = 9,8 m/s^2).','Datos: h = 1,25 m, vx = 6 m/s, g = 9,8 m/s^2.
Fórmulas: t = sqrt(2 * h / g) y x = vx * t.
t = sqrt(2 * 1,25 / 9,8) = sqrt(2,5 / 9,8) ≈ sqrt(0,2551) ≈ 0,505 s.
x = 6 * 0,505 ≈ 3,03 m.
Resultado: t ≈ 0,505 s; x ≈ 3,03 m.',0,2,'Nivel Intermedio','Tiro horizontal','FIS4-N2-11',''),
('471996d7-c694-4f6e-95b9-e63d3f93fb33','fisica',4,'Tiro parabólico: altura máxima','Calcular la componente vertical inicial y la altura máxima de un lanzamiento con v0 = 40 m/s y ángulo θ = 30° (g = 9,8 m/s^2).','Datos: v0 = 40 m/s, θ = 30°, g = 9,8 m/s^2.
Fórmulas: v0y = v0 * sin(θ) y ymax = v0y^2 / (2 * g).
v0y = 40 * sin(30°) = 40 * 0,5 = 20 m/s.
ymax = 20^2 / (2 * 9,8) = 400 / 19,6 ≈ 20,41 m.
Resultado: v0y = 20 m/s; ymax ≈ 20,41 m.',0,2,'Nivel Intermedio','Tiro parabólico: altura máxima','FIS4-N2-12',''),
('4ae3bf89-cad6-4ce0-a80b-80b4975e0c41','fisica',4,'Impulso y cambio de velocidad','Calcular el impulso sobre una masa m = 0,4 kg que pasa de vi = +10 m/s a vf = -15 m/s.','Datos: m = 0,4 kg, vi = +10 m/s, vf = -15 m/s.
Fórmula: I = m * Δv = m * (vf - vi).
Δv = -15 - 10 = -25 m/s.
I = 0,4 * (-25) = -10 N*s (magnitud de 10 N*s en sentido contrario al inicial).
Resultado: -10 N*s.',0,2,'Nivel Intermedio','Impulso y cambio de velocidad','FIS4-N2-13',''),
('88fee83d-5609-4690-bdf5-940bd2270f57','fisica',3,'Conservación de energía mecánica','Un cuerpo de 2 kg parte del reposo desde una altura de 5 m sin fricción. Calcular su energía cinética y rapidez al llegar al suelo (g = 9,8 m/s^2).','Datos: m = 2 kg, h = 5 m, v0 = 0, sin fricción, g = 9,8 m/s^2.
Fórmulas: Ec = Ep_inicial = m * g * h, v = sqrt(2 * g * h).
Ec = 2 kg * 9,8 m/s^2 * 5 m = 98 J.
v = sqrt(2 * 9,8 * 5) = sqrt(98) ≈ 9,9 m/s.
Resultado: Ec = 98 J; v ≈ 9,9 m/s.',0,3,'Nivel Avanzado','Conservación de energía mecánica','FIS3-N3-20','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/88fee83d-5609-4690-bdf5-940bd2270f57.jpeg?v=1797103350402'),
('c801c52e-4b8b-4986-9c48-46f7ec24d4a5','matematicas',1,'Números Naturales (ℕ) — Operaciones y presupuesto','En una casa se disponen de 360 bolívares/dólares de referencia para el mes: se gastan 145 en alimentos y 85 en pasajes. ¿Cuánto queda disponible y cuánto falta o sobra si se desea apartar 150 para ahorro?','Tema: Conjunto de los Números Naturales (ℕ) — Primer Momento Pedagógico.
Sumamos los gastos: 145 + 85 = 230.
Restamos al total disponible: 360 - 230 = 130.
Comparamos con la meta de ahorro (150): 130 < 150, faltan 20 para completar el ahorro.
Resultado final: quedan 130 disponibles y faltan 20 para alcanzar el ahorro de 150.',1,1,'Nivel 1: Números Naturales (ℕ) — Operaciones y presupuesto','Primer Momento Pedagógico: Números Naturales (ℕ) y Números Enteros (ℤ)','M1P1-N01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/c801c52e-4b8b-4986-9c48-46f7ec24d4a5.jpeg?v=1797197048665'),
('75970ad0-e235-4511-b05b-b9789032758e','matematicas',1,'Estimación de cantidades y magnitudes','Un camión de reparto transporta 48 cajas y cada caja contiene aproximadamente 24 paquetes de harina de 1 kg. Estima primero el total aproximado de paquetes y la masa total en kilogramos redondeando a la decena más cercana, y luego calcula el valor exacto para comparar.','1. Estimación (redondeando a decenas): 48 cajas ≈ 50 cajas.
24 paquetes por caja ≈ 20 paquetes por caja.
Paquetes estimados: 50 × 20 = 1.000 paquetes.
Como cada paquete es de 1 kg, la masa estimada es de unos 1.000 kg (1 tonelada).
2. Cálculo exacto: Paquetes exactos: 48 × 24 = 1.152 paquetes.
Masa exacta: 1.152 × 1 kg = 1.152 kg.
3. Diferencia entre estimación y cálculo exacto: 1.152 - 1.000 = 152 paquetes (y 152 kg).
Resultado final: Estimación: ≈ 1.000 paquetes y ≈ 1.000 kg.
Valor exacto: 1.152 paquetes y 1.152 kg (diferencia de 152 unidades).',1,6,'Nivel 6: Estimación de cantidades y magnitudes','1. Conjunto de los Números Naturales (ℕ)','NUM-N-10','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/75970ad0-e235-4511-b05b-b9789032758e.jpeg?v=1797201868403'),
('4252d3d7-d1df-4352-a694-1b27b16b30ec','quimica',3,'Reacción de descomposición','Clasifica: 2 H2O2 → 2 H2O + O2.','Un compuesto se descompone en sustancias más sencillas: reacción de descomposición.
Resultado final: Descomposición.',3,4,'Nivel 4: Reacción de descomposición','7. — Ecuaciones Químicas y Tipos de Reacciones','Q3-07-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/4252d3d7-d1df-4352-a694-1b27b16b30ec.jpeg?v=1797277206841'),
('c895f3d6-c124-4255-9da5-b007053318d1','quimica',3,'Estado de plasma','¿Qué caracteriza a un plasma frente a un gas ordinario?','Es un gas ionizado que contiene partículas cargadas (iones y electrones libres) y conduce electricidad.
Resultado final: Gas ionizado con partículas cargadas. Primer Momento: Unidad 2 — Sustancias Puras y Mezclas',1,4,'Nivel 4: Estado de plasma','1. — Naturaleza de la Materia y Medición','Q3-01-10','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/c895f3d6-c124-4255-9da5-b007053318d1.jpeg?v=1797292427658'),
('a595886a-b552-4276-9ec2-f03bb6d12b4b','quimica',3,'Cambios de estado de agregación','Identifica el cambio de estado: de sólido a líquido, de líquido a gas y de gas a líquido.','Sólido → líquido: fusión; Líquido → gas: vaporización/ebullición; Gas → líquido: condensación.
Resultado final: Fusión, vaporización y condensación respectivamente.',1,5,'Nivel 5: Cambios de estado de agregación','1. — Naturaleza de la Materia y Medición','Q3-01-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/a595886a-b552-4276-9ec2-f03bb6d12b4b.jpeg?v=1797292637727'),
('d5469c34-d44d-4b6c-aba3-232167a6d956','matematicas',4,'Funciones y logaritmos','Condensa usando propiedades de logaritmos: log(x) + 2*log(y) - log(z)','Tema: Funciones y logaritmos (4.to Año · Matemática · Nivel 4).
Regla general: Se aplican las propiedades: $n\log A = \log A^n$, $\log A + \log B = \log(AB)$ y $\log A - \log B = \log\left(\frac{A}{B}\right)$.
Desarrollo paso a paso para $\log(x) + 2\log(y) - \log(z)$: Paso 1: sube el coeficiente $2$ como exponente ($n\log A = \log A^n$): $\log(x) + \log(y^2) - \log(z)$.
Paso 2: convierte la suma en producto y la resta en cociente dentro de un solo logaritmo.
Resultado final: $\log\left(\frac{xy^2}{z}\right)$.',0,4,'Nivel 4: Funciones y logaritmos','Propiedades de logaritmos para condensar expresiones','G4-N4-04',''),
('8845667d-73b9-48d2-a427-b0e8a71ab40c','matematicas',2,'Multiplicación de monomios y polinomios','(2x - 5)(3x + 4)','Tema: Multiplicación de monomios y polinomios (2.º Año · Matemática · Nivel 4).
Regla general: Multiplica cada término del primer binomio por cada término del segundo y reduce términos semejantes.
Desarrollo paso a paso para $(2x - 5)(3x + 4)$: Paso 1: aplica distributiva: $(2x)(3x) + (2x)(4) + (-5)(3x) + (-5)(4) = 6x^2 + 8x - 15x - 20$.
Paso 2: reduce los términos centrales: $8x - 15x = -7x$.
Exponentes: $x \cdot x = x^{1+1} = x^2$.
Resultado final: $6x^2 - 7x - 20$.',0,4,'Nivel 4: Multiplicación de monomios y polinomios','Multiplicación de monomios y polinomios','G2-N4-03',''),
('802491ac-c10b-486d-b447-76e5af973c38','quimica',3,'Masa total de disolución','Con 10 g de soluto y 90 g de solvente del ejercicio anterior, halla mdisolución = msoluto + msolvente.','mdisolución = 10 g + 90 g = 100 g.
Resultado final: 100 g.',3,2,'Nivel 2: Masa total de disolución','8. — Disoluciones y Concentración Básica','Q3-08-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/802491ac-c10b-486d-b447-76e5af973c38.jpeg?v=1797279000676'),
('7182e16e-cbb5-4191-83e4-4bd3f8d73301','matematicas',1,'Lectura, escritura, orden y semirrecta','Escribe en letras el número 3.408.050, ordénalo de menor a mayor junto con 3.480.050 y 3.048.500, e indica en qué tramo de una semirrecta graduada de 100.000 en 100.000 se ubica cada uno.','Lectura y escritura: Separamos por clases de tres cifras desde la derecha: 3 millones 408 mil 050 -> tres millones cuatrocientos ocho mil cincuenta.
2. Orden de menor a mayor: Comparamos cifra a cifra desde la unidad de mayor orden (millones y centenas de mil): 3.048.500 (centena de mil: 0)
3.408.050 (centena de mil: 4, decena de mil: 0)
3.480.050 (centena de mil: 4, decena de mil: 8)
3. Ubicación en la semirrecta (intervalos de 100.000): 3.048.500 está entre 3.000.000 y 3.100.000 (un poco antes de la mitad).
3.408.050 está justo después de 3.400.000, entre 3.400.000 y 3.500.000.
3.480.050 está cerca de 3.500.000, entre 3.400.000 y 3.500.000.
Resultado final: Escritura: Tres millones cuatrocientos ocho mil cincuenta.
Orden creciente: 3.048.500 < 3.408.050 < 3.480.050.
Tramos: [3.000.000; 3.100.000] para 3.048.500, y [3.400.000; 3.500.000] para 3.408.050 y 3.480.050.',1,1,'Nivel 1: Lectura, escritura, orden y semirrecta','1. Conjunto de los Números Naturales (ℕ)','NUM-N-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/7182e16e-cbb5-4191-83e4-4bd3f8d73301.jpeg?v=1797197129809'),
('9bf7556a-0840-437c-aac3-22ad54b44ca2','matematicas',1,'Múltiplos y divisores','Determina el conjunto de divisores de 36 y escribe los primeros cinco múltiplos de 14 en ℕ.','1. Divisores de 36: Buscamos todos los números naturales cuyo producto sea 36: 1 × 36 = 36
2 × 18 = 36
3 × 12 = 36
4 × 9 = 36
6 × 6 = 36
Ordenamos de menor a mayor sin repetir: {1, 2, 3, 4, 6, 9, 12, 18, 36}.
2. Cinco primeros múltiplos de 14: Multiplicamos 14 por los primeros números naturales: Desde 1: 14 × 1 = 14, 14 × 2 = 28, 14 × 3 = 42, 14 × 4 = 56, 14 × 5 = 70.
Resultado final: Divisores de 36: {1, 2, 3, 4, 6, 9, 12, 18, 36}
Primeros múltiplos de 14: {14, 28, 42, 56, 70} (o {0, 14, 28, 42, 56} si se incluye el 0 como natural).',1,1,'Nivel 1: Múltiplos y divisores','2. Divisibilidad en ℕ','DIV-N-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/9bf7556a-0840-437c-aac3-22ad54b44ca2.jpeg?v=1797246406157'),
('627ec199-41b6-45a8-b9d0-0e13cb8e86e1','quimica',3,'Conversión de cm3 a mililitros','¿A cuántos mililitros equivalen 120 cm3?','1 cm3 equivale a 1 mL → 120 cm3 = 120 mL.
Resultado final: 120 mL.',1,2,'Nivel 2: Conversión de cm3 a mililitros','1. — Naturaleza de la Materia y Medición','Q3-01-08','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/627ec199-41b6-45a8-b9d0-0e13cb8e86e1.jpeg?v=1797278523587'),
('cc1453f3-796d-45cc-8052-32a96ee72183','matematicas',6,'Derivadas (regla del producto, cociente y cadena) y aplicaciones','Deriva aplicando regla de la cadena: h(x) = (3x^2 - 5)^4','Tema: Derivadas y aplicaciones (6.to Año · Matemática · Nivel 3).
Regla general: Por la regla de la cadena, si $h(x) = [g(x)]^n$, entonces $h''(x) = n[g(x)]^{n-1} \cdot g''(x)$.
Desarrollo paso a paso para $h(x) = (3x^2 - 5)^4$: Paso 1: deriva la potencia externa bajando el exponente $4$ y restándole $1$, luego multiplica por la derivada interna $(3x^2 - 5)'' = 6x$: $h''(x) = 4(3x^2 - 5)^3 \cdot (6x)$.
Paso 2: multiplica los factores externos $4 \cdot 6x = 24x$.
Resultado final: $h''(x) = 24x(3x^2 - 5)^3$.',0,3,'Nivel 3: Derivadas (regla del producto, cociente y cadena) y aplicaciones','Regla de la cadena en potencias compuestas','G6-N3-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/6/cc1453f3-796d-45cc-8052-32a96ee72183.jpeg?v=1797291859459'),
('2e124f59-8972-405f-93b6-0e6d278243a8','matematicas',1,'Reducción de términos de distintas clases y signos de agrupación','6a - 4b - 2a + 7b','Tema: Reducción de términos de distintas clases y signos de agrupación (1.er Año · Matemática · Nivel 2).
Reglas generales: Se reducen por separado los términos semejantes de cada clase.
Un paréntesis precedido de + se elimina dejando los signos internos iguales.
Un paréntesis precedido de - se elimina cambiando el signo a todos los términos internos.
Desarrollo paso a paso para $6a - 4b - 2a + 7b$: Para $a$: $6a - 2a = 4a$
Para $b$: $-4b + 7b = +3b$ (signo del mayor $+7$)
Resultado final: $4a + 3b$.',1,2,'Nivel 2: Reducción de términos de distintas clases y signos de agrupación','Reducción de distintas clases y signos de agrupación','G1-N2-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/2e124f59-8972-405f-93b6-0e6d278243a8-a67b9d8e-4dda-4d3f-a6f3-607edbc36f4d.jpeg'),
('6ffcfa19-ab9a-4991-997b-32e6de7c4bab','fisica',5,'Campo eléctrico de una carga puntual','Calcular la magnitud del campo eléctrico a una distancia r = 0,3 m de una carga puntual q = +6 μC (k ≈ 9 * 10^9 N*m^2/C^2).','Datos: q = +6 μC = 6 * 10^-6 C, r = 0,3 m, k ≈ 9 * 10^9 N*m^2/C^2.
Fórmula: E = k * |q| / r^2.
Numerador: 9 * 10^9 * 6 * 10^-6 = 54 000; denominador: (0,3)^2 = 0,09.
E = 54 000 / 0,09 = 6 * 10^5 N/C.
Resultado: 6 * 10^5 N/C.',0,2,'Nivel Intermedio','Campo eléctrico de una carga puntual','FIS5-N2-09',''),
('aa095bae-0a35-409f-aece-3d39d19a5e08','matematicas',1,'Reducción de términos de distintas clases y signos de agrupación','10p - (4p - 6q) + 2q','Tema: Reducción de términos de distintas clases y signos de agrupación (1.er Año · Matemática · Nivel 2).
Reglas generales: Se reducen por separado los términos semejantes de cada clase.
Un paréntesis precedido de + se elimina dejando los signos internos iguales.
Un paréntesis precedido de - se elimina cambiando el signo a todos los términos internos.
Desarrollo paso a paso para $10p - (4p - 6q) + 2q$: Paso 1 (Suprimir paréntesis): el signo $-$ delante del paréntesis cambia $+4p$ a $-4p$ y $-6q$ a $+6q$: $10p - 4p + 6q + 2q$.
- Paso 2 (Reducir semejantes): En $p$: $10p - 4p = 6p$
En $q$: $+6q + 2q = +8q$
Resultado final: $6p + 8q$.',1,2,'Nivel 2: Reducción de términos de distintas clases y signos de agrupación','Reducción de distintas clases y signos de agrupación','G1-N2-06',''),
('32489151-bba0-46f8-a4dc-438668bd0a09','matematicas',1,'Divisibilidad, M.C.D. y m.c.m. en ℕ','Dos rutas de transporte salen de un terminal cada 15 minutos y cada 20 minutos. Si coinciden a las 6:00 a. m., ¿cada cuántos minutos vuelven a coincidir y a qué hora ocurre la primera coincidencia?','Tema: Divisibilidad en ℕ (m.c.m.) — Primer Momento Pedagógico.
1. Descomponemos en factores primos: 15 = 3 * 5
20 = 2^2 * 5
2. Calculamos el m.c.m.(15, 20) tomando factores comunes y no comunes con su mayor exponente: m.c.m.(15, 20) = 2^2 * 3 * 5 = 4 * 15 = 60 minutos (1 hora).
Sumamos 60 minutos a las 6:00 a. m. -> 7:00 a. m.
Resultado final: coinciden cada 60 minutos; la próxima salida conjunta es a las 7:00 a. m.',1,2,'Nivel 2: Divisibilidad, M.C.D. y m.c.m. en ℕ','Primer Momento Pedagógico: Números Naturales (ℕ) y Números Enteros (ℤ)','M1P1-D03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/32489151-bba0-46f8-a4dc-438668bd0a09.jpeg?v=1797197406053'),
('29f47edf-56d3-41af-b97f-c609a739d8b1','quimica',3,'Cálculo de densidad (ρ = m / V)','Un sólido tiene masa de 180 g y volumen de 20 cm3. Halla su densidad.','Aplicamos ρ = m / V = 180 g / 20 cm3 = 9 g/cm3.
Resultado final: ρ = 9 g/cm3.',1,1,'Nivel 1: Cálculo de densidad (ρ = m / V)','1. — Naturaleza de la Materia y Medición','Q3-01-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/29f47edf-56d3-41af-b97f-c609a739d8b1.jpeg?v=1797246515676'),
('ebdca31a-6480-4c4b-ac0f-9d42f1460947','quimica',3,'Ley de conservación de la masa (Lavoisier)','En un sistema cerrado reaccionan 12 g de sustancia A con 32 g de sustancia B. ¿Cuál es la masa total de productos?','Por conservación de la masa: mproductos = 12 g + 32 g = 44 g.
Resultado final: 44 g.',1,2,'Nivel 2: Ley de conservación de la masa (Lavoisier)','3. — Cambios Físicos y Cambios Químicos','Q3-03-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/ebdca31a-6480-4c4b-ac0f-9d42f1460947.jpeg?v=1797278636875'),
('27fab521-bfb4-4291-9396-31eca198b544','matematicas',6,'Cálculo integral (indefinidas y definidas)','Resuelve la integral inmediata: integral(6x^2 - 4x + 5) dx','Tema: Cálculo integral (6.to Año · Matemática · Nivel 4).
Regla general: La regla de la potencia para integrales establece que $\int x^n\,dx = \frac{x^{n+1}}{n+1} + C$ para $n \neq -1$.
Desarrollo paso a paso para $\int (6x^2 - 4x + 5)\,dx$: Paso 1: aplica $\int x^n\,dx = \frac{x^{n+1}}{n+1} + C$ término a término: $6\left(\frac{x^3}{3}\right) - 4\left(\frac{x^2}{2}\right) + 5x + C$.
Paso 2: simplifica fracciones.
Resultado final: $2x^3 - 2x^2 + 5x + C$.',0,4,'Nivel 4: Cálculo integral (indefinidas y definidas)','Integral indefinida inmediata de polinomios','G6-N4-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/6/27fab521-bfb4-4291-9396-31eca198b544.jpeg?v=1797292061881'),
('5e1ff417-e270-4702-a4e3-3b555a55d8da','quimica',3,'Masa en sistema abierto con gas','Si al reaccionar en un vaso abierto escapa gas CO2, ¿se cumple la Ley de Lavoisier?','Sí se cumple: la masa total (sólido/líquido más gas escapado) se conserva; en el vaso abierto parece menor solo porque el gas salió.
Resultado final: Sí se conserva la masa total (incluyendo el gas).',1,4,'Nivel 4: Masa en sistema abierto con gas','3. — Cambios Físicos y Cambios Químicos','Q3-03-10','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/5e1ff417-e270-4702-a4e3-3b555a55d8da.jpeg?v=1797292534552'),
('ea499fde-9a06-48c5-9548-622ae6aea000','fisica',4,'Vectores: magnitud','Calcular la magnitud del vector A = (6 N, 8 N).','Datos: Ax = 6 N, Ay = 8 N.
Fórmula: |A| = sqrt(Ax^2 + Ay^2).
6^2 = 36 y 8^2 = 64.
36 + 64 = 100.
|A| = sqrt(100) = 10 N.
Resultado: 10 N.',0,1,'Nivel Básico','Vectores: magnitud','FIS4-N1-01',''),
('890bbefb-355b-46b4-8275-1fc640daa664','matematicas',2,'Multiplicación de monomios y polinomios','(4m - 3n)(2m - 5n)','Tema: Multiplicación de monomios y polinomios (2.º Año · Matemática · Nivel 4).
Regla general: Multiplica cada término del primer factor por cada término del segundo factor aplicando ley de signos y suma de exponentes en bases iguales.
Desarrollo paso a paso para $(4m - 3n)(2m - 5n)$: Paso 1: aplica distributiva: $(4m)(2m) + (4m)(-5n) + (-3n)(2m) + (-3n)(-5n) = 8m^2 - 20mn - 6mn + 15n^2$.
Paso 2: reduce semejantes: $-20mn - 6mn = -26mn$.
Resultado final: $8m^2 - 26mn + 15n^2$.',0,4,'Nivel 4: Multiplicación de monomios y polinomios','Multiplicación de monomios y polinomios','G2-N4-04',''),
('5def774c-93c7-4211-89af-dc2ae9b58616','matematicas',1,'Suma y resta de polinomios','Resta 2m + 3n de 7m - 5n','Tema: Suma y resta de polinomios (1.er Año · Matemática · Nivel 3).
Regla para la resta: identifica siempre cuál es el minuendo (va después de la palabra "De") y cuál es el sustraendo (va después de la palabra "Restar"). Al sustraendo se le cambian todos los signos y luego se suma en columna.
Desarrollo paso a paso para restar $2m + 3n$ de $7m - 5n$: Minuendo: $7m - 5n$ (va intacto)
Sustraendo: $2m + 3n \to$ cambiado de signo: $-2m - 3n$
- Reducimos términos semejantes: En $m$: $7m - 2m = 5m$
En $n$: $-5n - 3n = -8n$
Resultado final: $5m - 8n$.',1,3,'Nivel 3: Suma y resta de polinomios','Suma y resta de polinomios','G1-N3-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/5def774c-93c7-4211-89af-dc2ae9b58616.jpeg?v=1797174237545'),
('b59791f8-2e67-46ad-a358-53a2b8a9b717','fisica',3,'Precisión y exactitud','Si cuatro lecturas de 10,0 s dan [9,8; 9,8; 9,8; 9,8] s, ¿qué indica la cercanía entre ellas?','Las lecturas son idénticas entre sí, lo que refleja alta precisión (reproducibilidad).
Resultado final: Alta precisión en las mediciones.',1,5,'Nivel 5: Precisión y exactitud','1. Naturaleza de la Física y Medición','F3-01-09',''),
('d227bb08-6838-4657-82c2-4cf57ce261f5','matematicas',1,'División exacta e inexacta en ℕ','Resuelve las divisiones 1.512 ÷ 12 y 1.519 ÷ 12, clasificando cada una en exacta o inexacta y comprobando mediante el algoritmo de la división (D = d × c + r).','1. División 1.512 ÷ 12: 15 ÷ 12 = 1, sobran 3; bajamos 1 -> 31 ÷ 12 = 2, sobran 7; bajamos 2 -> 72 ÷ 12 = 6, sobra 0.
Cociente c = 126, residuo r = 0. Como r = 0, es exacta.
Comprobación: 12 × 126 + 0 = 1.512.
2. División 1.519 ÷ 12: Con el mismo dividendo aumentado en 7 unidades (1.512 + 7 = 1.519), el cociente sigue siendo c = 126 y el residuo pasa a ser r = 7 (menor que el divisor 12).
Como r ≠ 0, es inexacta.
Comprobación: 12 × 126 + 7 = 1.512 + 7 = 1.519.
Resultado final: 1.512 ÷ 12 = 126 con residuo 0 (división exacta).
1.519 ÷ 12 = 126 con residuo 7 (división inexacta).',1,2,'Nivel 2: División exacta e inexacta en ℕ','1. Conjunto de los Números Naturales (ℕ)','NUM-N-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/d227bb08-6838-4657-82c2-4cf57ce261f5.jpeg?v=1797197607561'),
('6f6d9d72-01a8-4e67-bd53-1b0769c7f280','matematicas',4,'Funciones y logaritmos','Calcula aplicando definición de logaritmo: log_2(32) + log_3(9)','Tema: Funciones y logaritmos (4.to Año · Matemática · Nivel 4).
Regla general: Por definición de logaritmo, $\log_b(N) = y \iff b^y = N$ (con $b > 0$, $b \neq 1$ y $N > 0$).
Desarrollo paso a paso para $\log_2(32) + \log_3(9)$: - Paso 1: aplica la definición en cada término: $\log_2(32) = 5$ porque $2^5 = 32$
$\log_3(9) = 2$ porque $3^2 = 9$
Paso 2: suma ambos valores: $5 + 2 = 7$.
Resultado final: $7$.',0,4,'Nivel 4: Funciones y logaritmos','Cálculo por definición de logaritmo','G4-N4-03',''),
('a06b52bb-ddfa-45bf-9280-a67a9b970a6e','matematicas',2,'Reducción de términos semejantes puros','-7x^2 - 5x^2 + 3x^2','Tema: Reducción de términos semejantes puros (2.º Año · Matemática · Nivel 1).
Regla general: Para reducir términos semejantes, se suman o restan únicamente sus coeficientes numéricos y se conserva intacta la parte literal (letras con sus mismos exponentes).
Desarrollo paso a paso para $-7x^2 - 5x^2 + 3x^2$: Paso 1: agrupa los coeficientes: $(-7 - 5 + 3)x^2$.
Paso 2: opera los enteros: $-7 - 5 = -12$, luego $-12 + 3 = -9$.
Exponentes: el exponente $2$ de $x^2$ no cambia en una suma o resta.
Resultado final: $-9x^2$.',0,1,'Nivel 1: Reducción de términos semejantes puros','Reducción de términos semejantes puros','G2-N1-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/a06b52bb-ddfa-45bf-9280-a67a9b970a6e.jpeg?v=1797175891018'),
('d6be6dc6-ca83-48c5-b5d4-f32a94018c99','matematicas',2,'Reducción de términos semejantes puros','-3/4m^2n + 1/2m^2n - 1/4m^2n','Tema: Reducción de términos semejantes puros (2.º Año · Matemática · Nivel 1).
Regla general: Para reducir términos semejantes con fracciones, se busca un denominador común, se operan los numeradores y se conserva intacta la parte literal.
Desarrollo paso a paso para $-\frac{3}{4}m^2n + \frac{1}{2}m^2n - \frac{1}{4}m^2n$: Paso 1: convierte $\frac{1}{2}$ a cuartos multiplicando numerador y denominador por $2$ ($\frac{2}{4}$) para tener denominador común: $\left(-\frac{3}{4} + \frac{2}{4} - \frac{1}{4}\right)m^2n$.
Paso 2: opera los numeradores: $\frac{-3 + 2 - 1}{4} = -\frac{2}{4}$.
Paso 3: simplifica la fracción dividiendo entre $2$: $-\frac{1}{2}$.
Exponentes: $m^2n$ conserva sus exponentes intactos.
Resultado final: $-\frac{1}{2}m^2n$.',0,1,'Nivel 1: Reducción de términos semejantes puros','Reducción de términos semejantes puros','G2-N1-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/d6be6dc6-ca83-48c5-b5d4-f32a94018c99.jpeg?v=1797176012539'),
('ac64154a-94da-4ef3-a2a2-add7aade964b','matematicas',2,'Multiplicación de monomios y polinomios','(x^2 - 3x + 2)(x - 4)','Tema: Multiplicación de monomios y polinomios (2.º Año · Matemática · Nivel 4).
Regla general: Multiplica todos los términos del primer polinomio por cada término del segundo y reduce términos semejantes.
Desarrollo paso a paso para $(x^2 - 3x + 2)(x - 4)$: - Paso 1: multiplica el trinomio por $x$ y luego por $-4$: Por $x$: $x^3 - 3x^2 + 2x$
Por $-4$: $-4x^2 + 12x - 8$
Paso 2: suma ambos resultados reduciendo semejantes: $x^3 + (-3x^2 - 4x^2) + (2x + 12x) - 8$.
Resultado final: $x^3 - 7x^2 + 14x - 8$.',0,4,'Nivel 4: Multiplicación de monomios y polinomios','Multiplicación de monomios y polinomios','G2-N4-05','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('f6053e65-87ec-439c-850c-3ce714b9940c','quimica',4,'Conversión de temperatura a Kelvin','Convertir las temperaturas de -45 °C y 25 °C a escala Kelvin.','Datos: temperaturas en Celsius: -45 °C y 25 °C.
Fórmula: T(K) = T(°C) + 273,15.
-45 °C: -45 + 273,15 = 228,15 K.
25 °C: 25 + 273,15 = 298,15 K.
Resultado: 228,15 K y 298,15 K.',0,1,'Nivel Básico','Conversión de temperatura a Kelvin','QUI4-N1-03',''),
('7366ad42-895f-4bd2-83d4-dbd2e120749d','matematicas',2,'Reducción de términos semejantes puros','-9x^{a+1} + 15x^{a+1} - 6x^{a+1}','Tema: Reducción de términos semejantes puros (2.º Año · Matemática · Nivel 1).
Regla general: Para reducir términos semejantes, se suman o restan únicamente sus coeficientes numéricos y se conserva intacta la parte literal.
Desarrollo paso a paso para $-9x^{a+1} + 15x^{a+1} - 6x^{a+1}$: Paso 1: agrupa los coeficientes: $(-9 + 15 - 6)x^{a+1}$.
Paso 2: suma los negativos ($-9 - 6 = -15$) y opera con el positivo ($-15 + 15 = 0$).
Paso 3: todo término multiplicado por cero es cero ($0 \cdot x^{a+1} = 0$).
Exponentes: el exponente $a+1$ no se suma ni cambia en la reducción.
Resultado final: $0$.',0,1,'Nivel 1: Reducción de términos semejantes puros','Reducción de términos semejantes puros','G2-N1-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/7366ad42-895f-4bd2-83d4-dbd2e120749d.jpeg?v=1797176069998'),
('e7a3fc2e-0c9d-4084-af3c-ed83f2292fc4','matematicas',1,'Multiplicación introductoria (monomio y polinomio)','x(x^2 + 3x - 2)','Tema: Multiplicación introductoria de monomios y polinomios (1.er Año · Matemática · Nivel 4).
Reglas generales: Ley de signos: signos iguales dan +, signos distintos dan -.
Coeficientes: se multiplican los números.
Exponentes: para letras iguales, se copia la letra y se suman sus exponentes ($x^a \cdot x^b = x^{a+b}$).
Desarrollo paso a paso para $x(x^2 + 3x - 2)$: Multiplicar $x$ por $x^2$: $x^{1+2} = x^3$.
Multiplicar $x$ por $+3x$: $+3x^{1+1} = +3x^2$.
Multiplicar $x$ por $-2$: $-2x$.
Resultado final: $x^3 + 3x^2 - 2x$.',1,4,'Nivel 4: Multiplicación introductoria (monomio y polinomio)','Multiplicación introductoria de monomios y polinomios','G1-N4-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/e7a3fc2e-0c9d-4084-af3c-ed83f2292fc4.jpeg?v=1797175799498'),
('e9f2e8be-1576-4cbf-b5f9-a0341ee5eb39','fisica',3,'Ecuación del MRU: hallar posición','Un móvil parte en x₀ = 10 m con velocidad constante v = 4 m/s. Halla su posición a t = 5 s (x = x₀ + v·t).','x = 10 + 4 × 5 = 10 + 20 = 30 m.
Resultado final: x = 30 m.',2,1,'Nivel 1: Ecuación del MRU: hallar posición','3. Conceptos Básicos y MRU','F3-03-01',''),
('2c918a00-6b2e-4f23-9f08-59fc9a490210','matematicas',1,'Números Enteros (ℤ) — Variaciones y recta numérica','Un submarino está a -120 m respecto al nivel del mar, asciende 45 m y luego desciende 30 m. ¿A qué profundidad (en ℤ) se encuentra ahora?','Tema: Conjunto de los Números Enteros (ℤ) — Primer Momento Pedagógico.
1. Representamos cada movimiento en ℤ: Posición inicial: -120
Ascenso de 45 m: +45
Descenso de 30 m: -30
2. Operamos paso a paso: -120 + 45 = -75
-75 - 30 = -105
Resultado final: se encuentra a -105 m (105 m bajo el nivel del mar).',1,3,'Nivel 3: Números Enteros (ℤ) — Variaciones y recta numérica','Primer Momento Pedagógico: Números Naturales (ℕ) y Números Enteros (ℤ)','M1P1-Z04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/2c918a00-6b2e-4f23-9f08-59fc9a490210.jpeg?v=1797197725339'),
('2a2896ac-76a2-4557-b264-9ec0179e8ef3','quimica',3,'Volumen a partir de masa y densidad','Un bloque de 270 g tiene densidad 2,7 g/cm3. Halla su volumen V = m / ρ.','V = 270 / 2,7 = 100 cm3.
Resultado final: V = 100 cm3.',1,1,'Nivel 1: Volumen a partir de masa y densidad','1. — Naturaleza de la Materia y Medición','Q3-01-07','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/2a2896ac-76a2-4557-b264-9ec0179e8ef3.jpeg?v=1797246574464'),
('43951c93-0c44-405a-954a-a8f96e1adf75','matematicas',2,'Polinomios con términos de distintas clases y signos de agrupación','4m^2 - {-3m + [2m^2 - (5m - 1)] - 4}','Tema: Polinomios con términos de distintas clases y signos de agrupación (2.º Año · Matemática · Nivel 2).
Regla general: Trabaja de adentro hacia afuera (paréntesis -> corchetes -> llaves) respetando los signos precedentes y reduciendo semejantes en cada nivel.
Desarrollo paso a paso para $4m^2 - \{-3m + [2m^2 - (5m - 1)] - 4\}$: Paso 1: elimina paréntesis: $4m^2 - \{-3m + [2m^2 - 5m + 1] - 4\}$.
Paso 2: elimina corchete (precedido de $+$): $4m^2 - \{-3m + 2m^2 - 5m + 1 - 4\}$.
Paso 3: reduce dentro de la llave: $4m^2 - \{2m^2 - 8m - 3\}$.
Paso 4: elimina llave (precedida de $-$) y reduce: $4m^2 - 2m^2 + 8m + 3 = 2m^2 + 8m + 3$.
Resultado final: $2m^2 + 8m + 3$.',0,2,'Nivel 2: Polinomios con términos de distintas clases y signos de agrupación','Polinomios y signos de agrupación','G2-N2-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/43951c93-0c44-405a-954a-a8f96e1adf75.jpeg?v=1797176411278'),
('3a35c0d2-ba79-4236-b254-dccf07120433','matematicas',2,'Polinomios con términos de distintas clases y signos de agrupación','-(a + b) + [3a - 2b - (4a - 5b)]','Tema: Polinomios con términos de distintas clases y signos de agrupación (2.º Año · Matemática · Nivel 2).
Regla general: Elimina signos de agrupación desde adentro hacia afuera aplicando la regla de signos (+ mantiene, - invierte) y reduce términos semejantes.
Desarrollo paso a paso para $-(a + b) + [3a - 2b - (4a - 5b)]$: Paso 1: elimina ambos paréntesis: $-a - b + [3a - 2b - 4a + 5b]$.
Paso 2: reduce dentro del corchete: $-a - b + [-a + 3b]$.
Paso 3: elimina el corchete: $-a - b - a + 3b$.
Paso 4: reduce semejantes: $(-a - a) + (-b + 3b) = -2a + 2b$.
Resultado final: $-2a + 2b$.',0,2,'Nivel 2: Polinomios con términos de distintas clases y signos de agrupación','Polinomios y signos de agrupación','G2-N2-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/3a35c0d2-ba79-4236-b254-dccf07120433.jpeg?v=1797176479921'),
('57dcc3d3-2d0c-4dc8-a45c-9b854c5805b2','matematicas',2,'Suma y resta de polinomios completos','Suma 4x^3 - 3x^2 + 5x - 2 con -2x^3 + 6x^2 - 5x + 9','Tema: Suma y resta de polinomios completos (2.º Año · Matemática · Nivel 3).
Regla general: En la suma de polinomios se agrupan y reducen los términos semejantes de igual grado conservando su exponente.
Desarrollo paso a paso para sumar $4x^3 - 3x^2 + 5x - 2$ con $-2x^3 + 6x^2 - 5x + 9$: Paso 1: plantea la suma agrupando términos semejantes: $(4x^3 - 2x^3) + (-3x^2 + 6x^2) + (5x - 5x) + (-2 + 9)$.
Paso 2: reduce cada columna: $2x^3 + 3x^2 + 0x + 7$.
Exponentes: en suma/resta los exponentes de cada grado ($3$, $2$, $1$) no se suman.
Resultado final: $2x^3 + 3x^2 + 7$.',0,3,'Nivel 3: Suma y resta de polinomios completos','Suma y resta de polinomios','G2-N3-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/57dcc3d3-2d0c-4dc8-a45c-9b854c5805b2.jpeg?v=1797176635938'),
('0f6272ae-863b-4341-8280-52350663be37','matematicas',2,'Suma y resta de polinomios completos','Resta 5x^3 - 4x^2 + 2x - 7 de 8x^3 + x^2 - 3x + 4','Tema: Suma y resta de polinomios completos (2.º Año · Matemática · Nivel 3).
Regla general: La palabra "De" identifica al minuendo (se copia igual) y la palabra "Resta" identifica al sustraendo (se le cambian todos los signos); luego se reducen términos semejantes.
Desarrollo paso a paso para restar $5x^3 - 4x^2 + 2x - 7$ de $8x^3 + x^2 - 3x + 4$: Paso 1: escribe el minuendo menos el sustraendo: $(8x^3 + x^2 - 3x + 4) - (5x^3 - 4x^2 + 2x - 7)$.
Paso 2: cambia signos al sustraendo: $8x^3 + x^2 - 3x + 4 - 5x^3 + 4x^2 - 2x + 7$.
Paso 3: reduce semejantes: $(8 - 5)x^3 + (1 + 4)x^2 + (-3 - 2)x + (4 + 7)$.
Resultado final: $3x^3 + 5x^2 - 5x + 11$.',0,3,'Nivel 3: Suma y resta de polinomios completos','Suma y resta de polinomios','G2-N3-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/0f6272ae-863b-4341-8280-52350663be37.jpeg?v=1797176887115'),
('b2fb5009-59c1-4f93-b14e-ab113db9cef6','fisica',3,'Cálculo de velocidad en MRU','Un auto recorre 150 km en 2,5 horas a rapidez constante. Calcula su velocidad media en km/h.','v = Δx / Δt = 150 km / 2,5 h = 60 km/h.
Resultado final: v = 60 km/h.',2,1,'Nivel 1: Cálculo de velocidad en MRU','3. Conceptos Básicos y MRU','F3-03-02',''),
('8508c0b7-47bf-40eb-b3d0-0ad3e998ce3b','quimica',3,'Solubilidad y temperatura en sólidos','En muchos sólidos en agua, ¿cómo suele variar la solubilidad al aumentar la temperatura?','En muchos casos aumenta al elevar la temperatura.
Resultado final: Tiende a aumentar (en muchos sólidos).',3,1,'Nivel 1: Solubilidad y temperatura en sólidos','8. — Disoluciones y Concentración Básica','Q3-08-07','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/8508c0b7-47bf-40eb-b3d0-0ad3e998ce3b.jpeg?v=1797246727583'),
('74971958-a846-42c7-ac3a-ee07197d9162','matematicas',2,'Suma y resta de polinomios completos','Suma 3x^2 - 2xy + y^2, -5x^2 + 4xy - 3y^2 y 2x^2 - xy + 2y^2','Tema: Suma y resta de polinomios completos (2.º Año · Matemática · Nivel 3).
Regla general: Se agrupan y reducen por separado los términos semejantes de cada clase.
Desarrollo paso a paso para sumar $3x^2 - 2xy + y^2$, $-5x^2 + 4xy - 3y^2$ y $2x^2 - xy + 2y^2$: - Paso 1: agrupa por columnas: En $x^2$: $3 - 5 + 2 = 0$
En $xy$: $-2 + 4 - 1 = 1xy$
En $y^2$: $1 - 3 + 2 = 0$
Paso 2: al anularse los términos en $x^2$ y $y^2$, queda únicamente $xy$.
Resultado final: $xy$.',0,3,'Nivel 3: Suma y resta de polinomios completos','Suma y resta de polinomios','G2-N3-05',''),
('616203ab-8af5-4943-9938-1ef5b9e155fd','matematicas',2,'Suma y resta de polinomios completos','Resta la suma de (2a^2 - 3a + 4) y (a^2 + 5a - 6) del polinomio 7a^2 - 2a + 1','Tema: Suma y resta de polinomios completos (2.º Año · Matemática · Nivel 3).
Regla general: Primero se calcula la suma indicada (sustraendo) y luego se resta del minuendo cambiando todos los signos del sustraendo.
Desarrollo paso a paso para restar la suma de $(2a^2 - 3a + 4)$ y $(a^2 + 5a - 6)$ de $7a^2 - 2a + 1$: Paso 1: calcula primero la suma (sustraendo): $(2a^2 + a^2) + (-3a + 5a) + (4 - 6) = 3a^2 + 2a - 2$.
Paso 2: resta ese resultado del polinomio dado: $(7a^2 - 2a + 1) - (3a^2 + 2a - 2) = 7a^2 - 2a + 1 - 3a^2 - 2a + 2$.
Paso 3: reduce semejantes: $(7 - 3)a^2 + (-2 - 2)a + (1 + 2)$.
Resultado final: $4a^2 - 4a + 3$.',0,3,'Nivel 3: Suma y resta de polinomios completos','Suma y resta de polinomios','G2-N3-06',''),
('95eb0d39-9487-45a1-98ec-2e890aa969de','matematicas',2,'Multiplicación de monomios y polinomios','(-4x^2y^3)(3x^3y^2)','Tema: Multiplicación de monomios y polinomios (2.º Año · Matemática · Nivel 4).
Regla general: Aplica la ley de los signos, multiplica los coeficientes y aplica la propiedad de potencias de igual base: $x^m \cdot x^n = x^{m+n}$.
Desarrollo paso a paso para $(-4x^2y^3)(3x^3y^2)$: Paso 1: multiplica signos y coeficientes: $(-4)(3) = -12$.
Paso 2: suma exponentes de bases iguales: $x^{2+3} = x^5$ e $y^{3+2} = y^5$.
Resultado final: $-12x^5y^5$.',0,4,'Nivel 4: Multiplicación de monomios y polinomios','Multiplicación de monomios y polinomios','G2-N4-01',''),
('f9daabf1-6d2f-4f44-a467-8a1feb82d5f8','matematicas',2,'Multiplicación de monomios y polinomios','-3a^2b(2a^2 - 4ab + 5b^2)','Tema: Multiplicación de monomios y polinomios (2.º Año · Matemática · Nivel 4).
Regla general: Aplica propiedad distributiva, ley de signos, multiplicación de coeficientes y suma de exponentes para bases iguales ($x^m \cdot x^n = x^{m+n}$).
Desarrollo paso a paso para $-3a^2b(2a^2 - 4ab + 5b^2)$: - Paso 1: multiplica $-3a^2b$ por cada término del trinomio: $(-3a^2b)(2a^2) = -6a^4b$
$(-3a^2b)(-4ab) = +12a^3b^2$
$(-3a^2b)(5b^2) = -15a^2b^3$
Resultado final: $-6a^4b + 12a^3b^2 - 15a^2b^3$.',0,4,'Nivel 4: Multiplicación de monomios y polinomios','Multiplicación de monomios y polinomios','G2-N4-02',''),
('012bfb6f-8bc3-4e98-bd4c-b753c689c5a0','matematicas',5,'Números complejos','Efectúa la suma: (4 + 3i) + (-2 + 7i)','Tema: Números complejos (5.to Año · Matemática · Nivel 2).
Regla general: Para sumar números complejos, se suman por separado las partes reales y las partes imaginarias, recordando que $i^2 = -1$.
Desarrollo paso a paso para $(4 + 3i) + (-2 + 7i)$: Paso 1: suma partes reales entre sí y partes imaginarias entre sí: $(4 - 2) + (3 + 7)i$.
Resultado final: $2 + 10i$.',0,2,'Nivel 2: Números complejos','Suma de números complejos','G5-N2-01',''),
('db8a4fde-b14d-4788-bd52-427a413c4aa4','matematicas',2,'Multiplicación de monomios y polinomios','(2a^2 + ab - b^2)(3a - 2b)','Tema: Multiplicación de monomios y polinomios (2.º Año · Matemática · Nivel 4).
Regla general: Aplica propiedad distributiva, suma exponentes en potencias de igual base ($x^m \cdot x^n = x^{m+n}$) y reduce términos semejantes.
Desarrollo paso a paso para $(2a^2 + ab - b^2)(3a - 2b)$: Paso 1: multiplica el trinomio por $3a$: $6a^3 + 3a^2b - 3ab^2$.
Paso 2: multiplica el trinomio por $-2b$: $-4a^2b - 2ab^2 + 2b^3$.
Paso 3: reduce semejantes: $6a^3 + (3a^2b - 4a^2b) + (-3ab^2 - 2ab^2) + 2b^3$.
Resultado final: $6a^3 - a^2b - 5ab^2 + 2b^3$.',0,4,'Nivel 4: Multiplicación de monomios y polinomios','Multiplicación de monomios y polinomios','G2-N4-06',''),
('12077956-19bd-4f99-99a9-a93b02cca7db','fisica',4,'Vectores: componentes rectangulares','Hallar las componentes rectangulares de una fuerza de 20 N a 60° del eje +x.','Datos: F = 20 N, θ = 60°.
Fórmulas: Fx = F * cos(θ) y Fy = F * sin(θ).
Fx = 20 * cos(60°) = 20 * 0,5 = 10 N.
Fy = 20 * sin(60°) ≈ 20 * 0,866 ≈ 17,32 N.
Resultado: Fx = 10 N; Fy ≈ 17,32 N.',0,1,'Nivel Básico','Vectores: componentes rectangulares','FIS4-N1-02',''),
('57214e9b-86bb-4207-870b-3e8461440ab4','matematicas',2,'Productos notables y división de polinomios','(3x + 4)^2','Tema: Productos notables y división de polinomios (2.º Año · Matemática · Nivel 5).
Regla general: El cuadrado de una suma es igual al cuadrado del primer término, más el doble producto del primero por el segundo, más el cuadrado del segundo término: $(a + b)^2 = a^2 + 2ab + b^2$.
Desarrollo paso a paso para $(3x + 4)^2$: Paso 1: identifica $a = 3x$ y $b = 4$.
Paso 2: sustituye: $(3x)^2 + 2(3x)(4) + (4)^2$.
Paso 3: desarrolla potencias y productos: $9x^2 + 24x + 16$.
Exponentes: al elevar $(3x)^2$, se eleva el coeficiente $3^2 = 9$ y se multiplica el exponente $1 \cdot 2 = 2$ ($x^2$).
Resultado final: $9x^2 + 24x + 16$.',0,5,'Nivel 5: Productos notables y división de polinomios','Productos notables: cuadrado de una suma','G2-N5-01',''),
('ccc6173d-6949-409d-b949-2809bc8859da','matematicas',2,'Productos notables y división de polinomios','(5a^2 - 2b)^2','Tema: Productos notables y división de polinomios (2.º Año · Matemática · Nivel 5).
Regla general: El cuadrado de una diferencia es igual al cuadrado del primer término, menos el doble producto del primero por el segundo, más el cuadrado del segundo término: $(a - b)^2 = a^2 - 2ab + b^2$.
Desarrollo paso a paso para $(5a^2 - 2b)^2$: Paso 1: identifica $a = 5a^2$ y $b = 2b$.
Paso 2: sustituye: $(5a^2)^2 - 2(5a^2)(2b) + (2b)^2$.
Paso 3: multiplica exponentes en $(5a^2)^2 = 25a^4$ (potencia de potencia: $2 \cdot 2 = 4$).
Resultado final: $25a^4 - 20a^2b + 4b^2$.',0,5,'Nivel 5: Productos notables y división de polinomios','Productos notables: cuadrado de una diferencia','G2-N5-02',''),
('1d89940a-14cd-48e9-b776-533418f7a95d','matematicas',2,'Productos notables y división de polinomios','(4x + 7y)(4x - 7y)','Tema: Productos notables y división de polinomios (2.º Año · Matemática · Nivel 5).
Regla general: El producto de la suma por la diferencia de dos cantidades es igual al cuadrado del primer término menos el cuadrado del segundo término: $(a + b)(a - b) = a^2 - b^2$.
Desarrollo paso a paso para $(4x + 7y)(4x - 7y)$: Paso 1: eleva al cuadrado el primer término menos el cuadrado del segundo: $(4x)^2 - (7y)^2$.
Exponentes: $(4x)^2 = 16x^2$ y $(7y)^2 = 49y^2$.
Resultado final: $16x^2 - 49y^2$.',0,5,'Nivel 5: Productos notables y división de polinomios','Productos notables: producto de suma por diferencia','G2-N5-03',''),
('8e57997b-4b71-43fe-9148-9b8ba21db8e1','matematicas',2,'Productos notables y división de polinomios','(x + 6)(x - 9)','Tema: Productos notables y división de polinomios (2.º Año · Matemática · Nivel 5).
Regla general: El producto de $(x + a)(x + b)$ es igual al cuadrado del término común, más la suma algebraica de los términos no comunes por el común, más el producto de los no comunes: $(x + a)(x + b) = x^2 + (a + b)x + (a \cdot b)$.
Desarrollo paso a paso para $(x + 6)(x - 9)$: Paso 1: cuadrado del común: $x^2$.
Paso 2: suma algebraica de los no comunes por el común: $(6 - 9)x = -3x$.
Paso 3: producto de los no comunes: $(6)(-9) = -54$.
Resultado final: $x^2 - 3x - 54$.',0,5,'Nivel 5: Productos notables y división de polinomios','Productos notables: producto de dos binomios con término común','G2-N5-04',''),
('e2ea3d07-13fc-4396-b6b9-3484b36f3305','matematicas',2,'Productos notables y división de polinomios','Divide (12x^4y^3 - 18x^3y^2 + 6x^2y) / (6x^2y)','Tema: Productos notables y división de polinomios (2.º Año · Matemática · Nivel 5).
Regla general: Para dividir un polinomio entre un monomio, se divide cada término del polinomio entre el monomio divisor aplicando ley de signos, división de coeficientes y resta de exponentes en bases iguales: $\frac{x^m}{x^n} = x^{m-n}$.
Desarrollo paso a paso para $\frac{12x^4y^3 - 18x^3y^2 + 6x^2y}{6x^2y}$: - Paso 1: separa cada término del numerador entre el monomio denominador y resta exponentes ($\frac{x^m}{x^n} = x^{m-n}$): $\frac{12x^4y^3}{6x^2y} = 2x^{4-2}y^{3-1} = 2x^2y^2$
$\frac{-18x^3y^2}{6x^2y} = -3x^{3-2}y^{2-1} = -3xy$
$\frac{6x^2y}{6x^2y} = 1$ (toda cantidad dividida entre sí misma es $1$)
Resultado final: $2x^2y^2 - 3xy + 1$.',0,5,'Nivel 5: Productos notables y división de polinomios','División de un polinomio entre un monomio','G2-N5-05',''),
('1291ea74-06f0-4fe4-8598-9aa296e65bfd','matematicas',2,'Productos notables y división de polinomios','Divide (x^2 + 5x - 24) / (x - 3) por división larga','Tema: Productos notables y división de polinomios (2.º Año · Matemática · Nivel 5).
Regla general: En la división larga se divide el primer término del dividendo entre el primero del divisor para hallar cada término del cociente, se multiplica por todo el divisor y se resta cambiando signos.
Desarrollo paso a paso para $(x^2 + 5x - 24) \div (x - 3)$ por división larga: Paso 1: divide el primer término del dividendo entre el primero del divisor: $\frac{x^2}{x} = x$ (primer término del cociente).
Paso 2: multiplica $x(x - 3) = x^2 - 3x$, cambia signos y resta al dividendo: $(x^2 + 5x) - (x^2 - 3x) = 8x$.
Paso 3: baja el $-24$ quedando $8x - 24$. Divide $\frac{8x}{x} = +8$ (segundo término del cociente).
Paso 4: multiplica $8(x - 3) = 8x - 24$, cambia signos y resta: $(8x - 24) - (8x - 24) = 0$ (residuo exacto).
Resultado final: Cociente $= x + 8$, Residuo $= 0$.',0,5,'Nivel 5: Productos notables y división de polinomios','División larga de polinomios','G2-N5-06',''),
('01c7481d-b81d-4b97-a583-eb158d087549','matematicas',5,'Números complejos','Efectúa la resta: (6 - 5i) - (2 - 9i)','Tema: Números complejos (5.to Año · Matemática · Nivel 2).
Regla general: Para restar números complejos, se cambian los signos de la parte real e imaginaria del sustraendo y se reducen términos semejantes.
Desarrollo paso a paso para $(6 - 5i) - (2 - 9i)$: Paso 1: cambia los signos del segundo número complejo: $6 - 5i - 2 + 9i$.
Paso 2: agrupa reales e imaginarios: $(6 - 2) + (-5 + 9)i$.
Resultado final: $4 + 4i$.',0,2,'Nivel 2: Números complejos','Resta de números complejos','G5-N2-02',''),
('b71961b7-02fb-44f8-bc19-b4c9091b60d9','matematicas',2,'Productos notables y división de polinomios','Divide (2x^3 - 5x^2 - 4x + 3) / (x - 3) por Regla de Ruffini','Tema: Productos notables y división de polinomios (2.º Año · Matemática · Nivel 5).
Regla general: Para dividir un polinomio en $x$ entre $(x - c)$ por Regla de Ruffini, se usa $c$ como valor clave, se baja el coeficiente principal y se alterna multiplicar por $c$ con sumar al siguiente coeficiente.
Desarrollo paso a paso para $(2x^3 - 5x^2 - 4x + 3) \div (x - 3)$ por Regla de Ruffini: Paso 1: toma la raíz del divisor ($x - 3 = 0 \Rightarrow x = 3$) y los coeficientes del dividendo: $2, -5, -4, 3$.
Paso 2: baja el primer coeficiente ($2$).
Paso 3: multiplica $2 \cdot 3 = 6$ y súmalo al siguiente coeficiente: $-5 + 6 = 1$.
Paso 4: multiplica $1 \cdot 3 = 3$ y súmalo al siguiente: $-4 + 3 = -1$.
Paso 5: multiplica $-1 \cdot 3 = -3$ y súmalo al último: $3 + (-3) = 0$ (residuo).
Paso 6: los números obtenidos ($2, 1, -1$) forman el cociente bajando un grado al dividendo original ($x^3 \to x^2$).
Resultado final: Cociente $= 2x^2 + x - 1$, Residuo $= 0$.',0,5,'Nivel 5: Productos notables y división de polinomios','División sintética o Regla de Ruffini','G2-N5-07',''),
('38765e05-b0f0-4009-91d9-4ea511894212','fisica',3,'Gráfica posición-tiempo (x-t) en MRU','¿Qué representa la pendiente de una gráfica x-t recta en un MRU?','La pendiente Δx / Δt es igual a la velocidad constante v del móvil.
Resultado final: La velocidad v del movimiento.',2,3,'Nivel 3: Gráfica posición-tiempo (x-t) en MRU','3. Conceptos Básicos y MRU','F3-03-05',''),
('9c9af487-98dd-47a9-89ec-c936e0ab2186','matematicas',2,'Productos notables y división de polinomios','Divide (x^3 - 6x^2 + 11x - 6) / (x - 2) por Regla de Ruffini','Tema: Productos notables y división de polinomios (2.º Año · Matemática · Nivel 5).
Regla general: Aplica Regla de Ruffini usando la raíz $x = c$ de $(x - c)$, bajando el primer coeficiente y alternando producto y suma hasta obtener el residuo.
Desarrollo paso a paso para $(x^3 - 6x^2 + 11x - 6) \div (x - 2)$ por Regla de Ruffini: Paso 1: raíz del divisor: $x = 2$. Coeficientes: $1, -6, 11, -6$.
Paso 2: baja el $1$.
Paso 3: $1 \cdot 2 = 2 \to -6 + 2 = -4$.
Paso 4: $-4 \cdot 2 = -8 \to 11 - 8 = 3$.
Paso 5: $3 \cdot 2 = 6 \to -6 + 6 = 0$ (residuo).
Paso 6: arma el polinomio cociente de grado $2$ con los coeficientes $1, -4, 3$.
Resultado final: Cociente $= x^2 - 4x + 3$, Residuo $= 0$.',0,5,'Nivel 5: Productos notables y división de polinomios','División sintética o Regla de Ruffini','G2-N5-08',''),
('03c4abeb-556c-4267-afbe-44eb7b8701e8','matematicas',4,'Potenciación y radicación algebraica','Simplifica: (x^5 * x^(-2)) / x^4','Tema: Potenciación y radicación algebraica (4.to Año · Matemática · Nivel 1).
Regla general: Al multiplicar potencias de igual base se suman los exponentes ($x^m \cdot x^n = x^{m+n}$), al dividir se restan ($\frac{x^m}{x^n} = x^{m-n}$) y un exponente negativo se invierte como $x^{-n} = \frac{1}{x^n}$.
Desarrollo paso a paso para $\frac{x^5 \cdot x^{-2}}{x^4}$: Paso 1: en el numerador, multiplica potencias de igual base sumando exponentes: $x^{5 + (-2)} = x^3$.
Paso 2: divide potencias de igual base restando exponentes: $\frac{x^3}{x^4} = x^{3 - 4} = x^{-1}$.
Paso 3: convierte el exponente negativo en positivo invirtiendo la base ($x^{-n} = \frac{1}{x^n}$).
Resultado final: $\frac{1}{x}$.',0,1,'Nivel 1: Potenciación y radicación algebraica','Simplificación de potencias con exponentes enteros','G4-N1-01',''),
('2227c1c3-1304-4181-83d6-1ec34c15037c','matematicas',4,'Potenciación y radicación algebraica','Calcula y simplifica: (2a^3b^(-1))^3','Tema: Potenciación y radicación algebraica (4.to Año · Matemática · Nivel 1).
Regla general: El exponente exterior afecta a cada factor interno elevando los coeficientes y multiplicando exponentes ($(x^m)^n = x^{m \cdot n}$); los exponentes negativos pasan al denominador con signo positivo.
Desarrollo paso a paso para $(2a^3b^{-1})^3$: Paso 1: aplica el exponente exterior a cada factor interno (multiplicando exponentes): $2^3 \cdot (a^3)^3 \cdot (b^{-1})^3 = 8a^9b^{-3}$.
Paso 2: pasa $b^{-3}$ al denominador para dejar exponentes positivos.
Resultado final: $\frac{8a^9}{b^3}$.',0,1,'Nivel 1: Potenciación y radicación algebraica','Potencia de un producto y potencia de potencia','G4-N1-02',''),
('9850393e-316a-49be-81ba-5c8b76903eb5','matematicas',4,'Potenciación y radicación algebraica','Simplifica el radical: sqrt(72x^4y^3)','Tema: Potenciación y radicación algebraica (4.to Año · Matemática · Nivel 1).
Regla general: Para simplificar una raíz cuadrada, se descomponen los factores en cuadrados perfectos (exponentes pares) y se extraen dividiendo el exponente entre $2$.
Desarrollo paso a paso para $\sqrt{72x^4y^3}$: Paso 1: descompón cada factor en cuadrados perfectos (exponentes pares): $72 = 36 \cdot 2$, $x^4 = (x^2)^2$, $y^3 = y^2 \cdot y \Rightarrow \sqrt{36 \cdot 2 \cdot x^4 \cdot y^2 \cdot y}$.
Paso 2: extrae la raíz cuadrada de los factores con potencia par dividiendo su exponente entre $2$: $\sqrt{36} = 6$, $\sqrt{x^4} = x^2$, $\sqrt{y^2} = y$. Quedan adentro $2$ e $y$.
Resultado final: $6x^2y\sqrt{2y}$.',0,1,'Nivel 1: Potenciación y radicación algebraica','Simplificación de radicales cuadráticos','G4-N1-03',''),
('a5fa096e-e61d-446c-9bdc-1f15ecbfc600','matematicas',4,'Potenciación y radicación algebraica','Extrae factores del radical: cbrt(54a^7b^5)','Tema: Potenciación y radicación algebraica (4.to Año · Matemática · Nivel 1).
Regla general: En un radical de índice $3$, se descomponen los factores separando potencias con exponentes múltiplos de $3$ y se dividen dichos exponentes entre $3$ al extraerlos.
Desarrollo paso a paso para $\sqrt[3]{54a^7b^5}$: Paso 1: descompón en cubos perfectos (múltiplos de $3$): $54 = 27 \cdot 2 = 3^3 \cdot 2$, $a^7 = a^6 \cdot a$, $b^5 = b^3 \cdot b^2$.
Paso 2: extrae los términos con exponente múltiplo de $3$ dividiendo su exponente entre el índice ($3$): $\sqrt[3]{3^3} = 3$, $\sqrt[3]{a^6} = a^2$, $\sqrt[3]{b^3} = b$.
Resultado final: $3a^2b\sqrt[3]{2ab^2}$.',0,1,'Nivel 1: Potenciación y radicación algebraica','Extracción de factores de un radical cúbico','G4-N1-04',''),
('4b83cee4-f829-4982-8de7-6265a7f68843','matematicas',4,'Potenciación y radicación algebraica','Suma y reduce radicales semejantes: 3*sqrt(12) - 2*sqrt(27) + 5*sqrt(3)','Tema: Potenciación y radicación algebraica (4.to Año · Matemática · Nivel 1).
Regla general: Primero se simplifica cada radical hasta su forma mínima y luego se suman o restan los coeficientes de los radicales semejantes (mismo índice y mismo radicando).
Desarrollo paso a paso para $3\sqrt{12} - 2\sqrt{27} + 5\sqrt{3}$: - Paso 1: simplifica cada radical descomponiendo su radicando: $\sqrt{12} = \sqrt{4 \cdot 3} = 2\sqrt{3} \Rightarrow 3(2\sqrt{3}) = 6\sqrt{3}$
$\sqrt{27} = \sqrt{9 \cdot 3} = 3\sqrt{3} \Rightarrow -2(3\sqrt{3}) = -6\sqrt{3}$
Paso 2: sustituye y agrupa coeficientes de $\sqrt{3}$: $(6 - 6 + 5)\sqrt{3} = 5\sqrt{3}$.
Resultado final: $5\sqrt{3}$.',0,1,'Nivel 1: Potenciación y radicación algebraica','Suma y reducción de radicales semejantes','G4-N1-05',''),
('b2cf186d-c64f-4018-ae9d-1b951cf06747','matematicas',4,'Racionalización y ecuaciones radicales / exponenciales sencillas','Racionaliza el denominador: 6 / sqrt(3)','Tema: Racionalización y ecuaciones radicales / exponenciales sencillas (4.to Año · Matemática · Nivel 2).
Regla general: Para racionalizar un denominador con un radical cuadrático simple, se multiplican numerador y denominador por ese mismo radical y se simplifica.
Desarrollo paso a paso para $\frac{6}{\sqrt{3}}$: Paso 1: multiplica numerador y denominador por $\sqrt{3}$: $\frac{6}{\sqrt{3}} \cdot \frac{\sqrt{3}}{\sqrt{3}} = \frac{6\sqrt{3}}{(\sqrt{3})^2} = \frac{6\sqrt{3}}{3}$.
Paso 2: simplifica $\frac{6}{3} = 2$.
Resultado final: $2\sqrt{3}$.',0,2,'Nivel 2: Racionalización y ecuaciones radicales / exponenciales sencillas','Racionalización de denominador monomio','G4-N2-01',''),
('feaab2db-bc03-407d-8636-6d81fa45941b','matematicas',4,'Racionalización y ecuaciones radicales / exponenciales sencillas','Racionaliza el denominador: 4 / (sqrt(5) - 1)','Tema: Racionalización y ecuaciones radicales / exponenciales sencillas (4.to Año · Matemática · Nivel 2).
Regla general: Cuando el denominador es un binomio con raíces cuadradas, se multiplican numerador y denominador por su conjugado para formar una diferencia de cuadrados y eliminar la raíz.
Desarrollo paso a paso para $\frac{4}{\sqrt{5} - 1}$: Paso 1: multiplica numerador y denominador por el conjugado del denominador ($\sqrt{5} + 1$): $\frac{4(\sqrt{5} + 1)}{(\sqrt{5} - 1)(\sqrt{5} + 1)}$.
Paso 2: aplica diferencia de cuadrados abajo ($(\sqrt{5})^2 - 1^2 = 5 - 1 = 4$): $\frac{4(\sqrt{5} + 1)}{4}$.
Paso 3: cancela el $4$ del numerador con el $4$ del denominador.
Resultado final: $\sqrt{5} + 1$.',0,2,'Nivel 2: Racionalización y ecuaciones radicales / exponenciales sencillas','Racionalización con conjugado','G4-N2-02',''),
('5c55cb38-ebad-442d-8375-8c1c0d402933','matematicas',4,'Racionalización y ecuaciones radicales / exponenciales sencillas','Resuelve la ecuación radical: sqrt(x + 7) = 5','Tema: Racionalización y ecuaciones radicales / exponenciales sencillas (4.to Año · Matemática · Nivel 2).
Regla general: Para resolver una ecuación con raíz cuadrada aislada, se elevan ambos miembros al cuadrado, se despeja la incógnita y se comprueba el resultado en la ecuación original.
Desarrollo paso a paso para $\sqrt{x + 7} = 5$: Paso 1: eleva ambos lados al cuadrado para eliminar la raíz: $(\sqrt{x + 7})^2 = 5^2 \Rightarrow x + 7 = 25$.
Paso 2: despeja $x$: $x = 25 - 7 = 18$. (Comprobación: $\sqrt{18 + 7} = \sqrt{25} = 5$, válido).
Resultado final: $x = 18$.',0,2,'Nivel 2: Racionalización y ecuaciones radicales / exponenciales sencillas','Ecuaciones radicales sencillas','G4-N2-03',''),
('bdff6d17-2b5b-4c96-aed1-6f472f190bdb','matematicas',4,'Racionalización y ecuaciones radicales / exponenciales sencillas','Resuelve la ecuación exponencial: 2^(x+1) = 16','Tema: Racionalización y ecuaciones radicales / exponenciales sencillas (4.to Año · Matemática · Nivel 2).
Regla general: Si dos potencias de la misma base positiva (distinta de $1$) son iguales, entonces sus exponentes también son iguales ($a^u = a^v \Rightarrow u = v$).
Desarrollo paso a paso para $2^{x+1} = 16$: Paso 1: expresa $16$ como potencia de base $2$ ($16 = 2^4$): $2^{x+1} = 2^4$.
Paso 2: al igualar las bases, iguala los exponentes: $x + 1 = 4 \Rightarrow x = 3$.
Resultado final: $x = 3$.',0,2,'Nivel 2: Racionalización y ecuaciones radicales / exponenciales sencillas','Ecuaciones exponenciales por igualación de bases','G4-N2-04',''),
('de8ec514-cece-4ffe-b76e-def2b0757183','matematicas',4,'Racionalización y ecuaciones radicales / exponenciales sencillas','Resuelve la ecuación exponencial: 3^(2x-1) = 27','Tema: Racionalización y ecuaciones radicales / exponenciales sencillas (4.to Año · Matemática · Nivel 2).
Regla general: Se expresan ambos lados con la misma base y se igualan los exponentes para resolver la ecuación resultante.
Desarrollo paso a paso para $3^{2x-1} = 27$: Paso 1: expresa $27$ en base $3$ ($27 = 3^3$): $3^{2x-1} = 3^3$.
Paso 2: iguala exponentes y despeja: $2x - 1 = 3 \Rightarrow 2x = 4 \Rightarrow x = 2$.
Resultado final: $x = 2$.',0,2,'Nivel 2: Racionalización y ecuaciones radicales / exponenciales sencillas','Ecuaciones exponenciales por igualación de bases','G4-N2-05',''),
('68e0a83d-d13b-4be5-8a89-2d2d661a506c','matematicas',4,'Sistemas de ecuaciones y desigualdades (inecuaciones)','Resuelve el sistema por reducción: 2x + y = 7 y x - y = 2','Tema: Sistemas de ecuaciones y desigualdades (4.to Año · Matemática · Nivel 3).
Regla general: En el método de reducción se suman o restan ecuaciones para eliminar una variable, se halla el valor de la otra y luego se sustituye para obtener la segunda incógnita.
Desarrollo paso a paso para $\begin{cases} 2x + y = 7 \\ x - y = 2 \end{cases}$: Paso 1: suma ambas ecuaciones verticalmente para cancelar $+y$ con $-y$: $(2x + x) + (y - y) = 7 + 2 \Rightarrow 3x = 9 \Rightarrow x = 3$.
Paso 2: sustituye $x = 3$ en la segunda ecuación: $3 - y = 2 \Rightarrow -y = -1 \Rightarrow y = 1$.
Resultado final: $x = 3, \quad y = 1$ (par ordenado $(3, 1)$).',0,3,'Nivel 3: Sistemas de ecuaciones y desigualdades (inecuaciones)','Sistemas de ecuaciones lineales por reducción','G4-N3-01',''),
('3d29bd0c-578a-46ca-b430-45a547c71c36','matematicas',4,'Sistemas de ecuaciones y desigualdades (inecuaciones)','Resuelve la inecuación lineal: 3x - 5 > 2x + 4','Tema: Sistemas de ecuaciones y desigualdades (4.to Año · Matemática · Nivel 3).
Regla general: Una inecuación lineal se despeja de forma similar a una ecuación, manteniendo el sentido de la desigualdad al sumar, restar o multiplicar/dividir por números positivos.
Desarrollo paso a paso para $3x - 5 > 2x + 4$: Paso 1: agrupa las $x$ a la izquierda y los números a la derecha: $3x - 2x > 4 + 5$.
Paso 2: reduce términos: $x > 9$.
Resultado final: $x > 9$ (intervalo $(9, +\infty)$).',0,3,'Nivel 3: Sistemas de ecuaciones y desigualdades (inecuaciones)','Inecuaciones lineales','G4-N3-02',''),
('25785c91-ac78-42cb-b834-427f19a520f1','matematicas',4,'Sistemas de ecuaciones y desigualdades (inecuaciones)','Resuelve la inecuación: -4x + 6 >= 18','Tema: Sistemas de ecuaciones y desigualdades (4.to Año · Matemática · Nivel 3).
Regla general: Al multiplicar o dividir ambos miembros de una desigualdad por un número negativo, se invierte el sentido de la desigualdad.
Desarrollo paso a paso para $-4x + 6 \ge 18$: Paso 1: pasa el $+6$ restando: $-4x \ge 18 - 6 \Rightarrow -4x \ge 12$.
Paso 2: divide ambos lados entre $-4$ e invierte $\ge$ a $\le$: $x \le \frac{12}{-4} \Rightarrow x \le -3$.
Resultado final: $x \le -3$ (intervalo $(-\infty, -3]$).',0,3,'Nivel 3: Sistemas de ecuaciones y desigualdades (inecuaciones)','Inecuaciones con inversión del sentido de desigualdad','G4-N3-03',''),
('058a8f9f-ff17-4002-8a56-066b5ad6c360','matematicas',5,'Números complejos','Calcula el módulo de z = -3 + 4i','Tema: Números complejos (5.to Año · Matemática · Nivel 2).
Regla general: El módulo de un número complejo $z = a + bi$ se calcula mediante $|z| = \sqrt{a^2 + b^2}$.
Desarrollo paso a paso para $z = -3 + 4i$: Paso 1: aplica la fórmula $|z| = \sqrt{a^2 + b^2}$ con $a = -3$ y $b = 4$: $|z| = \sqrt{(-3)^2 + 4^2} = \sqrt{9 + 16} = \sqrt{25}$.
Resultado final: $|z| = 5$.',0,2,'Nivel 2: Números complejos','Módulo de un número complejo','G5-N2-04',''),
('8baa7a6d-54fb-4274-98ae-23064b1e35bd','matematicas',4,'Sistemas de ecuaciones y desigualdades (inecuaciones)','Halla el dominio natural de f(x) = sqrt(2x - 6)','Tema: Sistemas de ecuaciones y desigualdades (4.to Año · Matemática · Nivel 3).
Regla general: Para que una raíz cuadrada esté definida en los números reales, su cantidad subradical debe ser mayor o igual que cero.
Desarrollo paso a paso para $f(x) = \sqrt{2x - 6}$: Paso 1: plantea la condición de existencia en los reales: $2x - 6 \ge 0$.
Paso 2: resuelve la inecuación: $2x \ge 6 \Rightarrow x \ge 3$.
Resultado final: $\text{Dom}(f) = [3, +\infty)$ (o $x \ge 3$).',0,3,'Nivel 3: Sistemas de ecuaciones y desigualdades (inecuaciones)','Dominio natural de funciones con radicales','G4-N3-04',''),
('35c9990f-538b-4bf9-90df-34e79e5f28ff','matematicas',4,'Funciones y logaritmos','Dada f(x) = 2x^2 - 3x + 1, calcula f(-2)','Tema: Funciones y logaritmos (4.to Año · Matemática · Nivel 4).
Regla general: Para evaluar una función en un valor dado, se sustituye la variable por ese número (usando paréntesis) y se respeta la jerarquía de operaciones y ley de signos.
Desarrollo paso a paso para $f(-2)$ en $f(x) = 2x^2 - 3x + 1$: Paso 1: sustituye cada $x$ por $-2$ usando paréntesis: $f(-2) = 2(-2)^2 - 3(-2) + 1$.
Paso 2: resuelve potencia y multiplicaciones respetando signos: $f(-2) = 2(4) + 6 + 1 = 8 + 6 + 1 = 15$.
Resultado final: $f(-2) = 15$.',0,4,'Nivel 4: Funciones y logaritmos','Evaluación de funciones cuadráticas','G4-N4-01',''),
('c5414399-2d9a-4d31-ad03-2798d22defc0','matematicas',4,'Funciones y logaritmos','Halla la pendiente m de la recta que pasa por (1, 3) y (4, 9)','Tema: Funciones y logaritmos (4.to Año · Matemática · Nivel 4).
Regla general: La pendiente $m$ de una recta que pasa por dos puntos $(x_1, y_1)$ y $(x_2, y_2)$ está dada por $m = \frac{y_2 - y_1}{x_2 - x_1}$.
Desarrollo paso a paso para los puntos $(1, 3)$ y $(4, 9)$: Paso 1: aplica la fórmula $m = \frac{y_2 - y_1}{x_2 - x_1}$ con $(x_1, y_1) = (1, 3)$ y $(x_2, y_2) = (4, 9)$: $m = \frac{9 - 3}{4 - 1} = \frac{6}{3}$.
Resultado final: $m = 2$.',0,4,'Nivel 4: Funciones y logaritmos','Pendiente de una recta a partir de dos puntos','G4-N4-02',''),
('0463f08a-baa3-4aa1-993b-15ee00dc2ff4','fisica',4,'Movimiento circular: velocidad angular a lineal','Calcular la rapidez lineal para un radio r = 0,4 m y rapidez angular constante ω = 5 rad/s.','Datos: r = 0,4 m, ω = 5 rad/s.
Fórmula: v = ω * r.
v = 5 rad/s * 0,4 m = 2 m/s.
Resultado: 2 m/s.',0,1,'Nivel Básico','Movimiento circular: velocidad angular a lineal','FIS4-N1-03',''),
('3f38cc90-c1e9-4cbe-814f-5e31c3cb44bd','matematicas',4,'Funciones y logaritmos','Resuelve la ecuación logarítmica: log_5(x + 4) = 2','Tema: Funciones y logaritmos (4.to Año · Matemática · Nivel 4).
Regla general: Para resolver una ecuación logarítmica, se pasa de forma logarítmica a forma exponencial ($\log_b(A) = c \iff A = b^c$) y se verifica que el argumento sea positivo ($A > 0$).
Desarrollo paso a paso para $\log_5(x + 4) = 2$: Paso 1: transforma de forma logarítmica a forma exponencial: $x + 4 = 5^2 \Rightarrow x + 4 = 25$.
Paso 2: despeja $x$: $x = 25 - 4 = 21$. (Comprobación: $21 + 4 = 25 > 0$, válido).
Resultado final: $x = 21$.',0,4,'Nivel 4: Funciones y logaritmos','Ecuaciones logarítmicas sencillas','G4-N4-05',''),
('00019562-b79f-4e4f-b61f-7e70d302c68a','matematicas',4,'Trigonometría básica (razones e identidades)','En un triángulo rectángulo, el cateto opuesto a alpha mide 6 y el adyacente mide 8. Halla la hipotenusa y sin(alpha)','Tema: Trigonometría básica (4.to Año · Matemática · Nivel 5).
Regla general: En un triángulo rectángulo, $h = \sqrt{c_1^2 + c_2^2}$ (Teorema de Pitágoras) y $\sin(\alpha) = \frac{\text{Cateto Opuesto}}{\text{Hipotenusa}}$.
Desarrollo paso a paso para cateto opuesto $= 6$ y cateto adyacente $= 8$: Paso 1: halla la hipotenusa ($h$) por el Teorema de Pitágoras ($h^2 = c_1^2 + c_2^2$): $h = \sqrt{6^2 + 8^2} = \sqrt{36 + 64} = \sqrt{100} = 10$.
Paso 2: aplica la definición $\sin(\alpha) = \frac{\text{Cateto Opuesto}}{\text{Hipotenusa}}$: $\sin(\alpha) = \frac{6}{10} = \frac{3}{5}$.
Resultado final: Hipotenusa $= 10$, $\quad \sin(\alpha) = \frac{3}{5}$ (o $0.6$).',0,5,'Nivel 5: Trigonometría básica (razones e identidades)','Teorema de Pitágoras y razón seno en triángulo rectángulo','G4-N5-01',''),
('817ebec2-d94d-4cb2-81af-f32668fd8ff6','matematicas',4,'Trigonometría básica (razones e identidades)','Calcula el valor exacto de: sin(30°) + cos(60°) + tan(45°)','Tema: Trigonometría básica (4.to Año · Matemática · Nivel 5).
Regla general: Se sustituyen los valores exactos de los ángulos notables ($30^\circ$, $45^\circ$, $60^\circ$) y se efectúan las operaciones indicadas.
Desarrollo paso a paso para $\sin(30^\circ) + \cos(60^\circ) + \tan(45^\circ)$: Paso 1: sustituye los valores de ángulos notables: $\sin(30^\circ) = \frac{1}{2}$, $\cos(60^\circ) = \frac{1}{2}$, $\tan(45^\circ) = 1$.
Paso 2: suma los términos: $\frac{1}{2} + \frac{1}{2} + 1 = 1 + 1 = 2$.
Resultado final: $2$.',0,5,'Nivel 5: Trigonometría básica (razones e identidades)','Valores de razones trigonométricas de ángulos notables','G4-N5-02','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('c86f28ee-0d85-4df6-97c2-553ba5d6c35f','matematicas',4,'Trigonometría básica (razones e identidades)','Convierte 135° a radianes','Tema: Trigonometría básica (4.to Año · Matemática · Nivel 5).
Regla general: Para convertir de grados sexagesimales a radianes, se multiplica por $\frac{\pi\text{ rad}}{180^\circ}$ y se simplifica la fracción.
Desarrollo paso a paso para $135^\circ$: Paso 1: multiplica por el factor de conversión $\frac{\pi\text{ rad}}{180^\circ}$: $135^\circ \cdot \frac{\pi}{180^\circ} = \frac{135\pi}{180}$.
Paso 2: simplifica dividiendo numerador y denominador entre $45$: $\frac{135 \div 45}{180 \div 45} = \frac{3}{4}$.
Resultado final: $\frac{3\pi}{4}\text{ rad}$.',0,5,'Nivel 5: Trigonometría básica (razones e identidades)','Conversión de grados sexagesimales a radianes','G4-N5-03',''),
('3f8791b4-85d6-4f4f-b319-754f044b6b6e','matematicas',4,'Trigonometría básica (razones e identidades)','Convierte (5*pi)/6 rad a grados sexagesimales','Tema: Trigonometría básica (4.to Año · Matemática · Nivel 5).
Regla general: Para convertir de radianes a grados sexagesimales, se sustituye $\pi\text{ rad} = 180^\circ$ (o se multiplica por $\frac{180^\circ}{\pi\text{ rad}}$).
Desarrollo paso a paso para $\frac{5\pi}{6}\text{ rad}$: Paso 1: sustituye $\pi\text{ rad} = 180^\circ$: $\frac{5(180^\circ)}{6} = 5 \cdot 30^\circ = 150^\circ$.
Resultado final: $150^\circ$.',0,5,'Nivel 5: Trigonometría básica (razones e identidades)','Conversión de radianes a grados sexagesimales','G4-N5-04',''),
('b9be39b9-ed33-4eba-90c4-07676a5ece26','matematicas',5,'Números complejos','Efectúa la multiplicación: (3 + 2i)(1 - 4i)','Tema: Números complejos (5.to Año · Matemática · Nivel 2).
Regla general: Se aplica la propiedad distributiva como en polinomios y se sustituye $i^2 = -1$ para reducir la parte real.
Desarrollo paso a paso para $(3 + 2i)(1 - 4i)$: Paso 1: aplica propiedad distributiva: $3(1) + 3(-4i) + 2i(1) + 2i(-4i) = 3 - 12i + 2i - 8i^2$.
Paso 2: sustituye $i^2 = -1$ en el último término: $-8(-1) = +8$.
Paso 3: reduce: $(3 + 8) + (-12i + 2i) = 11 - 10i$.
Resultado final: $11 - 10i$.',0,2,'Nivel 2: Números complejos','Multiplicación de números complejos','G5-N2-03',''),
('846fe6a5-05f8-4dc1-9e67-c64fca81f52b','matematicas',4,'Trigonometría básica (razones e identidades)','Simplifica usando identidad pitagórica: sin^2(theta) + cos^2(theta) + tan^2(theta)','Tema: Trigonometría básica (4.to Año · Matemática · Nivel 5).
Regla general: Se aplican las identidades pitagóricas fundamentales: $\sin^2(\theta) + \cos^2(\theta) = 1$ y $1 + \tan^2(\theta) = \sec^2(\theta)$.
Desarrollo paso a paso para $\sin^2(\theta) + \cos^2(\theta) + \tan^2(\theta)$: Paso 1: aplica la identidad fundamental $\sin^2(\theta) + \cos^2(\theta) = 1$: $1 + \tan^2(\theta)$.
Paso 2: aplica la identidad pitagórica derivada $1 + \tan^2(\theta) = \sec^2(\theta)$.
Resultado final: $\sec^2(\theta)$.',0,5,'Nivel 5: Trigonometría básica (razones e identidades)','Simplificación con identidades pitagóricas','G4-N5-05',''),
('09110c96-700d-413f-81dc-ce36d9ac9bad','matematicas',4,'Trigonometría básica (razones e identidades)','Halla cos(theta) en el primer cuadrante si sin(theta) = 3/5','Tema: Trigonometría básica (4.to Año · Matemática · Nivel 5).
Regla general: A partir de $\sin^2(\theta) + \cos^2(\theta) = 1$ se despeja $\cos(\theta)$ y se elige el signo según el cuadrante del ángulo (positivo en el primer cuadrante).
Desarrollo paso a paso para $\sin(\theta) = \frac{3}{5}$ en el primer cuadrante: Paso 1: despeja $\cos(\theta)$ de $\sin^2(\theta) + \cos^2(\theta) = 1$: $\cos^2(\theta) = 1 - \left(\frac{3}{5}\right)^2 = 1 - \frac{9}{25} = \frac{16}{25}$.
Paso 2: extrae la raíz cuadrada; en el primer cuadrante el coseno es positivo: $\cos(\theta) = +\sqrt{\frac{16}{25}} = \frac{4}{5}$.
Resultado final: $\cos(\theta) = \frac{4}{5}$.',0,5,'Nivel 5: Trigonometría básica (razones e identidades)','Cálculo de razón trigonométrica por identidad pitagórica','G4-N5-06',''),
('967e2605-c72f-4a3e-8bff-4461b3d5ba00','matematicas',5,'Trigonometría avanzada e identidades','Simplifica: tan(theta) * cos(theta)','Tema: Trigonometría avanzada e identidades (5.to Año · Matemática · Nivel 1).
Regla general: Se sustituyen las identidades trigonométricas fundamentales (como $\tan(\theta) = \frac{\sin(\theta)}{\cos(\theta)}$) y se simplifican los factores comunes en numerador y denominador.
Desarrollo paso a paso para $\tan(\theta)\cos(\theta)$: Paso 1: sustituye la identidad por cociente $\tan(\theta) = \frac{\sin(\theta)}{\cos(\theta)}$: $\frac{\sin(\theta)}{\cos(\theta)} \cdot \cos(\theta)$.
Paso 2: simplifica $\cos(\theta)$ del numerador con el del denominador.
Resultado final: $\sin(\theta)$.',0,1,'Nivel 1: Trigonometría avanzada e identidades','Identidades trigonométricas por cociente','G5-N1-01',''),
('7042a935-fd35-49b4-87ba-2c31c03baddb','matematicas',5,'Geometría analítica en el plano (recta y distancia)','Halla la distancia entre los puntos A(1, 2) y B(4, 6)','Tema: Geometría analítica en el plano (5.to Año · Matemática · Nivel 3).
Regla general: La distancia entre dos puntos $A(x_1, y_1)$ y $B(x_2, y_2)$ es $d = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}$.
Desarrollo paso a paso para $A(1, 2)$ y $B(4, 6)$: Paso 1: aplica $d = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}$: $d = \sqrt{(4 - 1)^2 + (6 - 2)^2} = \sqrt{3^2 + 4^2} = \sqrt{9 + 16} = \sqrt{25}$.
Resultado final: $d = 5$.',0,3,'Nivel 3: Geometría analítica en el plano (recta y distancia)','Distancia entre dos puntos en el plano','G5-N3-01',''),
('18d53cc5-6d97-4482-9aa5-ae9e285ecf46','matematicas',5,'Trigonometría avanzada e identidades','Simplifica: (1 - cos^2(x)) / sin(x) (para sin(x) != 0)','Tema: Trigonometría avanzada e identidades (5.to Año · Matemática · Nivel 1).
Regla general: A partir de la identidad pitagórica $\sin^2(x) + \cos^2(x) = 1$, se despeja $1 - \cos^2(x) = \sin^2(x)$ y se simplifica la fracción.
Desarrollo paso a paso para $\frac{1 - \cos^2(x)}{\sin(x)}$ (con $\sin(x) \ne 0$): Paso 1: de la identidad pitagórica $\sin^2(x) + \cos^2(x) = 1$, despeja $1 - \cos^2(x) = \sin^2(x)$: $\frac{\sin^2(x)}{\sin(x)}$.
Paso 2: simplifica un factor $\sin(x)$ arriba y abajo.
Resultado final: $\sin(x)$.',0,1,'Nivel 1: Trigonometría avanzada e identidades','Identidades pitagóricas y simplificación','G5-N1-02',''),
('0235e89d-71aa-4d2f-b6c6-3404bbc16e50','matematicas',5,'Trigonometría avanzada e identidades','Calcula sin(75°) usando sin(45° + 30°)','Tema: Trigonometría avanzada e identidades (5.to Año · Matemática · Nivel 1).
Regla general: La fórmula del seno de una suma es $\sin(\alpha + \beta) = \sin(\alpha)\cos(\beta) + \cos(\alpha)\sin(\beta)$.
Desarrollo paso a paso para $\sin(75^\circ) = \sin(45^\circ + 30^\circ)$: Paso 1: aplica la fórmula $\sin(\alpha + \beta) = \sin(\alpha)\cos(\beta) + \cos(\alpha)\sin(\beta)$: $\sin(45^\circ)\cos(30^\circ) + \cos(45^\circ)\sin(30^\circ)$.
Paso 2: sustituye los valores exactos de los ángulos notables: $\left(\frac{\sqrt{2}}{2}\right)\left(\frac{\sqrt{3}}{2}\right) + \left(\frac{\sqrt{2}}{2}\right)\left(\frac{1}{2}\right) = \frac{\sqrt{6}}{4} + \frac{\sqrt{2}}{4}$.
Resultado final: $\frac{\sqrt{6} + \sqrt{2}}{4}$.',0,1,'Nivel 1: Trigonometría avanzada e identidades','Seno de la suma de dos ángulos','G5-N1-03',''),
('82f4ba8d-65af-4918-ba75-f40359bf292c','matematicas',5,'Trigonometría avanzada e identidades','Halla cos(2*alpha) si sin(alpha) = 4/5 y alpha está en el primer cuadrante','Tema: Trigonometría avanzada e identidades (5.to Año · Matemática · Nivel 1).
Regla general: El coseno del ángulo doble se puede expresar en función del seno mediante $\cos(2\alpha) = 1 - 2\sin^2(\alpha)$.
Desarrollo paso a paso para $\cos(2\alpha)$ con $\sin(\alpha) = \frac{4}{5}$: Paso 1: usa la identidad del ángulo doble en función del seno: $\cos(2\alpha) = 1 - 2\sin^2(\alpha)$.
Paso 2: sustituye $\sin(\alpha) = \frac{4}{5}$: $\cos(2\alpha) = 1 - 2\left(\frac{4}{5}\right)^2 = 1 - 2\left(\frac{16}{25}\right) = 1 - \frac{32}{25}$.
Paso 3: resta las fracciones: $\frac{25 - 32}{25} = -\frac{7}{25}$ (en el primer cuadrante $\cos(\alpha) = \frac{3}{5}$, y $\cos^2\alpha - \sin^2\alpha = \frac{9}{25} - \frac{16}{25} = -\frac{7}{25}$).
Resultado final: $-\frac{7}{25}$.',0,1,'Nivel 1: Trigonometría avanzada e identidades','Coseno del ángulo doble','G5-N1-04',''),
('2266d2a0-a2d1-4c81-94d9-d17bf1f54fbb','matematicas',5,'Trigonometría avanzada e identidades','Resuelve en [0°, 360°): 2*sin(x) - 1 = 0','Tema: Trigonometría avanzada e identidades (5.to Año · Matemática · Nivel 1).
Regla general: Para resolver una ecuación trigonométrica en un intervalo, se despeja la razón trigonométrica y se ubican todos los ángulos correspondientes según el signo en cada cuadrante.
Desarrollo paso a paso para $2\sin(x) - 1 = 0$ en $[0^\circ, 360^\circ)$: Paso 1: despeja $\sin(x)$: $2\sin(x) = 1 \Rightarrow \sin(x) = \frac{1}{2}$.
- Paso 2: identifica en qué cuadrantes el seno es positivo: I cuadrante y II cuadrante: En el I cuadrante: $x_1 = 30^\circ$.
En el II cuadrante: $x_2 = 180^\circ - 30^\circ = 150^\circ$.
Resultado final: $x_1 = 30^\circ, \quad x_2 = 150^\circ$.',0,1,'Nivel 1: Trigonometría avanzada e identidades','Ecuaciones trigonométricas básicas','G5-N1-05',''),
('930668fe-f8de-4841-8767-f8878445a326','matematicas',5,'Números complejos','Divide: 5 / (1 + 2i)','Tema: Números complejos (5.to Año · Matemática · Nivel 2).
Regla general: Para dividir números complejos, se multiplican numerador y denominador por el conjugado del denominador usando $(a + bi)(a - bi) = a^2 + b^2$.
Desarrollo paso a paso para $\frac{5}{1 + 2i}$: Paso 1: multiplica numerador y denominador por el conjugado del denominador ($1 - 2i$): $\frac{5(1 - 2i)}{(1 + 2i)(1 - 2i)}$.
Paso 2: desarrolla el denominador usando $(a + bi)(a - bi) = a^2 + b^2$: $1^2 + 2^2 = 1 + 4 = 5$.
Paso 3: simplifica el $5$: $\frac{5(1 - 2i)}{5} = 1 - 2i$.
Resultado final: $1 - 2i$.',0,2,'Nivel 2: Números complejos','División de números complejos','G5-N2-05',''),
('ceb95f78-4565-42f8-893f-e19c05b667be','matematicas',5,'Geometría analítica en el plano (recta y distancia)','Halla el punto medio del segmento entre P(-2, 5) y Q(6, -1)','Tema: Geometría analítica en el plano (5.to Año · Matemática · Nivel 3).
Regla general: El punto medio entre $(x_1, y_1)$ y $(x_2, y_2)$ está dado por $M = \left(\frac{x_1 + x_2}{2}, \frac{y_1 + y_2}{2}\right)$.
Desarrollo paso a paso para $P(-2, 5)$ y $Q(6, -1)$: Paso 1: aplica $M = \left(\frac{x_1 + x_2}{2}, \frac{y_1 + y_2}{2}\right)$: $M = \left(\frac{-2 + 6}{2}, \frac{5 + (-1)}{2}\right) = \left(\frac{4}{2}, \frac{4}{2}\right)$.
Resultado final: $M(2, 2)$.',0,3,'Nivel 3: Geometría analítica en el plano (recta y distancia)','Punto medio de un segmento','G5-N3-02',''),
('56ee9908-c2f7-49b5-b101-d93ba075ae83','matematicas',5,'Geometría analítica en el plano (recta y distancia)','Escribe la ecuación punto-pendiente y pendiente-ordenada de la recta que pasa por (2, 3) con pendiente m = -2','Tema: Geometría analítica en el plano (5.to Año · Matemática · Nivel 3).
Regla general: La forma punto-pendiente es $y - y_1 = m(x - x_1)$ y al despejar $y$ se obtiene la forma pendiente-ordenada $y = mx + b$.
Desarrollo paso a paso para $(2, 3)$ y $m = -2$: Paso 1: sustituye $(x_1, y_1) = (2, 3)$ y $m = -2$ en $y - y_1 = m(x - x_1)$: $y - 3 = -2(x - 2)$.
Paso 2: despeja $y$ para obtener la forma pendiente-ordenada ($y = mx + b$): $y - 3 = -2x + 4 \Rightarrow y = -2x + 7$.
Resultado final: Punto-pendiente: $y - 3 = -2(x - 2)$ | Pendiente-ordenada: $y = -2x + 7$.',0,3,'Nivel 3: Geometría analítica en el plano (recta y distancia)','Ecuación punto-pendiente y pendiente-ordenada de la recta','G5-N3-03',''),
('a056d565-4a98-463e-8e3a-84d0298bc772','matematicas',5,'Geometría analítica en el plano (recta y distancia)','Halla la ecuación de la recta paralela a y = 3x - 4 que pasa por el origen (0, 0)','Tema: Geometría analítica en el plano (5.to Año · Matemática · Nivel 3).
Regla general: Dos rectas no verticales son paralelas si y solo si tienen la misma pendiente ($m_1 = m_2$).
Desarrollo paso a paso para paralela a $y = 3x - 4$ por $(0, 0)$: Paso 1: dos rectas paralelas tienen igual pendiente ($m_1 = m_2 = 3$).
Paso 2: como pasa por el origen $(0, 0)$, su ordenada en el origen es $b = 0$; sustituye en $y = mx + b$: $y = 3x + 0$.
Resultado final: $y = 3x$.',0,3,'Nivel 3: Geometría analítica en el plano (recta y distancia)','Recta paralela por un punto dado','G5-N3-04',''),
('6384d834-b816-460c-81dd-c88a6d871b2b','matematicas',5,'Geometría analítica en el plano (recta y distancia)','Halla la ecuación de la recta perpendicular a y = 2x + 1 que pasa por (4, 3)','Tema: Geometría analítica en el plano (5.to Año · Matemática · Nivel 3).
Regla general: Si una recta tiene pendiente $m_1 \neq 0$, la pendiente de cualquier recta perpendicular a ella es $m_2 = -\frac{1}{m_1}$.
Desarrollo paso a paso para perpendicular a $y = 2x + 1$ por $(4, 3)$: Paso 1: la pendiente dada es $m_1 = 2$; la pendiente perpendicular es $m_2 = -\frac{1}{m_1} = -\frac{1}{2}$.
Paso 2: usa la ecuación punto-pendiente con $(4, 3)$: $y - 3 = -\frac{1}{2}(x - 4)$.
Paso 3: despeja $y$: $y - 3 = -\frac{1}{2}x + 2 \Rightarrow y = -\frac{1}{2}x + 5$.
Resultado final: $y = -\frac{1}{2}x + 5$.',0,3,'Nivel 3: Geometría analítica en el plano (recta y distancia)','Recta perpendicular por un punto dado','G5-N3-05',''),
('4c6eac43-00ee-4cb6-b91a-5a94fc4f866f','matematicas',5,'Cónicas (circunferencia, parábola, elipse e hipérbola)','Ecuación canónica de la circunferencia con centro en (0, 0) y radio r = 5','Tema: Cónicas (5.to Año · Matemática · Nivel 4).
Regla general: La circunferencia con centro en el origen $(0, 0)$ y radio $r$ tiene ecuación canónica $x^2 + y^2 = r^2$.
Desarrollo paso a paso para centro $(0, 0)$ y $r = 5$: Paso 1: sustituye $r = 5$ en $x^2 + y^2 = r^2$: $x^2 + y^2 = 5^2$.
Resultado final: $x^2 + y^2 = 25$.',0,4,'Nivel 4: Cónicas (circunferencia, parábola, elipse e hipérbola)','Ecuación canónica de la circunferencia con centro en el origen','G5-N4-01',''),
('39c9d520-e580-4a71-b046-04d8bd0deb0f','matematicas',5,'Cónicas (circunferencia, parábola, elipse e hipérbola)','Ecuación de la circunferencia con centro en C(3, -2) y radio r = 4','Tema: Cónicas (5.to Año · Matemática · Nivel 4).
Regla general: La circunferencia con centro en $C(h, k)$ y radio $r$ tiene ecuación $(x - h)^2 + (y - k)^2 = r^2$.
Desarrollo paso a paso para $C(3, -2)$ y $r = 4$: Paso 1: sustituye $h = 3$, $k = -2$ y $r = 4$ en $(x - h)^2 + (y - k)^2 = r^2$: $(x - 3)^2 + (y - (-2))^2 = 4^2$.
Resultado final: $(x - 3)^2 + (y + 2)^2 = 16$.',0,4,'Nivel 4: Cónicas (circunferencia, parábola, elipse e hipérbola)','Ecuación ordinaria de la circunferencia','G5-N4-02',''),
('0e3979aa-b990-4ef3-ac51-4605ff931a91','matematicas',5,'Cónicas (circunferencia, parábola, elipse e hipérbola)','Identifica el vértice de la parábola: (y - 1)^2 = 8(x + 3)','Tema: Cónicas (5.to Año · Matemática · Nivel 4).
Regla general: En la forma ordinaria $(y - k)^2 = 4p(x - h)$, el vértice de la parábola es $V(h, k)$.
Desarrollo paso a paso para $(y - 1)^2 = 8(x + 3)$: - Paso 1: compara con $(y - k)^2 = 4p(x - h)$, donde el vértice es $V(h, k)$: $x - h = x + 3 \Rightarrow h = -3$
$y - k = y - 1 \Rightarrow k = 1$
Resultado final: $V(-3, 1)$.',0,4,'Nivel 4: Cónicas (circunferencia, parábola, elipse e hipérbola)','Vértice de una parábola','G5-N4-03',''),
('8c2b4f97-8ba2-449f-871b-7ff2454265f6','matematicas',5,'Cónicas (circunferencia, parábola, elipse e hipérbola)','Dada la elipse x^2/16 + y^2/9 = 1, indica las longitudes de sus semiejes mayor y menor','Tema: Cónicas (5.to Año · Matemática · Nivel 4).
Regla general: En una elipse $\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$, el denominador mayor corresponde al cuadrado del semieje mayor ($a^2$) y el menor al cuadrado del semieje menor ($b^2$).
Desarrollo paso a paso para $\frac{x^2}{16} + \frac{y^2}{9} = 1$: - Paso 1: identifica $a^2$ y $b^2$: $a^2 = 16 \Rightarrow a = \sqrt{16} = 4$ (semieje mayor)
$b^2 = 9 \Rightarrow b = \sqrt{9} = 3$ (semieje menor)
Resultado final: Semieje mayor $a = 4$, $\quad$ Semieje menor $b = 3$.',0,4,'Nivel 4: Cónicas (circunferencia, parábola, elipse e hipérbola)','Semiejes de una elipse','G5-N4-04',''),
('ab3eb523-44ec-45a0-8cdf-65e62a218acd','quimica',4,'Molaridad directa','Calcular la molaridad de una disolución con n = 0,5 mol de KNO3 en un volumen V = 250 mL (0,25 L).','Datos: n = 0,5 mol de KNO3, V = 250 mL = 0,25 L.
Fórmula: M = n / V_L.
Sustitución y cálculo: M = 0,5 mol / 0,25 L = 2,0 mol/L (o 2,0 M).
Resultado: 2,0 mol/L (2,0 M).',0,1,'Nivel Básico','Molaridad directa','QUI4-N1-04',''),
('e2d8c60c-9192-4f00-9d46-6a5eba127d2b','matematicas',5,'Cónicas (circunferencia, parábola, elipse e hipérbola)','Dada la hipérbola x^2/25 - y^2/4 = 1, indica los valores de a y b','Tema: Cónicas (5.to Año · Matemática · Nivel 4).
Regla general: En la hipérbola $\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$, $a^2$ es el denominador del término positivo y $b^2$ el del término negativo.
Desarrollo paso a paso para $\frac{x^2}{25} - \frac{y^2}{4} = 1$: - Paso 1: identifica $a^2$ y $b^2$: $a^2 = 25 \Rightarrow a = \sqrt{25} = 5$
$b^2 = 4 \Rightarrow b = \sqrt{4} = 2$
Resultado final: $a = 5, \quad b = 2$.',0,4,'Nivel 4: Cónicas (circunferencia, parábola, elipse e hipérbola)','Parámetros a y b de una hipérbola','G5-N4-05',''),
('8cd73ce6-acf0-4a2b-8e85-ed7b95850093','matematicas',5,'Introducción a límites, derivadas o matrices','Calcula el límite: lim_{x->3} (2x^2 - 5x + 1)','Tema: Introducción a límites, derivadas o matrices (5.to Año · Matemática · Nivel 5).
Regla general: En funciones polinómicas (continuas en todos los reales), el límite cuando $x \to c$ se calcula evaluando directamente $x = c$.
Desarrollo paso a paso para $\lim_{x \to 3} (2x^2 - 5x + 1)$: Paso 1: al ser un polinomio (función continua), evalúa directamente sustituyendo $x = 3$: $2(3)^2 - 5(3) + 1 = 2(9) - 15 + 1 = 18 - 15 + 1$.
Resultado final: $4$.',0,5,'Nivel 5: Introducción a límites, derivadas o matrices','Límite por sustitución directa','G5-N5-01',''),
('795c0d0e-9d27-4abd-942b-22520c32d2c1','matematicas',5,'Introducción a límites, derivadas o matrices','Calcula el límite indeterminado: lim_{x->2} (x^2 - 4) / (x - 2)','Tema: Introducción a límites, derivadas o matrices (5.to Año · Matemática · Nivel 5).
Regla general: Si la sustitución directa produce una indeterminación $\frac{0}{0}$, se factoriza para simplificar el factor que anula el denominador y luego se vuelve a evaluar.
Desarrollo paso a paso para $\lim_{x \to 2} \frac{x^2 - 4}{x - 2}$: Paso 1: al evaluar $x = 2$, resulta $\frac{2^2 - 4}{2 - 2} = \frac{0}{0}$ (indeterminación).
Paso 2: factoriza el numerador como diferencia de cuadrados para eliminar la indeterminación: $\lim_{x \to 2} \frac{(x + 2)(x - 2)}{x - 2}$.
Paso 3: cancela $(x - 2)$ y evalúa $x = 2$ en la expresión resultante: $\lim_{x \to 2} (x + 2) = 2 + 2 = 4$.
Resultado final: $4$.',0,5,'Nivel 5: Introducción a límites, derivadas o matrices','Límite indeterminado 0/0 por factorización','G5-N5-02',''),
('73477f5e-343f-4591-8833-1992e41737db','matematicas',5,'Introducción a límites, derivadas o matrices','Halla la derivada de f(x) = 5x^3 - 4x^2 + 7x - 9','Tema: Introducción a límites, derivadas o matrices (5.to Año · Matemática · Nivel 5).
Regla general: La derivada de $x^n$ es $n \cdot x^{n-1}$ y la derivada de una constante es $0$.
Desarrollo paso a paso para $f(x) = 5x^3 - 4x^2 + 7x - 9$: - Paso 1: aplica la regla de la potencia $\frac{d}{dx}(x^n) = n \cdot x^{n-1}$ término a término y recuerda que la derivada de una constante es $0$: $(5x^3)'' = 5 \cdot 3x^{3-1} = 15x^2$
$(-4x^2)'' = -4 \cdot 2x^{2-1} = -8x$
$(7x)'' = 7 \cdot 1x^0 = 7$
$(-9)'' = 0$
Resultado final: $f''(x) = 15x^2 - 8x + 7$.',0,5,'Nivel 5: Introducción a límites, derivadas o matrices','Derivada de un polinomio por regla de la potencia','G5-N5-03',''),
('ba7f39bf-acda-434d-82ad-9e6e55f07b2a','matematicas',5,'Introducción a límites, derivadas o matrices','Halla la derivada de g(x) = 3*sin(x) + 2*e^x','Tema: Introducción a límites, derivadas o matrices (5.to Año · Matemática · Nivel 5).
Regla general: Se aplican las derivadas inmediatas $(\sin(x))'' = \cos(x)$ y $(e^x)'' = e^x$, conservando los factores constantes.
Desarrollo paso a paso para $g(x) = 3\sin(x) + 2e^x$: Paso 1: aplica derivadas inmediatas: $(\sin(x))'' = \cos(x)$ y $(e^x)'' = e^x$, manteniendo las constantes que multiplican: $g''(x) = 3\cos(x) + 2e^x$.
Resultado final: $g''(x) = 3\cos(x) + 2e^x$.',0,5,'Nivel 5: Introducción a límites, derivadas o matrices','Derivadas de funciones trigonométricas y exponenciales','G5-N5-04',''),
('09ea5634-1f65-4d91-ae56-494a3eb502a3','matematicas',5,'Introducción a límites, derivadas o matrices','Calcula la suma de matrices: [[1, 2], [3, 4]] + [[5, -1], [0, 2]]','Tema: Introducción a límites, derivadas o matrices (5.to Año · Matemática · Nivel 5).
Regla general: Dos matrices del mismo orden se suman sumando elemento a elemento en su misma posición (fila y columna).
Desarrollo paso a paso para $\begin{pmatrix} 1 & 2 \\ 3 & 4 \end{pmatrix} + \begin{pmatrix} 5 & -1 \\ 0 & 2 \end{pmatrix}$: Paso 1: suma los elementos que ocupan exactamente la misma posición (fila y columna): $\begin{pmatrix} 1 + 5 & 2 + (-1) \\ 3 + 0 & 4 + 2 \end{pmatrix}$.
Resultado final: $\begin{pmatrix} 6 & 1 \\ 3 & 6 \end{pmatrix}$.',0,5,'Nivel 5: Introducción a límites, derivadas o matrices','Suma de matrices','G5-N5-05',''),
('c41e3177-965b-44f1-a1a7-9f12c4b228c5','matematicas',6,'Álgebra matricial y determinantes','Multiplica las matrices: [[2, -1], [3, 4]] * [[1, 0], [-2, 5]]','Tema: Álgebra matricial y determinantes (6.to Año · Matemática · Nivel 1).
Regla general: Para multiplicar dos matrices $A \cdot B$, cada entrada $(i, j)$ del producto se obtiene multiplicando la fila $i$ de $A$ por la columna $j$ de $B$ elemento a elemento y sumando los productos.
Desarrollo paso a paso para $\begin{pmatrix} 2 & -1 \\ 3 & 4 \end{pmatrix} \cdot \begin{pmatrix} 1 & 0 \\ -2 & 5 \end{pmatrix}$: - Paso 1: multiplica cada fila de la primera matriz por cada columna de la segunda (elemento a elemento y sumando): Fila 1, Columna 1: $(2)(1) + (-1)(-2) = 2 + 2 = 4$
Fila 1, Columna 2: $(2)(0) + (-1)(5) = 0 - 5 = -5$
Fila 2, Columna 1: $(3)(1) + (4)(-2) = 3 - 8 = -5$
Fila 2, Columna 2: $(3)(0) + (4)(5) = 0 + 20 = 20$
Resultado final: $\begin{pmatrix} 4 & -5 \\ -5 & 20 \end{pmatrix}$.',0,1,'Nivel 1: Álgebra matricial y determinantes','Multiplicación de matrices','G6-N1-01',''),
('fcc5a470-e1de-432d-b895-20410229c72c','matematicas',6,'Álgebra matricial y determinantes','Calcula el determinante 2x2: det([[5, -3], [2, 4]])','Tema: Álgebra matricial y determinantes (6.to Año · Matemática · Nivel 1).
Regla general: El determinante de una matriz $2 \times 2$ dada por $\begin{pmatrix} a & b \\ c & d \end{pmatrix}$ es $\det = a \cdot d - b \cdot c$.
Desarrollo paso a paso para $\det \begin{pmatrix} 5 & -3 \\ 2 & 4 \end{pmatrix}$: Paso 1: multiplica la diagonal principal y réstale el producto de la diagonal secundaria ($\det = a \cdot d - b \cdot c$): $(5)(4) - (-3)(2) = 20 - (-6) = 20 + 6$.
Resultado final: $26$.',0,1,'Nivel 1: Álgebra matricial y determinantes','Determinante de orden 2x2','G6-N1-02',''),
('868c6f75-fc8a-4a92-a0fc-ea89b49fd8d7','fisica',3,'Operación en notación científica','Calcula (3 × 10⁴) × (2 × 10³).','Multiplicamos coeficientes: 3 × 2 = 6; sumamos exponentes: 10⁴⁺³ = 10⁷.
Resultado final: 6 × 10⁷.',1,4,'Nivel 4: Operación en notación científica','1. Naturaleza de la Física y Medición','F3-01-07','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/868c6f75-fc8a-4a92-a0fc-ea89b49fd8d7.jpeg?v=1797328473301'),
('8f9b579c-7fb0-47b8-91ec-617c7c17422c','matematicas',6,'Álgebra matricial y determinantes','Calcula el determinante 3x3 (Regla de Sarrus): det([[1, 2, 0], [-1, 3, 1], [2, 0, 4]])','Tema: Álgebra matricial y determinantes (6.to Año · Matemática · Nivel 1).
Regla general: Por la Regla de Sarrus en una matriz $3 \times 3$, se suman los productos de las tres diagonales principales (descendentes) y se resta la suma de los productos de las tres diagonales secundarias (ascendentes).
Desarrollo paso a paso para $\det \begin{pmatrix} 1 & 2 & 0 \\ -1 & 3 & 1 \\ 2 & 0 & 4 \end{pmatrix}$: Paso 1: suma los productos de las tres diagonales descendentes (de izquierda a derecha): $(1)(3)(4) + (2)(1)(2) + (0)(-1)(0) = 12 + 4 + 0 = 16$.
Paso 2: suma los productos de las tres diagonales ascendentes (de izquierda a derecha): $(2)(3)(0) + (0)(1)(1) + (4)(-1)(2) = 0 + 0 - 8 = -8$.
Paso 3: resta el segundo total al primero: $16 - (-8) = 16 + 8$.
Resultado final: $24$.',0,1,'Nivel 1: Álgebra matricial y determinantes','Determinante de orden 3x3 por Regla de Sarrus','G6-N1-03',''),
('0aba3df4-76d7-48df-8f41-c22a012a69d8','matematicas',6,'Álgebra matricial y determinantes','Halla la matriz inversa A^(-1) de A = [[4, 7], [1, 2]]','Tema: Álgebra matricial y determinantes (6.to Año · Matemática · Nivel 1).
Regla general: Para una matriz $A = \begin{pmatrix} a & b \\ c & d \end{pmatrix}$ con $\det(A) \neq 0$, su inversa es $A^{-1} = \frac{1}{\det(A)} \begin{pmatrix} d & -b \\ -c & a \end{pmatrix}$.
Desarrollo paso a paso para $A = \begin{pmatrix} 4 & 7 \\ 1 & 2 \end{pmatrix}$: Paso 1: calcula el determinante de $A$: $\det(A) = (4)(2) - (7)(1) = 8 - 7 = 1$.
Paso 2: aplica la fórmula $A^{-1} = \frac{1}{\det(A)} \begin{pmatrix} d & -b \\ -c & a \end{pmatrix}$ (intercambia la diagonal principal y cambia el signo de la secundaria): $A^{-1} = \frac{1}{1} \begin{pmatrix} 2 & -7 \\ -1 & 4 \end{pmatrix}$.
Resultado final: $A^{-1} = \begin{pmatrix} 2 & -7 \\ -1 & 4 \end{pmatrix}$.',0,1,'Nivel 1: Álgebra matricial y determinantes','Matriz inversa de orden 2x2','G6-N1-04',''),
('4c4318e9-bd62-427a-a199-e6a68eb12cd4','matematicas',6,'Álgebra matricial y determinantes','Resuelve el sistema 2x2 usando Regla de Cramer: 3x + 2y = 12 y x - y = -1','Tema: Álgebra matricial y determinantes (6.to Año · Matemática · Nivel 1).
Regla general: Si $\Delta \neq 0$, la Regla de Cramer da la solución única mediante $x = \frac{\Delta_x}{\Delta}$ e $y = \frac{\Delta_y}{\Delta}$, sustituyendo en cada caso la columna de la incógnita correspondiente por los términos independientes.
Desarrollo paso a paso para $\begin{cases} 3x + 2y = 12 \\ x - y = -1 \end{cases}$: Paso 1: calcula el determinante del sistema ($\Delta$): $\Delta = \det \begin{pmatrix} 3 & 2 \\ 1 & -1 \end{pmatrix} = (3)(-1) - (2)(1) = -3 - 2 = -5$.
Paso 2: calcula $\Delta_x$ (reemplazando la columna de $x$ por los términos independientes): $\Delta_x = \det \begin{pmatrix} 12 & 2 \\ -1 & -1 \end{pmatrix} = (12)(-1) - (2)(-1) = -12 + 2 = -10$.
Paso 3: calcula $\Delta_y$ (reemplazando la columna de $y$ por los términos independientes): $\Delta_y = \det \begin{pmatrix} 3 & 12 \\ 1 & -1 \end{pmatrix} = (3)(-1) - (12)(1) = -3 - 12 = -15$.
Paso 4: divide entre $\Delta$: $x = \frac{\Delta_x}{\Delta} = \frac{-10}{-5} = 2$ e $y = \frac{\Delta_y}{\Delta} = \frac{-15}{-5} = 3$.
Resultado final: $x = 2, \quad y = 3$.',0,1,'Nivel 1: Álgebra matricial y determinantes','Sistemas lineales 2x2 por Regla de Cramer','G6-N1-05',''),
('212ead2c-c945-4deb-adff-d50c7c1b13f6','matematicas',3,'Representación en la recta real con Pitágoras','Explica cómo ubicar √5 en la recta real usando un triángulo rectángulo.','Observamos que 5 = 2² + 1².
Trazamos un segmento horizontal de 2 unidades desde 0 y un segmento vertical perpendicular de 1 unidad; la hipotenusa mide √5 y se lleva a la recta con compás.
Resultado final: Hipotenusa de catetos 2 y 1 -> longitud exacta √5 sobre la recta real.',1,1,'Nivel 1: Representación en la recta real con Pitágoras','1. Conjunto de los Números Reales (ℝ)','U3-01-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/212ead2c-c945-4deb-adff-d50c7c1b13f6.jpeg?v=1797256374687'),
('a93e3373-b6eb-4d1e-983f-370ede1a7617','matematicas',6,'Límites avanzados y continuidad','Calcula el límite: lim_{x->4} (sqrt(x) - 2) / (x - 4)','Tema: Límites avanzados y continuidad (6.to Año · Matemática · Nivel 2).
Regla general: Ante una indeterminación $\frac{0}{0}$ con raíces cuadradas, se multiplica numerador y denominador por la expresión conjugada para eliminar el radical y cancelar el factor que genera el cero.
Desarrollo paso a paso para $\lim_{x \to 4} \frac{\sqrt{x} - 2}{x - 4}$: Paso 1: al evaluar $x = 4$, da $\frac{0}{0}$ (indeterminado); multiplica numerador y denominador por el conjugado $(\sqrt{x} + 2)$: $\lim_{x \to 4} \frac{(\sqrt{x} - 2)(\sqrt{x} + 2)}{(x - 4)(\sqrt{x} + 2)} = \lim_{x \to 4} \frac{x - 4}{(x - 4)(\sqrt{x} + 2)}$.
Paso 2: cancela $(x - 4)$ y evalúa $x = 4$: $\lim_{x \to 4} \frac{1}{\sqrt{x} + 2} = \frac{1}{\sqrt{4} + 2} = \frac{1}{2 + 2}$.
Resultado final: $\frac{1}{4}$.',0,2,'Nivel 2: Límites avanzados y continuidad','Límites indeterminados con radicales por racionalización','G6-N2-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/6/a93e3373-b6eb-4d1e-983f-370ede1a7617.jpeg?v=1797063759480'),
('d2777508-ea44-49a7-9321-cb7fc6f365ab','matematicas',6,'Límites avanzados y continuidad','Calcula el límite trigonométrico: lim_{x->0} sin(5x) / x','Tema: Límites avanzados y continuidad (6.to Año · Matemática · Nivel 2).
Regla general: Se apoya en el límite trigonométrico notable $\lim_{u \to 0} \frac{\sin(u)}{u} = 1$, ajustando el coeficiente para que el argumento del seno y el denominador coincidan.
Desarrollo paso a paso para $\lim_{x \to 0} \frac{\sin(5x)}{x}$: Paso 1: multiplica y divide por $5$ para igualar el denominador al argumento del seno ($5x$) y aplicar $\lim_{u \to 0} \frac{\sin(u)}{u} = 1$: $5 \cdot \lim_{x \to 0} \frac{\sin(5x)}{5x} = 5 \cdot 1$.
Resultado final: $5$.',0,2,'Nivel 2: Límites avanzados y continuidad','Límite trigonométrico fundamental','G6-N2-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/6/d2777508-ea44-49a7-9321-cb7fc6f365ab.jpeg?v=1797063943997'),
('45f7ec63-e2c6-4811-ae26-ea888ac7761e','fisica',3,'Gráfica velocidad-tiempo (v-t) en MRU','En una gráfica v-t con v = 6 m/s constante entre t = 0 y t = 4 s, calcula el área bajo la curva.','Área del rectángulo: base × altura = 4 s × 6 m/s = 24 m (desplazamiento).
Resultado final: Área = 24 m.',2,3,'Nivel 3: Gráfica velocidad-tiempo (v-t) en MRU','3. Conceptos Básicos y MRU','F3-03-06',''),
('a3aefa6f-0677-4ce0-9be9-ede09361bbda','matematicas',6,'Límites avanzados y continuidad','Determina el valor de k para que f(x) = {x^2 + 1 si x <= 2; kx - 1 si x > 2} sea continua en x = 2','Tema: Límites avanzados y continuidad (6.to Año · Matemática · Nivel 2).
Regla general: Una función es continua en $x = a$ si existe $\lim_{x \to a} f(x)$ y coincide con $f(a)$; en funciones a trozos esto exige que los límites laterales en $x = a$ sean iguales.
Desarrollo paso a paso para continuidad en $x = 2$: - Paso 1: para que exista continuidad en $x = 2$, los límites laterales deben ser iguales al valor de la función en ese punto ($\lim_{x \to 2^-} f(x) = \lim_{x \to 2^+} f(x)$): Por la izquierda ($x \le 2$): $(2)^2 + 1 = 5$.
Por la derecha ($x > 2$): $k(2) - 1 = 2k - 1$.
Paso 2: iguala ambas expresiones y despeja $k$: $2k - 1 = 5 \Rightarrow 2k = 6 \Rightarrow k = 3$.
Resultado final: $k = 3$.',0,2,'Nivel 2: Límites avanzados y continuidad','Continuidad de funciones a trozos','G6-N2-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/6/a3aefa6f-0677-4ce0-9be9-ede09361bbda.jpeg?v=1797064087047'),
('e961dc4e-82f3-4b5f-883b-7f8b793ed58c','matematicas',6,'Derivadas (regla del producto, cociente y cadena) y aplicaciones','Deriva aplicando regla del producto: f(x) = x^2 * ln(x)','Tema: Derivadas y aplicaciones (6.to Año · Matemática · Nivel 3).
Regla general: La regla del producto establece que $(u \cdot v)'' = u'' \cdot v + u \cdot v''$.
Desarrollo paso a paso para $f(x) = x^2 \ln(x)$: Paso 1: aplica $(u \cdot v)'' = u'' \cdot v + u \cdot v''$ con $u = x^2 \Rightarrow u'' = 2x$ y $v = \ln(x) \Rightarrow v'' = \frac{1}{x}$: $f''(x) = (2x)\ln(x) + x^2\left(\frac{1}{x}\right)$.
Paso 2: simplifica $\frac{x^2}{x} = x$: $f''(x) = 2x\ln(x) + x$.
Resultado final: $f''(x) = 2x\ln(x) + x$ (o $x(2\ln(x) + 1)$).',0,3,'Nivel 3: Derivadas (regla del producto, cociente y cadena) y aplicaciones','Regla del producto en derivadas','G6-N3-01',''),
('fe3acf2d-cd45-4826-a57d-c6a65b60c669','matematicas',6,'Derivadas (regla del producto, cociente y cadena) y aplicaciones','Deriva aplicando regla del cociente: g(x) = (2x + 1) / (x - 3)','Tema: Derivadas y aplicaciones (6.to Año · Matemática · Nivel 3).
Regla general: La regla del cociente establece que $\left(\frac{u}{v}\right)'' = \frac{u'' \cdot v - u \cdot v''}{v^2}$ (con $v \neq 0$).
Desarrollo paso a paso para $g(x) = \frac{2x + 1}{x - 3}$: Paso 1: aplica $\left(\frac{u}{v}\right)'' = \frac{u'' \cdot v - u \cdot v''}{v^2}$ con $u = 2x + 1 \Rightarrow u'' = 2$ y $v = x - 3 \Rightarrow v'' = 1$: $g''(x) = \frac{2(x - 3) - (2x + 1)(1)}{(x - 3)^2}$.
Paso 2: desarrolla y reduce el numerador: $\frac{2x - 6 - 2x - 1}{(x - 3)^2} = \frac{-7}{(x - 3)^2}$.
Resultado final: $g''(x) = -\frac{7}{(x - 3)^2}$.',0,3,'Nivel 3: Derivadas (regla del producto, cociente y cadena) y aplicaciones','Regla del cociente en derivadas','G6-N3-02',''),
('a59b6357-ee1e-4ea2-8376-bc0c0c80931e','matematicas',6,'Derivadas (regla del producto, cociente y cadena) y aplicaciones','Halla los puntos críticos (máximos o mínimos) de f(x) = x^3 - 3x^2 - 9x + 2','Tema: Derivadas y aplicaciones (6.to Año · Matemática · Nivel 3).
Regla general: Los números críticos se obtienen donde $f''(x) = 0$ o no existe; el criterio de la segunda derivada clasifica en máximo local si $f''''(x) < 0$ y mínimo local si $f''''(x) > 0$.
Desarrollo paso a paso para $f(x) = x^3 - 3x^2 - 9x + 2$: Paso 1: calcula la primera derivada e iguálala a cero: $f''(x) = 3x^2 - 6x - 9 = 0$.
Paso 2: divide entre $3$ para simplificar: $x^2 - 2x - 3 = 0$, y factoriza: $(x - 3)(x + 1) = 0 \Rightarrow x_1 = 3, \quad x_2 = -1$.
- Paso 3: evalúa cada valor en $f(x)$ para obtener sus coordenadas $(x, y)$ y usa $f''''(x) = 6x - 6$ para clasificarlos: Para $x = -1$: $f(-1) = (-1)^3 - 3(-1)^2 - 9(-1) + 2 = -1 - 3 + 9 + 2 = 7$. Como $f''''(-1) = -12 < 0$, es un máximo local en $(-1, 7)$.
Para $x = 3$: $f(3) = (3)^3 - 3(3)^2 - 9(3) + 2 = 27 - 27 - 27 + 2 = -25$. Como $f''''(3) = 12 > 0$, es un mínimo local en $(3, -25)$.
Resultado final: Máximo local en $(-1, 7)$ y mínimo local en $(3, -25)$.',0,3,'Nivel 3: Derivadas (regla del producto, cociente y cadena) y aplicaciones','Puntos críticos, máximos y mínimos locales','G6-N3-05',''),
('2f36096a-8684-45f3-91fb-4b2494cb1ea5','matematicas',6,'Cálculo integral (indefinidas y definidas)','Resuelve la integral: integral (e^(3x) - sin(x)) dx','Tema: Cálculo integral (6.to Año · Matemática · Nivel 4).
Regla general: Se aplican las fórmulas inmediatas $\int e^{kx}\,dx = \frac{1}{k}e^{kx} + C$ (con $k \neq 0$) y $\int \sin(x)\,dx = -\cos(x) + C$.
Desarrollo paso a paso para $\int \left(e^{3x} - \sin(x)\right)\,dx$: Paso 1: recuerda que $\int e^{kx}\,dx = \frac{1}{k}e^{kx}$ y $\int \sin(x)\,dx = -\cos(x)$: $\frac{1}{3}e^{3x} - (-\cos(x)) + C$.
Resultado final: $\frac{1}{3}e^{3x} + \cos(x) + C$.',0,4,'Nivel 4: Cálculo integral (indefinidas y definidas)','Integrales exponenciales y trigonométricas inmediatas','G6-N4-03',''),
('ee31e915-1d62-4b59-a9e4-98a9362e27f3','matematicas',6,'Derivadas (regla del producto, cociente y cadena) y aplicaciones','Deriva la función compuesta: y = e^(4x) + cos(2x)','Tema: Derivadas y aplicaciones (6.to Año · Matemática · Nivel 3).
Regla general: Aplicando la regla de la cadena, $(e^u)'' = e^u \cdot u''$ y $(\cos(u))'' = -\sin(u) \cdot u''$.
Desarrollo paso a paso para $y = e^{4x} + \cos(2x)$: - Paso 1: aplica regla de la cadena a cada término: $(e^u)'' = e^u \cdot u'' \Rightarrow e^{4x} \cdot 4 = 4e^{4x}$
$(\cos(u))'' = -\sin(u) \cdot u'' \Rightarrow -\sin(2x) \cdot 2 = -2\sin(2x)$
Resultado final: $y'' = 4e^{4x} - 2\sin(2x)$.',0,3,'Nivel 3: Derivadas (regla del producto, cociente y cadena) y aplicaciones','Derivada de funciones exponenciales y trigonométricas compuestas','G6-N3-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/6/ee31e915-1d62-4b59-a9e4-98a9362e27f3.jpeg?v=1797291984509'),
('4e8405c1-c6c8-4df1-ab1a-8f06ad59c63b','matematicas',6,'Vectores en R^3 y probabilidad / estadística','Calcula la media aritmética y la varianza poblacional del conjunto de datos: {2, 4, 6, 8}','Tema: Vectores en $\mathbb{R}^3$ y probabilidad / estadística (6.to Año · Matemática · Nivel 5).
Regla general: Para una población de $N$ datos $x_1, x_2, \dots, x_N$, la media es $\bar{x} = \frac{1}{N}\sum_{i=1}^{N} x_i$ y la varianza poblacional es $\sigma^2 = \frac{1}{N}\sum_{i=1}^{N} (x_i - \bar{x})^2$.
Desarrollo paso a paso para $\{2, 4, 6, 8\}$: Paso 1: calcula la media aritmética ($N = 4$ datos): $\bar{x} = \frac{2 + 4 + 6 + 8}{4} = \frac{20}{4} = 5$.
- Paso 2: calcula las desviaciones respecto a la media al cuadrado $(x_i - \bar{x})^2$: $(2 - 5)^2 = (-3)^2 = 9$
$(4 - 5)^2 = (-1)^2 = 1$
$(6 - 5)^2 = (1)^2 = 1$
$(8 - 5)^2 = (3)^2 = 9$
Paso 3: promedia esos cuadrados dividiendo entre $N = 4$: $\sigma^2 = \frac{9 + 1 + 1 + 9}{4} = \frac{20}{4} = 5$.
Resultado final: Media $\bar{x} = 5$, $\quad$ Varianza poblacional $\sigma^2 = 5$.',0,5,'Nivel 5: Vectores en R^3 y probabilidad / estadística','Media aritmética y varianza poblacional','G6-N5-05',''),
('b4bbbd1a-3eab-467a-abe7-2d01b83e7559','matematicas',6,'Cálculo integral (indefinidas y definidas)','Resuelve por sustitución: integral 2x(x^2 + 3)^5 dx','Tema: Cálculo integral (6.to Año · Matemática · Nivel 4).
Regla general: En la integración por sustitución se elige $u = g(x)$ de modo que $du = g''(x)\,dx$ aparezca en el integrando, se integra en términos de $u$ y luego se regresa a la variable original.
Desarrollo paso a paso para $\int 2x(x^2 + 3)^5\,dx$: Paso 1: define $u = x^2 + 3$. Deriva para hallar el diferencial: $du = 2x\,dx$.
Paso 2: sustituye en la integral e integra respecto a $u$: $\int u^5\,du = \frac{u^6}{6} + C$.
Paso 3: devuelve el cambio de variable ($u = x^2 + 3$).
Resultado final: $\frac{(x^2 + 3)^6}{6} + C$.',0,4,'Nivel 4: Cálculo integral (indefinidas y definidas)','Integración por sustitución o cambio de variable','G6-N4-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/6/b4bbbd1a-3eab-467a-abe7-2d01b83e7559.jpeg?v=1797292116614'),
('c6716f2b-71cf-4c77-a356-f739f6898c2c','matematicas',6,'Cálculo integral (indefinidas y definidas)','Calcula la integral definida: integral desde 1 hasta 3 de (3x^2 + 2) dx','Tema: Cálculo integral (6.to Año · Matemática · Nivel 4).
Regla general: Si $F$ es una primitiva de $f$ continua en $[a, b]$, el Teorema Fundamental del Cálculo / Regla de Barrow establece que $\int_a^b f(x)\,dx = F(b) - F(a)$.
Desarrollo paso a paso para $\int_{1}^{3} (3x^2 + 2)\,dx$: Paso 1: halla la primitiva (antiderivada): $F(x) = 3\left(\frac{x^3}{3}\right) + 2x = x^3 + 2x$.
- Paso 2: aplica la Regla de Barrow $F(3) - F(1)$: $F(3) = 3^3 + 2(3) = 27 + 6 = 33$
$F(1) = 1^3 + 2(1) = 1 + 2 = 3$
$33 - 3 = 30$
Resultado final: $30$.',0,4,'Nivel 4: Cálculo integral (indefinidas y definidas)','Integral definida y Regla de Barrow','G6-N4-04',''),
('adf630c2-f4b5-4fcc-9b5f-db8e00d9bdb3','matematicas',6,'Cálculo integral (indefinidas y definidas)','Calcula el área bajo la curva y = x^2 en el intervalo [0, 2]','Tema: Cálculo integral (6.to Año · Matemática · Nivel 4).
Regla general: Si $f(x) \ge 0$ en $[a, b]$, el área de la región comprendida entre la curva $y = f(x)$, el eje $x$ y las rectas $x = a$, $x = b$ es $A = \int_a^b f(x)\,dx$.
Desarrollo paso a paso para $y = x^2$ en $[0, 2]$: Paso 1: como $x^2 \ge 0$ en todo $[0, 2]$, el área es la integral definida $A = \int_{0}^{2} x^2\,dx$: $A = \left[ \frac{x^3}{3} \right]_{0}^{2} = \frac{2^3}{3} - \frac{0^3}{3} = \frac{8}{3} - 0$.
Resultado final: $\frac{8}{3}\text{ unidades cuadradas}$ (o $\approx 2.67\text{ u}^2$).',0,4,'Nivel 4: Cálculo integral (indefinidas y definidas)','Área bajo una curva mediante integral definida','G6-N4-05',''),
('f2d8b392-e69a-4808-8388-f6eb38b83f5a','matematicas',6,'Vectores en R^3 y probabilidad / estadística','Dados u = (2, -1, 3) y v = (1, 4, -2), calcula el producto escalar u · v','Tema: Vectores en $\mathbb{R}^3$ y probabilidad / estadística (6.to Año · Matemática · Nivel 5).
Regla general: El producto escalar de dos vectores $\vec{u} = (u_1, u_2, u_3)$ y $\vec{v} = (v_1, v_2, v_3)$ en $\mathbb{R}^3$ es $\vec{u} \cdot \vec{v} = u_1v_1 + u_2v_2 + u_3v_3$.
Desarrollo paso a paso para $\vec{u} = (2, -1, 3)$ y $\vec{v} = (1, 4, -2)$: Paso 1: multiplica componente a componente y suma los resultados ($\vec{u} \cdot \vec{v} = u_1v_1 + u_2v_2 + u_3v_3$): $(2)(1) + (-1)(4) + (3)(-2) = 2 - 4 - 6$.
Resultado final: $-8$.',0,5,'Nivel 5: Vectores en R^3 y probabilidad / estadística','Producto escalar o punto en R^3','G6-N5-01',''),
('66a47ef4-c702-416b-9a5d-006d8c30bebe','matematicas',6,'Vectores en R^3 y probabilidad / estadística','Calcula el producto vectorial u x v para u = (1, 0, 2) y v = (0, 3, 1)','Tema: Vectores en $\mathbb{R}^3$ y probabilidad / estadística (6.to Año · Matemática · Nivel 5).
Regla general: El producto vectorial $\vec{u} \times \vec{v}$ en $\mathbb{R}^3$ se calcula expandiendo el determinante simbólico con $\hat{i}, \hat{j}, \hat{k}$ en la primera fila, las componentes de $\vec{u}$ en la segunda y las de $\vec{v}$ en la tercera.
Desarrollo paso a paso para $\vec{u} = (1, 0, 2)$ y $\vec{v} = (0, 3, 1)$: Paso 1: plantea el determinante simbólico con los vectores unitarios $\hat{i}, \hat{j}, \hat{k}$: $\vec{u} \times \vec{v} = \begin{vmatrix} \hat{i} & \hat{j} & \hat{k} \\ 1 & 0 & 2 \\ 0 & 3 & 1 \end{vmatrix}$.
- Paso 2: expande por cofactores de la primera fila: Componente $\hat{i}$: $(0 \cdot 1 - 2 \cdot 3) = -6$
Componente $\hat{j}$: $-(1 \cdot 1 - 2 \cdot 0) = -1$
Componente $\hat{k}$: $(1 \cdot 3 - 0 \cdot 0) = 3$
Resultado final: $(-6, -1, 3)$ (o $-6\hat{i} - \hat{j} + 3\hat{k}$).',0,5,'Nivel 5: Vectores en R^3 y probabilidad / estadística','Producto vectorial o cruz en R^3','G6-N5-02',''),
('36f62211-a7d6-4cc0-aa6e-a2f11a4affc5','matematicas',6,'Vectores en R^3 y probabilidad / estadística','Halla la norma (módulo) del vector w = (3, -4, 12)','Tema: Vectores en $\mathbb{R}^3$ y probabilidad / estadística (6.to Año · Matemática · Nivel 5).
Regla general: La norma o módulo de un vector $\vec{w} = (x, y, z)$ en $\mathbb{R}^3$ es $\Vert\vec{w}\Vert = \sqrt{x^2 + y^2 + z^2}$.
Desarrollo paso a paso para $\vec{w} = (3, -4, 12)$: Paso 1: aplica $\Vert\vec{w}\Vert = \sqrt{x^2 + y^2 + z^2}$: $\Vert\vec{w}\Vert = \sqrt{3^2 + (-4)^2 + 12^2} = \sqrt{9 + 16 + 144} = \sqrt{169}$.
Resultado final: $13$.',0,5,'Nivel 5: Vectores en R^3 y probabilidad / estadística','Norma o módulo de un vector en R^3','G6-N5-03','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('e18bdd7d-f1ee-471a-a85b-336053e149dc','matematicas',6,'Vectores en R^3 y probabilidad / estadística','Se lanzan dos dados equilibrados. ¿Cuál es la probabilidad de que la suma de sus caras sea 7?','Tema: Vectores en $\mathbb{R}^3$ y probabilidad / estadística (6.to Año · Matemática · Nivel 5).
Regla general: En un espacio muestral equiprobable finito, la Regla de Laplace define $P(A) = \frac{\text{Casos favorables a } A}{\text{Total de casos posibles}}$.
Desarrollo paso a paso para suma igual a $7$ con dos dados: Paso 1: calcula el número total de casos posibles al lanzar dos dados de 6 caras: $6 \times 6 = 36$.
Paso 2: lista los pares favorables cuya suma es $7$: $(1, 6), \ (2, 5), \ (3, 4), \ (4, 3), \ (5, 2), \ (6, 1) \rightarrow 6\text{ casos favorables}$.
Paso 3: aplica la Regla de Laplace $P = \frac{\text{Casos favorables}}{\text{Casos posibles}} = \frac{6}{36}$, y simplifica dividiendo entre $6$.
Resultado final: $\frac{1}{6}$ (o $\approx 16.67\%$).',0,5,'Nivel 5: Vectores en R^3 y probabilidad / estadística','Probabilidad clásica y Regla de Laplace','G6-N5-04',''),
('3f5de3ad-a418-4519-854f-6af14d5cf391','fisica',3,'Encuentro entre dos móviles en sentidos opuestos','Dos autos separados 180 km salen al encuentro a 40 km/h y 50 km/h. ¿En cuánto tiempo se encuentran?','Se acercan a velocidad relativa 40 + 50 = 90 km/h.
t = 180 km / 90 km/h = 2 horas.
Resultado final: Se encuentran a las 2 horas.',2,4,'Nivel 4: Encuentro entre dos móviles en sentidos opuestos','3. Conceptos Básicos y MRU','F3-03-07',''),
('d9a882a6-2dde-447e-bbe1-cc9fc9dcb106','matematicas',1,'Propiedades de la potenciación en ℕ','Simplifica aplicando propiedades de las potencias y expresa el resultado final como una sola potencia: (3⁷ × 3⁴) / 3⁸ y (5²)³.','1. Primera expresión: En el numerador (producto de potencias de igual base, se suman exponentes): 3⁷ × 3⁴ = 3^(7+4) = 3¹¹.
En el cociente de potencias de igual base (se restan exponentes): 3¹¹ / 3⁸ = 3^(11-8) = 3³.
2. Segunda expresión: Potencia de una potencia (se multiplican exponentes): (5²)³ = 5^(2×3) = 5⁶.
Resultado final: (3⁷ × 3⁴) / 3⁸ = 3³ (cuyo valor numérico es 27).
(5²)³ = 5⁶.',1,3,'Nivel 3: Propiedades de la potenciación en ℕ','1. Conjunto de los Números Naturales (ℕ)','NUM-N-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/d9a882a6-2dde-447e-bbe1-cc9fc9dcb106.jpeg?v=1797197830961'),
('79f04538-a8d4-4c41-af86-642c72d0093d','matematicas',3,'Productos notables y simplificación algebraica inicial','(x + 7)(x - 3)','Tema: Productos notables y simplificación algebraica inicial (3.er Año · Matemática · Nivel 1).
Regla general: El producto de $(x + a)(x + b)$ es igual al cuadrado del término común, más la suma algebraica de los no comunes por el común, más el producto de los no comunes: $(x + a)(x + b) = x^2 + (a + b)x + a \cdot b$.
Desarrollo paso a paso para $(x + 7)(x - 3)$: Paso 1: cuadrado del común: $x^2$.
Paso 2: suma de no comunes por el común: $(7 - 3)x = 4x$.
Paso 3: producto de los no comunes: $(7)(-3) = -21$.
Resultado final: $x^2 + 4x - 21$.',0,1,'Nivel 1: Productos notables y simplificación algebraica inicial','Binomios con término común','G3-N1-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/79f04538-a8d4-4c41-af86-642c72d0093d.jpeg?v=1797106921830'),
('1390c687-648e-4fd7-bb00-f75426d56f85','matematicas',3,'Productos notables y simplificación algebraica inicial','(2x - 1)^3','Tema: Productos notables y simplificación algebraica inicial (3.er Año · Matemática · Nivel 1).
Regla general: El cubo de una diferencia es igual al cubo del primer término, menos el triple del cuadrado del primero por el segundo, más el triple del primero por el cuadrado del segundo, menos el cubo del segundo: $(a - b)^3 = a^3 - 3a^2b + 3ab^2 - b^3$.
Desarrollo paso a paso para $(2x - 1)^3$: Paso 1: sustituye $a = 2x$ y $b = 1$: $(2x)^3 - 3(2x)^2(1) + 3(2x)(1)^2 - (1)^3$.
Paso 2: desarrolla primero las potencias: $8x^3 - 3(4x^2)(1) + 3(2x)(1) - 1$.
Paso 3: multiplica los coeficientes: $8x^3 - 12x^2 + 6x - 1$.
Resultado final: $8x^3 - 12x^2 + 6x - 1$.',0,1,'Nivel 1: Productos notables y simplificación algebraica inicial','Cubo de una diferencia','G3-N1-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/1390c687-648e-4fd7-bb00-f75426d56f85.jpeg?v=1797107043507'),
('54b3b47b-628b-4cef-86d6-9765ee0f5ea1','matematicas',3,'Factorización básica y trinomios','12x^3y^2 - 18x^2y^3 + 24x^2y^2','Tema: Factorización básica y trinomios (3.er Año · Matemática · Nivel 2).
Regla general: Se extrae el M.C.D. de los coeficientes y las letras repetidas en todos los términos con su menor exponente; luego se divide cada término entre ese factor común.
Desarrollo paso a paso para $12x^3y^2 - 18x^2y^3 + 24x^2y^2$: Paso 1: halla el M.C.D. de los coeficientes $(12, 18, 24)$, que es $6$.
Paso 2: toma las letras repetidas en todos los términos con su menor exponente: $x^2y^2$. El factor común es $6x^2y^2$.
Paso 3: divide cada término original entre $6x^2y^2$ para hallar el polinomio interno: $\frac{12x^3y^2}{6x^2y^2} = 2x$, $\frac{-18x^2y^3}{6x^2y^2} = -3y$, $\frac{24x^2y^2}{6x^2y^2} = +4$.
Resultado final: $6x^2y^2(2x - 3y + 4)$.',0,2,'Nivel 2: Factorización básica y trinomios','Factor común','G3-N2-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/54b3b47b-628b-4cef-86d6-9765ee0f5ea1.jpeg?v=1797108193677'),
('6c7298d4-2a3b-4c90-84e5-d4c5a57a047e','matematicas',3,'Factorización básica y trinomios','ax + ay + bx + by','Tema: Factorización básica y trinomios (3.er Año · Matemática · Nivel 2).
Regla general: Se agrupan términos con factores comunes parciales, se extrae el factor común de cada grupo y luego se saca el binomio repetido.
Desarrollo paso a paso para $ax + ay + bx + by$: Paso 1: agrupa de dos en dos los términos que compartan letra: $(ax + ay) + (bx + by)$.
Paso 2: extrae el factor común de cada grupo: $a(x + y) + b(x + y)$.
Paso 3: extrae el paréntesis repetido $(x + y)$ como factor común general.
Resultado final: $(x + y)(a + b)$.',0,2,'Nivel 2: Factorización básica y trinomios','Factor común por agrupación','G3-N2-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/6c7298d4-2a3b-4c90-84e5-d4c5a57a047e.jpeg?v=1797110706753'),
('f893b89c-52eb-4a21-b2da-bdb6d2ccab81','matematicas',3,'Factorización básica y trinomios','x^2 + 10x + 25','Tema: Factorización básica y trinomios (3.er Año · Matemática · Nivel 2).
Regla general: Si el doble producto de las raíces cuadradas de los extremos coincide con el término central, se factoriza como el binomio de esas raíces elevado al cuadrado con el signo del término central.
Desarrollo paso a paso para $x^2 + 10x + 25$: Paso 1: extrae raíces de los extremos: $\sqrt{x^2} = x$ y $\sqrt{25} = 5$.
Paso 2: comprueba que el doble producto de las raíces coincida con el término central: $2(x)(5) = 10x$ (cumple).
Paso 3: forma un binomio con las raíces y el signo del término central, elevado al cuadrado.
Resultado final: $(x + 5)^2$.',0,2,'Nivel 2: Factorización básica y trinomios','Trinomio cuadrado perfecto','G3-N2-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/f893b89c-52eb-4a21-b2da-bdb6d2ccab81.jpeg?v=1797110906336'),
('041626ff-799a-4cce-bf70-ba86499e50b3','fisica',3,'Cálculo de tiempo en MRU','¿Cuánto tarda un tren a 80 km/h en recorrer 200 km en MRU?','t = d / v = 200 km / 80 km/h = 2,5 horas.
Resultado final: t = 2,5 horas (2 h 30 min).',2,2,'Nivel 2: Cálculo de tiempo en MRU','3. Conceptos Básicos y MRU','F3-03-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/041626ff-799a-4cce-bf70-ba86499e50b3.jpeg?v=1797328827205'),
('e2a15f88-e844-407c-8b9b-80d120d6f9a2','matematicas',3,'Factorización básica y trinomios','2x^2 + 7x + 3','Tema: Factorización básica y trinomios (3.er Año · Matemática · Nivel 2).
Regla general: Se multiplica y divide por $a$ expresando el primer término como $(ax)^2$, se factoriza con término común $ax$ y se simplifica el denominador.
Desarrollo paso a paso para $2x^2 + 7x + 3$: Paso 1: multiplica y divide todo el trinomio por el coeficiente principal ($a = 2$): $\frac{(2x)^2 + 7(2x) + 6}{2}$.
Paso 2: busca dos números que multiplicados den $+6$ y sumados den $+7$: son $+6$ y $+1$: $\frac{(2x + 6)(2x + 1)}{2}$.
Paso 3: saca factor común $2$ en el primer paréntesis y simplifica con el denominador: $\frac{2(x + 3)(2x + 1)}{2}$.
Resultado final: $(x + 3)(2x + 1)$.',0,2,'Nivel 2: Factorización básica y trinomios','Trinomio de la forma ax^2 + bx + c','G3-N2-06',''),
('211bad23-337e-4263-b09e-2d1465c097f9','matematicas',3,'Factorización combinada y M.C.D. / m.c.m. algebraico','3x^2 - 12','Tema: Factorización combinada y M.C.D. / m.c.m. algebraico (3.er Año · Matemática · Nivel 3).
Regla general: Primero se extrae el factor común y luego se aplica la factorización correspondiente al factor restante.
Desarrollo paso a paso para $3x^2 - 12$: Paso 1: extrae factor común $3$: $3(x^2 - 4)$.
Paso 2: factoriza la diferencia de cuadrados $x^2 - 4 = (x + 2)(x - 2)$.
Resultado final: $3(x + 2)(x - 2)$.',0,3,'Nivel 3: Factorización combinada y M.C.D. / m.c.m. algebraico','Factorización combinada: factor común y diferencia de cuadrados','G3-N3-01',''),
('c7d20aa1-69d0-49f6-a333-e8b2fdafa4bf','matematicas',3,'Factorización combinada y M.C.D. / m.c.m. algebraico','2x^3 - 12x^2 + 18x','Tema: Factorización combinada y M.C.D. / m.c.m. algebraico (3.er Año · Matemática · Nivel 3).
Regla general: Se extrae primero el factor común completo y después se factoriza el polinomio resultante.
Desarrollo paso a paso para $2x^3 - 12x^2 + 18x$: Paso 1: extrae factor común $2x$: $2x(x^2 - 6x + 9)$.
Paso 2: factoriza el trinomio cuadrado perfecto $x^2 - 6x + 9 = (x - 3)^2$.
Resultado final: $2x(x - 3)^2$.',0,3,'Nivel 3: Factorización combinada y M.C.D. / m.c.m. algebraico','Factorización combinada: factor común y trinomio cuadrado perfecto','G3-N3-02',''),
('4117e6f8-352c-47c7-930e-0c5ace412fbe','matematicas',3,'Factorización combinada y M.C.D. / m.c.m. algebraico','x^3 - 27','Tema: Factorización combinada y M.C.D. / m.c.m. algebraico (3.er Año · Matemática · Nivel 3).
Regla general: La diferencia de cubos se factoriza como: $a^3 - b^3 = (a - b)(a^2 + ab + b^2)$.
Desarrollo paso a paso para $x^3 - 27$: Paso 1: extrae raíces cúbicas: $\sqrt[3]{x^3} = x$ y $\sqrt[3]{27} = 3$.
Paso 2: sustituye $a = x$ y $b = 3$: $(x - 3)(x^2 + 3x + 3^2)$.
Resultado final: $(x - 3)(x^2 + 3x + 9)$.',0,3,'Nivel 3: Factorización combinada y M.C.D. / m.c.m. algebraico','Diferencia de cubos','G3-N3-03',''),
('82e1882d-0f56-43a9-aa3c-2b610e1488db','matematicas',3,'Factorización combinada y M.C.D. / m.c.m. algebraico','8a^3 + 1','Tema: Factorización combinada y M.C.D. / m.c.m. algebraico (3.er Año · Matemática · Nivel 3).
Regla general: La suma de cubos se factoriza como: $a^3 + b^3 = (a + b)(a^2 - ab + b^2)$.
Desarrollo paso a paso para $8a^3 + 1$: Paso 1: extrae raíces cúbicas: $\sqrt[3]{8a^3} = 2a$ y $\sqrt[3]{1} = 1$.
Paso 2: sustituye: $(2a + 1)((2a)^2 - (2a)(1) + 1^2)$.
Resultado final: $(2a + 1)(4a^2 - 2a + 1)$.',0,3,'Nivel 3: Factorización combinada y M.C.D. / m.c.m. algebraico','Suma de cubos','G3-N3-04',''),
('88cd3f06-c44f-4e14-a4a0-6ea802ce5809','matematicas',3,'Factorización combinada y M.C.D. / m.c.m. algebraico','Halla el M.C.D. de (x^2 - 9) y (x^2 + 6x + 9)','Tema: Factorización combinada y M.C.D. / m.c.m. algebraico (3.er Año · Matemática · Nivel 3).
Regla general: El M.C.D. algebraico se obtiene factorizando cada expresión y tomando solo los factores comunes con su menor exponente.
Desarrollo paso a paso para el M.C.D. de $(x^2 - 9)$ y $(x^2 + 6x + 9)$: - Paso 1: factoriza cada polinomio: $x^2 - 9 = (x + 3)(x - 3)$
$x^2 + 6x + 9 = (x + 3)^2$
Paso 2: el M.C.D. toma solo los factores comunes con su menor exponente.
Resultado final: $x + 3$.',0,3,'Nivel 3: Factorización combinada y M.C.D. / m.c.m. algebraico','M.C.D. algebraico','G3-N3-05',''),
('d363d5ac-6bb9-4e30-85d7-ef10de8acd19','matematicas',3,'Factorización combinada y M.C.D. / m.c.m. algebraico','Halla el m.c.m. de (x^2 - 4) y (x + 2)^2','Tema: Factorización combinada y M.C.D. / m.c.m. algebraico (3.er Año · Matemática · Nivel 3).
Regla general: El m.c.m. algebraico se obtiene factorizando cada expresión y tomando todos los factores (comunes y no comunes) con su mayor exponente.
Desarrollo paso a paso para el m.c.m. de $(x^2 - 4)$ y $(x + 2)^2$: - Paso 1: factoriza cada polinomio: $x^2 - 4 = (x + 2)(x - 2)$
$(x + 2)^2$ ya está factorizado.
Paso 2: el m.c.m. toma todos los factores comunes y no comunes con su mayor exponente.
Resultado final: $(x + 2)^2(x - 2)$.',0,3,'Nivel 3: Factorización combinada y M.C.D. / m.c.m. algebraico','m.c.m. algebraico','G3-N3-06',''),
('bbf10e25-0068-4773-9d21-5b0cc601fc18','matematicas',3,'Simplificación y operaciones con fracciones algebraicas','Simplifica (x^2 - 16) / (x^2 + 8x + 16)','Tema: Simplificación y operaciones con fracciones algebraicas (3.er Año · Matemática · Nivel 4).
Regla general: Se factorizan numerador y denominador y se cancelan los factores comunes.
Desarrollo paso a paso para $\frac{x^2 - 16}{x^2 + 8x + 16}$: Paso 1: factoriza numerador (diferencia de cuadrados) y denominador (trinomio cuadrado perfecto): $\frac{(x + 4)(x - 4)}{(x + 4)^2}$.
Paso 2: cancela un factor $(x + 4)$ arriba y abajo.
Resultado final: $\frac{x - 4}{x + 4}$.',0,4,'Nivel 4: Simplificación y operaciones con fracciones algebraicas','Simplificación de fracciones algebraicas','G3-N4-01',''),
('41027ebf-ac2b-485c-9309-cab3757ca4f4','matematicas',3,'Simplificación y operaciones con fracciones algebraicas','Simplifica (2x^2 - 2) / (4x - 4)','Tema: Simplificación y operaciones con fracciones algebraicas (3.er Año · Matemática · Nivel 4).
Regla general: Se factorizan numerador y denominador y se simplifican factores numéricos y algebraicos comunes.
Desarrollo paso a paso para $\frac{2x^2 - 2}{4x - 4}$: Paso 1: saca factor común en ambos lados y luego diferencia de cuadrados arriba: $\frac{2(x^2 - 1)}{4(x - 1)} = \frac{2(x + 1)(x - 1)}{4(x - 1)}$.
Paso 2: cancela $(x - 1)$ y simplifica $\frac{2}{4} = \frac{1}{2}$.
Resultado final: $\frac{x + 1}{2}$.',0,4,'Nivel 4: Simplificación y operaciones con fracciones algebraicas','Simplificación de fracciones algebraicas','G3-N4-02',''),
('9ace3dc9-3336-4e0f-9fab-1be74d1809dd','matematicas',3,'Simplificación y operaciones con fracciones algebraicas','Suma 3/(x + 2) + 2/(x - 2)','Tema: Simplificación y operaciones con fracciones algebraicas (3.er Año · Matemática · Nivel 4).
Regla general: Se lleva la operación al denominador común, se opera en el numerador y se reducen términos semejantes.
Desarrollo paso a paso para $\frac{3}{x + 2} + \frac{2}{x - 2}$: Paso 1: el denominador común es $(x + 2)(x - 2)$. Multiplica en cruz los numeradores: $\frac{3(x - 2) + 2(x + 2)}{(x + 2)(x - 2)}$.
Paso 2: desarrolla y reduce el numerador: $\frac{3x - 6 + 2x + 4}{(x + 2)(x - 2)} = \frac{5x - 2}{(x + 2)(x - 2)}$.
Resultado final: $\frac{5x - 2}{(x + 2)(x - 2)}$ (o $\frac{5x - 2}{x^2 - 4}$).',0,4,'Nivel 4: Simplificación y operaciones con fracciones algebraicas','Suma de fracciones algebraicas','G3-N4-03',''),
('2b258a06-64c4-43a9-a5de-eb0e6d28bd32','matematicas',3,'Simplificación y operaciones con fracciones algebraicas','Resta (x + 1)/(x - 3) - 2/(x + 3)','Tema: Simplificación y operaciones con fracciones algebraicas (3.er Año · Matemática · Nivel 4).
Regla general: Se opera sobre el denominador común cuidando los signos de la resta en el numerador y se reducen términos semejantes.
Desarrollo paso a paso para $\frac{x + 1}{x - 3} - \frac{2}{x + 3}$: Paso 1: plantea la resta sobre el denominador común $(x - 3)(x + 3)$: $\frac{(x + 1)(x + 3) - 2(x - 3)}{(x - 3)(x + 3)}$.
Paso 2: expande los productos del numerador (cuidando el signo $-$ del segundo término): $(x^2 + 4x + 3) - (2x - 6) = x^2 + 4x + 3 - 2x + 6 = x^2 + 2x + 9$.
Resultado final: $\frac{x^2 + 2x + 9}{(x - 3)(x + 3)}$ (o $\frac{x^2 + 2x + 9}{x^2 - 9}$).',0,4,'Nivel 4: Simplificación y operaciones con fracciones algebraicas','Resta de fracciones algebraicas','G3-N4-04',''),
('5d0a5700-f94f-41a5-b8cc-da84b5ccdc66','matematicas',3,'Simplificación y operaciones con fracciones algebraicas','Multiplica y simplifica ((x^2 - 9) / (2x)) * ((4x^2) / (x - 3))','Tema: Simplificación y operaciones con fracciones algebraicas (3.er Año · Matemática · Nivel 4).
Regla general: Se factorizan las expresiones, se simplifican factores comunes entre numeradores y denominadores y se multiplican los factores restantes.
Desarrollo paso a paso para $\frac{x^2 - 9}{2x} \cdot \frac{4x^2}{x - 3}$: Paso 1: factoriza $x^2 - 9$ y expresa todo en un solo producto: $\frac{(x + 3)(x - 3) \cdot 4x^2}{2x(x - 3)}$.
Paso 2: cancela $(x - 3)$ y simplifica $\frac{4x^2}{2x} = 2x$.
Paso 3: multiplica lo que queda: $2x(x + 3)$.
Resultado final: $2x(x + 3)$ (o $2x^2 + 6x$).',0,4,'Nivel 4: Simplificación y operaciones con fracciones algebraicas','Multiplicación de fracciones algebraicas','G3-N4-05',''),
('b5784627-28fb-453b-ad6d-c8deb7056ab3','matematicas',3,'Simplificación y operaciones con fracciones algebraicas','Divide y simplifica ((x^2 - 1) / (x + 2)) / ((x - 1) / (x^2 - 4))','Tema: Simplificación y operaciones con fracciones algebraicas (3.er Año · Matemática · Nivel 4).
Regla general: Se multiplica la primera fracción por el inverso de la segunda, se factoriza y se cancelan factores comunes.
Desarrollo paso a paso para $\frac{x^2 - 1}{x + 2} \div \frac{x - 1}{x^2 - 4}$: Paso 1: invierte la segunda fracción para convertir la división en multiplicación: $\frac{x^2 - 1}{x + 2} \cdot \frac{x^2 - 4}{x - 1}$.
Paso 2: factoriza ambas diferencias de cuadrados: $\frac{(x + 1)(x - 1)}{x + 2} \cdot \frac{(x + 2)(x - 2)}{x - 1}$.
Paso 3: cancela $(x - 1)$ y $(x + 2)$. Queda $(x + 1)(x - 2)$.
Resultado final: $(x + 1)(x - 2)$ (o $x^2 - x - 2$).',0,4,'Nivel 4: Simplificación y operaciones con fracciones algebraicas','División de fracciones algebraicas','G3-N4-06',''),
('3d5f8305-ebe3-4014-93c5-209bd96b6fc0','matematicas',3,'Ecuaciones de segundo grado (cuadráticas)','Resuelve por factorización: x^2 - 5x + 6 = 0','Tema: Ecuaciones de segundo grado (3.er Año · Matemática · Nivel 5).
Regla general: Se factoriza la ecuación cuadrática igualada a cero y se iguala cada factor a cero para hallar las raíces.
Desarrollo paso a paso para $x^2 - 5x + 6 = 0$: Paso 1: busca dos números que multiplicados den $+6$ y sumados den $-5$: son $-2$ y $-3$: $(x - 2)(x - 3) = 0$.
- Paso 2: iguala cada factor a cero y despeja: $x - 2 = 0 \Rightarrow x_1 = 2$
$x - 3 = 0 \Rightarrow x_2 = 3$
Resultado final: $x_1 = 2$, $x_2 = 3$.',0,5,'Nivel 5: Ecuaciones de segundo grado (cuadráticas)','Resolución por factorización','G3-N5-01',''),
('44465721-145e-4380-b5f3-326dca202cfa','matematicas',3,'Ecuaciones de segundo grado (cuadráticas)','Resuelve: 4x^2 - 9 = 0','Tema: Ecuaciones de segundo grado (3.er Año · Matemática · Nivel 5).
Regla general: Se aísla $x^2$ y se extrae la raíz cuadrada considerando ambos signos ($\pm$).
Desarrollo paso a paso para $4x^2 - 9 = 0$: Paso 1: despeja $x^2$: $4x^2 = 9 \Rightarrow x^2 = \frac{9}{4}$.
Paso 2: aplica raíz cuadrada considerando ambos signos ($\pm$): $x = \pm\sqrt{\frac{9}{4}} = \pm\frac{3}{2}$.
Resultado final: $x_1 = \frac{3}{2}$, $x_2 = -\frac{3}{2}$.',0,5,'Nivel 5: Ecuaciones de segundo grado (cuadráticas)','Resolución por despeje y raíz cuadrada','G3-N5-02',''),
('945c22b1-bec6-463f-a1dd-e5a5e5257638','matematicas',3,'Ecuaciones de segundo grado (cuadráticas)','Resuelve usando la fórmula cuadrática: 2x^2 + 5x - 3 = 0','Tema: Ecuaciones de segundo grado (3.er Año · Matemática · Nivel 5).
Regla general: Para $ax^2 + bx + c = 0$ ($a \neq 0$), las soluciones son $x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}$.
Desarrollo paso a paso para $2x^2 + 5x - 3 = 0$: Paso 1: identifica $a = 2$, $b = 5$, $c = -3$ y aplica $x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}$: $x = \frac{-5 \pm \sqrt{5^2 - 4(2)(-3)}}{2(2)}$.
Paso 2: resuelve el discriminante dentro de la raíz: $25 - (-24) = 25 + 24 = 49$: $x = \frac{-5 \pm \sqrt{49}}{4} = \frac{-5 \pm 7}{4}$.
- Paso 3: calcula ambas raíces: $x_1 = \frac{-5 + 7}{4} = \frac{2}{4} = \frac{1}{2}$
$x_2 = \frac{-5 - 7}{4} = \frac{-12}{4} = -3$
Resultado final: $x_1 = \frac{1}{2}$, $x_2 = -3$.',0,5,'Nivel 5: Ecuaciones de segundo grado (cuadráticas)','Fórmula cuadrática','G3-N5-03',''),
('31b5220f-3680-4dbc-a605-16a99321e2b5','matematicas',3,'Ecuaciones de segundo grado (cuadráticas)','Resuelve: x^2 + 4x - 5 = 0','Tema: Ecuaciones de segundo grado (3.er Año · Matemática · Nivel 5).
Regla general: Se factoriza la expresión cuadrática igualada a cero y se iguala cada factor a cero para obtener las raíces.
Desarrollo paso a paso para $x^2 + 4x - 5 = 0$: Paso 1: factoriza buscando dos números que multiplicados den $-5$ y restados den $+4$: son $+5$ y $-1$: $(x + 5)(x - 1) = 0$.
- Paso 2: iguala cada factor a cero: $x + 5 = 0 \Rightarrow x_1 = -5$
$x - 1 = 0 \Rightarrow x_2 = 1$
Resultado final: $x_1 = -5$, $x_2 = 1$.',0,5,'Nivel 5: Ecuaciones de segundo grado (cuadráticas)','Resolución por factorización','G3-N5-04',''),
('fd3da5d1-b47c-4070-bbb3-8083fa852c69','fisica',3,'Alcance o persecución en MRU','Un auto a 70 km/h persigue a otro que va delante a 50 km/h, separados 40 km. ¿Cuánto tarda en alcanzarlo?','Velocidad relativa de acercamiento: 70 - 50 = 20 km/h.
t = 40 km / 20 km/h = 2 horas.
Resultado final: Lo alcanza en 2 horas.',2,4,'Nivel 4: Alcance o persecución en MRU','3. Conceptos Básicos y MRU','F3-03-08',''),
('5f930aec-2f74-44d2-99da-ff3bfd28c18b','matematicas',1,'Ecuaciones sencillas en ℕ (suma y resta)','Resuelve en ℕ las ecuaciones x + 145 = 320 y y - 88 = 212.','1. Ecuación x + 145 = 320: - Restamos 145 a ambos miembros para despejar x: x = 320 - 145 = 175
Verificación: 175 + 145 = 320 ∈ ℕ.
2. Ecuación y - 88 = 212: - Sumamos 88 a ambos miembros para despejar y: y = 212 + 88 = 300
Verificación: 300 - 88 = 212 ∈ ℕ.
Resultado final: x = 175 y = 300',1,4,'Nivel 4: Ecuaciones sencillas en ℕ (suma y resta)','1. Conjunto de los Números Naturales (ℕ)','NUM-N-07','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/5f930aec-2f74-44d2-99da-ff3bfd28c18b.jpeg?v=1797201643862'),
('2745b556-0cf5-48b3-b31b-b866588149e2','matematicas',3,'Clasificación de números reales','Clasifica en racional (ℚ) o irracional (𝕀) y real (ℝ): -7, 3/4, 0,25, √2, π y 1,234567...','-7, 3/4 y 0,25 se escriben como cociente de enteros -> pertenecen a ℚ y a ℝ.
√2, π y 1,234567... tienen expansión decimal infinita no periódica -> pertenecen a 𝕀 y a ℝ.
Resultado final: -7, 3/4, 0,25 ∈ ℚ ⊂ ℝ; √2, π, 1,234567... ∈ 𝕀 ⊂ ℝ.',1,1,'Nivel 1: Clasificación de números reales','1. Conjunto de los Números Reales (ℝ)','U3-01-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/2745b556-0cf5-48b3-b31b-b866588149e2.jpeg?v=1797258184001'),
('e1f3319f-f941-4991-8088-6a81582e7bad','quimica',3,'Composición porcentual','Calcular el porcentaje en masa de oxígeno en el óxido de magnesio (MgO), con Mg ≈ 24,3 g/mol y O ≈ 16,0 g/mol.','Datos: MgO; M_Mg ≈ 24,3 g/mol, M_O ≈ 16,0 g/mol.
Fórmulas: M(MgO) = M_Mg + M_O y % O = (M_O / M(MgO)) * 100%.
M(MgO) = 24,3 + 16,0 = 40,3 g/mol.
% O = (16,0 / 40,3) * 100% ≈ 39,70%.
Resultado: ≈ 39,70%.',0,2,'Nivel Intermedio','Composición porcentual','QUI3-N2-13','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/e1f3319f-f941-4991-8088-6a81582e7bad.jpeg?v=1797279803581'),
('28ee9001-373d-40a4-914c-265f636e535b','matematicas',6,'Límites avanzados y continuidad','Calcula el límite al infinito: lim_{x->inf} (4x^3 - 2x + 1) / (2x^3 + 5x^2 - 7)','Tema: Límites avanzados y continuidad (6.to Año · Matemática · Nivel 2).
Regla general: Para calcular el límite cuando $x \to \infty$ de una función racional, se dividen todos los términos entre la mayor potencia de $x$ del denominador y se usa $\lim_{x \to \infty} \frac{c}{x^n} = 0$ para $n > 0$.
Desarrollo paso a paso para $\lim_{x \to \infty} \frac{4x^3 - 2x + 1}{2x^3 + 5x^2 - 7}$: Paso 1: divide cada término del numerador y del denominador entre la mayor potencia de $x$ presente ($x^3$): $\lim_{x \to \infty} \frac{4 - \frac{2}{x^2} + \frac{1}{x^3}}{2 + \frac{5}{x} - \frac{7}{x^3}}$.
Paso 2: como $\lim_{x \to \infty} \frac{c}{x^n} = 0$, todos los términos fraccionarios tienden a cero: $\frac{4 - 0 + 0}{2 + 0 - 0} = \frac{4}{2}$.
Resultado final: $2$.',0,2,'Nivel 2: Límites avanzados y continuidad','Límites al infinito de funciones racionales','G6-N2-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/6/28ee9001-373d-40a4-914c-265f636e535b.jpeg?v=1797063662661'),
('021f460c-cdbf-43b0-9a78-5d144febd27d','matematicas',6,'Límites avanzados y continuidad','Calcula el límite exponencial: lim_{x->inf} (1 + 3/x)^x','Tema: Límites avanzados y continuidad (6.to Año · Matemática · Nivel 2).
Regla general: El límite notable $\lim_{x \to \infty} \left(1 + \frac{k}{x}\right)^x$ es igual a $e^k$.
Desarrollo paso a paso para $\lim_{x \to \infty} \left(1 + \frac{3}{x}\right)^x$: Paso 1: aplica la forma general del límite de Euler: $\lim_{x \to \infty} \left(1 + \frac{k}{x}\right)^x = e^k$.
Paso 2: identifica $k = 3$.
Resultado final: $e^3$.',0,2,'Nivel 2: Límites avanzados y continuidad','Límite exponencial de tipo Euler','G6-N2-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/6/021f460c-cdbf-43b0-9a78-5d144febd27d.jpeg?v=1797064021982'),
('83426310-c666-4eea-9542-83565553f460','quimica',3,'Flotabilidad cualitativa por densidad','Un trozo de madera tiene densidad 0,6 g/cm3 en agua (ρ ≈ 1,0 g/cm3). ¿Flota o se hunde?','Su densidad (0,6 g/cm3) es menor que la del agua (1,0 g/cm3), por lo que flota.
Resultado final: Flota en el agua.',1,3,'Nivel 3: Flotabilidad cualitativa por densidad','1. — Naturaleza de la Materia y Medición','Q3-01-09','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/83426310-c666-4eea-9542-83565553f460.jpeg?v=1797292251211'),
('3ccb2b4d-6566-48cb-9398-40b195f8f474','fisica',3,'Movimiento Rectilíneo Uniforme (MRU)','Calcular la distancia recorrida en MRU con rapidez constante de 18 m/s durante 25 s.','Datos: v = 18 m/s, t = 25 s.
Fórmula: x = v * t.
Sustitución y cálculo: x = 18 m/s * 25 s = 450 m (los segundos se cancelan).
Resultado: 450 m.',0,1,'Nivel Básico','Movimiento Rectilíneo Uniforme (MRU)','FIS3-N1-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/3ccb2b4d-6566-48cb-9398-40b195f8f474.jpeg?v=1797069942239'),
('c4cbd11a-1a98-4c7e-9051-26319fd1c6cb','fisica',3,'Sistema de referencia','Si cambiamos el origen del sistema de referencia de 0 m a -10 m, ¿cambia el desplazamiento de un móvil que va de x = 5 m a x = 15 m?','El desplazamiento Δx = x_f - x_i es independiente del origen elegido.
Resultado final: No cambia (sigue siendo 10 m).',2,6,'Nivel 6: Sistema de referencia','3. Conceptos Básicos y MRU','F3-03-10',''),
('cd1e127e-f723-4aae-a5fd-0e0fef14f47e','fisica',4,'Energía mecánica con fricción','Un cuerpo de masa m = 4 kg parte del reposo desde h = 3 m y llega a la base con vf = 6 m/s. Hallar la energía disipada por fricción (g = 9,8 m/s^2).','Datos: m = 4 kg, h = 3 m (v0 = 0), vf = 6 m/s, g = 9,8 m/s^2.
Fórmulas: Einicial = m * g * h, Efinal = 0,5 * m * vf^2 y Edisipada = Einicial - Efinal.
Einicial = 4 * 9,8 * 3 = 117,6 J.
Efinal = 0,5 * 4 * 6^2 = 72 J.
Edisipada = 117,6 - 72 = 45,6 J.
Resultado: 45,6 J.',0,2,'Nivel Intermedio','Energía mecánica con fricción','FIS4-N2-14',''),
('efaa1a61-6c9c-412e-88a7-ccf15384cea9','fisica',4,'Equilibrio estático de una partícula','Un peso de 196 N es sostenido por dos cables simétricos a 37° sobre la horizontal. Hallar la tensión T (sin 37° ≈ 0,60).','Datos: P = 196 N, θ = 37° simétricos, sin(37°) ≈ 0,60.
Condición de equilibrio: 2 * T * sin(37°) = 196 N.
2 * T * (0,60) = 196 -> 1,2 * T = 196.
T = 196 / 1,2 ≈ 163,33 N.
Resultado: ≈ 163,33 N.',0,3,'Nivel Avanzado','Equilibrio estático de una partícula','FIS4-N3-15',''),
('bb2f90f5-7b74-40dc-8bec-df6cc5911e8a','fisica',4,'Tiro parabólico: alcance y tiempo de vuelo','Un proyectil se lanza con v0 = 50 m/s a 53°. Hallar el tiempo de vuelo y el alcance horizontal (g = 9,8 m/s^2, sin 53° ≈ 0,80, cos 53° ≈ 0,60).','Datos: v0 = 50 m/s, θ = 53°, g = 9,8 m/s^2, sin(53°) ≈ 0,80, cos(53°) ≈ 0,60.
Fórmulas: v0x = v0 * cos(θ), v0y = v0 * sin(θ), tvuelo = 2 * v0y / g y R = v0x * tvuelo.
v0x = 50 * 0,60 = 30 m/s y v0y = 50 * 0,80 = 40 m/s.
tvuelo = 2 * 40 / 9,8 = 80 / 9,8 ≈ 8,16 s.
R = 30 * 8,16 ≈ 244,9 m.
Resultado: tvuelo ≈ 8,16 s; R ≈ 244,9 m.',0,3,'Nivel Avanzado','Tiro parabólico: alcance y tiempo de vuelo','FIS4-N3-16',''),
('9ee94c22-33f8-4a0e-8d45-315cbcddc3e2','fisica',4,'Sistema de dos masas con polea ideal (Atwood)','Hallar la aceleración y la tensión en un sistema de polea ideal con masas m1 = 6 kg y m2 = 4 kg (g = 9,8 m/s^2).','Datos: m1 = 6 kg, m2 = 4 kg, g = 9,8 m/s^2.
Fórmulas: a = (m1 - m2) * g / (m1 + m2) y T = m2 * (g + a).
a = (6 - 4) * 9,8 / (6 + 4) = 19,6 / 10 = 1,96 m/s^2.
T = 4 * (9,8 + 1,96) = 4 * 11,76 = 47,04 N.
Resultado: a = 1,96 m/s^2; T = 47,04 N.',0,3,'Nivel Avanzado','Sistema de dos masas con polea ideal (Atwood)','FIS4-N3-17',''),
('d3338005-6939-4e62-b4dc-affa1db54125','fisica',4,'Plano inclinado con rozamiento','Un bloque de 10 kg sube por un plano inclinado de 30° con rapidez inicial v0 = 12 m/s y μc = 0,2. Hallar la aceleración de frenado y la distancia recorrida hasta detenerse (g = 9,8 m/s^2).','Datos: m = 10 kg, θ = 30°, v0 = 12 m/s, μc = 0,2, vf = 0, g = 9,8 m/s^2.
Fórmulas: a = -g * (sin 30° + μc * cos 30°) y d = (vf^2 - v0^2) / (2 * a).
a = -9,8 * (0,5 + 0,2 * 0,866) ≈ -9,8 * 0,6732 ≈ -6,60 m/s^2.
d = (0 - 12^2) / (2 * (-6,60)) = -144 / (-13,20) ≈ 10,91 m.
Resultado: a ≈ -6,60 m/s^2; d ≈ 10,91 m.',0,3,'Nivel Avanzado','Plano inclinado con rozamiento','FIS4-N3-18',''),
('cff67b72-1213-4361-8bf5-20c853c3e38d','fisica',4,'Choque inelástico en 1D','Un vagón de 1500 kg a 8 m/s choca y queda acoplado a otro de 2500 kg en reposo. Hallar la velocidad común final.','Datos: m1 = 1500 kg, v1 = 8 m/s; m2 = 2500 kg, v2 = 0 m/s.
Fórmula: m1 * v1 + m2 * v2 = (m1 + m2) * vf.
1500 * 8 + 2500 * 0 = (1500 + 2500) * vf -> 12 000 = 4000 * vf.
vf = 12 000 / 4000 = 3 m/s.
Resultado: 3 m/s.',0,3,'Nivel Avanzado','Choque inelástico en 1D','FIS4-N3-19',''),
('2230ca39-377c-4b28-829b-1bb3f6470a1a','fisica',4,'Gravitación universal','Calcular la fuerza gravitatoria entre la Tierra (MT ≈ 5,97 * 10^24 kg) y la Luna (mL ≈ 7,35 * 10^22 kg) a distancia r ≈ 3,84 * 10^8 m (G = 6,67 * 10^-11 N*m^2/kg^2).','Datos: MT ≈ 5,97 * 10^24 kg, mL ≈ 7,35 * 10^22 kg, r ≈ 3,84 * 10^8 m, G = 6,67 * 10^-11 N*m^2/kg^2.
Fórmula: F = G * MT * mL / r^2.
Numerador: 6,67 * 10^-11 * 5,97 * 10^24 * 7,35 * 10^22 ≈ 2,926 * 10^37.
Denominador: (3,84 * 10^8)^2 ≈ 1,475 * 10^17.
F ≈ (2,926 * 10^37) / (1,475 * 10^17) ≈ 1,98 * 10^20 N.
Resultado: ≈ 1,98 * 10^20 N.',0,3,'Nivel Avanzado','Gravitación universal','FIS4-N3-20',''),
('b71903b9-5b16-4e54-8552-b8555f8145d6','fisica',5,'Carga eléctrica cuantizada','Calcular el número de electrones en exceso para una carga neta q = -3,2 * 10^-6 C (e = 1,6 * 10^-19 C).','Datos: q = -3,2 * 10^-6 C, e = 1,6 * 10^-19 C.
Fórmula: n = |q| / e.
|q| = 3,2 * 10^-6 C.
n = (3,2 * 10^-6) / (1,6 * 10^-19) = 2 * 10^13 electrones en exceso.
Resultado: 2 * 10^13 electrones.',0,1,'Nivel Básico','Carga eléctrica cuantizada','FIS5-N1-01',''),
('b45007a9-c817-4a0e-98c5-0b2610ae11a8','fisica',5,'Ley de Ohm','Calcular el voltaje en una resistencia de R = 24 Ω por la que circula una corriente de I = 0,5 A.','Datos: R = 24 Ω, I = 0,5 A.
Fórmula: V = I * R.
Sustitución y cálculo: V = 0,5 A * 24 Ω = 12 V.
Resultado: 12 V.',0,1,'Nivel Básico','Ley de Ohm','FIS5-N1-02',''),
('71a115e1-1bd8-432d-b7ee-47ce2815c965','fisica',5,'Potencia eléctrica','Calcular la potencia eléctrica para un voltaje de V = 120 V y una corriente de I = 0,75 A.','Datos: V = 120 V, I = 0,75 A.
Fórmula: P = V * I.
Sustitución y cálculo: P = 120 V * 0,75 A (0,75 = 3/4) = 90 W.
Resultado: 90 W.',0,1,'Nivel Básico','Potencia eléctrica','FIS5-N1-03',''),
('df5e9b20-f6dc-4690-9788-b1821b6de5b6','fisica',5,'Resistencias en serie','Calcular la resistencia equivalente de tres resistores en serie: R1 = 4 Ω, R2 = 6 Ω y R3 = 10 Ω.','Datos: R1 = 4 Ω, R2 = 6 Ω, R3 = 10 Ω (en serie).
Fórmula: Req = R1 + R2 + R3.
Sustitución y cálculo: Req = 4 + 6 + 10 = 20 Ω.
Resultado: 20 Ω.',0,1,'Nivel Básico','Resistencias en serie','FIS5-N1-04',''),
('aaced07f-fbd7-49f7-bb69-5bada75a11da','fisica',5,'Velocidad de propagación de una onda','Calcular la velocidad de propagación de una onda con frecuencia f = 50 Hz y longitud de onda λ = 0,8 m.','Datos: f = 50 Hz, λ = 0,8 m.
Fórmula: v = λ * f.
Sustitución y cálculo: v = 0,8 m * 50 Hz = 40 m/s.
Resultado: 40 m/s.',0,1,'Nivel Básico','Velocidad de propagación de una onda','FIS5-N1-05',''),
('e57a0de9-ef58-48af-8a4c-35f4cb53bd1f','fisica',5,'Energía de un fotón','Calcular la energía de un fotón de frecuencia f = 6 * 10^14 Hz (h ≈ 6,63 * 10^-34 J*s).','Datos: f = 6 * 10^14 Hz, h ≈ 6,63 * 10^-34 J*s.
Fórmula: E = h * f.
6,63 * 6 = 39,78.
Exponentes: -34 + 14 = -20 -> 39,78 * 10^-20 = 3,978 * 10^-19 J.
Resultado: 3,978 * 10^-19 J.',0,1,'Nivel Básico','Energía de un fotón','FIS5-N1-06',''),
('addc1be8-b27c-494d-9e7f-2a54c35404b0','fisica',5,'Fuerza magnética sobre carga móvil','Calcular la fuerza magnética sobre una carga q = 2 μC que se mueve con rapidez v = 5 * 10^4 m/s perpendicular (90°) a un campo B = 0,4 T.','Datos: q = 2 μC = 2 * 10^-6 C, v = 5 * 10^4 m/s, B = 0,4 T, θ = 90°.
Fórmula: F = q * v * B * sin(90°).
sin(90°) = 1.
(2 * 10^-6) * (5 * 10^4) * 0,4 * 1 = 10 * 10^-2 * 0,4 = 0,04 N.
Resultado: 0,04 N.',0,1,'Nivel Básico','Fuerza magnética sobre carga móvil','FIS5-N1-07',''),
('c65b9dbe-0e2d-4b11-ab84-2fa69dad99f5','fisica',5,'Ley de Coulomb','Calcular la magnitud y naturaleza de la fuerza eléctrica entre q1 = +4 μC y q2 = -3 μC separadas r = 0,2 m (k ≈ 9 * 10^9 N*m^2/C^2).','Datos: q1 = +4 μC = 4 * 10^-6 C, q2 = -3 μC = -3 * 10^-6 C, r = 0,2 m, k ≈ 9 * 10^9 N*m^2/C^2.
Fórmula: F = k * |q1 * q2| / r^2.
|q1 * q2| = (4 * 10^-6) * (3 * 10^-6) = 1,2 * 10^-11 C^2.
Numerador: 9 * 10^9 * 1,2 * 10^-11 = 0,108 N*m^2; denominador: (0,2)^2 = 0,04 m^2.
F = 0,108 / 0,04 = 2,7 N (atractiva por tener signos opuestos).
Resultado: 2,7 N (atractiva).',0,2,'Nivel Intermedio','Ley de Coulomb','FIS5-N2-08','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('0d4dba78-19ec-4f1c-b8f0-ad67b6889d3b','fisica',5,'Potencial eléctrico','Calcular el potencial eléctrico a r = 0,5 m de una carga q = -5 μC (k ≈ 9 * 10^9 N*m^2/C^2).','Datos: q = -5 μC = -5 * 10^-6 C, r = 0,5 m, k ≈ 9 * 10^9 N*m^2/C^2.
Fórmula: V = k * q / r.
Numerador: 9 * 10^9 * (-5 * 10^-6) = -45 000.
V = -45 000 / 0,5 = -9 * 10^4 V (o -90 kV).
Resultado: -9 * 10^4 V (-90 kV).',0,2,'Nivel Intermedio','Potencial eléctrico','FIS5-N2-10',''),
('53e390ae-f10e-4bc9-b035-1c2c0c5f3ba1','fisica',5,'Resistencias en paralelo','Calcular la resistencia equivalente de dos resistores en paralelo con R1 = 12 Ω y R2 = 6 Ω.','Datos: R1 = 12 Ω, R2 = 6 Ω (en paralelo).
Fórmula: Req = (R1 * R2) / (R1 + R2).
Producto sobre suma: (12 * 6) / (12 + 6) = 72 / 18.
Req = 4 Ω.
Resultado: 4 Ω.',0,2,'Nivel Intermedio','Resistencias en paralelo','FIS5-N2-11',''),
('df078e67-3532-46de-ba4d-9181313b0fde','fisica',5,'Energía disipada (efecto Joule)','Calcular la energía disipada por efecto Joule en una resistencia R = 15 Ω con corriente I = 4 A durante t = 10 min.','Datos: R = 15 Ω, t = 10 min = 600 s, I = 4 A.
Fórmula: Q = I^2 * R * t.
I^2 = 4^2 = 16 A^2.
Q = 16 * 15 * 600 = 144 000 J (o 144 kJ).
Resultado: 144 000 J (144 kJ).',0,2,'Nivel Intermedio','Energía disipada (efecto Joule)','FIS5-N2-12',''),
('bf0a2581-1fcd-452f-9bbc-c3cccbb32193','fisica',5,'Fuerza sobre conductor rectilíneo','Calcular la fuerza magnética sobre un conductor rectilíneo de longitud L = 1,5 m con corriente I = 8 A perpendicular (90°) a un campo B = 0,25 T.','Datos: L = 1,5 m, I = 8 A, B = 0,25 T, θ = 90°.
Fórmula: F = I * L * B * sin(90°).
sin(90°) = 1; 8 * 1,5 = 12.
F = 12 * 0,25 = 3 N.
Resultado: 3 N.',0,2,'Nivel Intermedio','Fuerza sobre conductor rectilíneo','FIS5-N2-13',''),
('06a8e592-7e5a-497a-b632-83efa9c8790f','fisica',5,'Ley de Snell (refracción de la luz)','Un rayo de luz pasa del aire (n1 ≈ 1,00) a vidrio (n2 = 1,50) con ángulo de incidencia θ1 = 30°. Hallar el ángulo de refracción θ2.','Datos: n1 ≈ 1,00, n2 = 1,50, θ1 = 30°.
Fórmula: n1 * sin(θ1) = n2 * sin(θ2).
1,00 * sin(30°) = 1,50 * sin(θ2) -> 0,5 = 1,50 * sin(θ2) -> sin(θ2) = 0,5 / 1,50 ≈ 0,3333.
θ2 = arcsin(0,3333) ≈ 19,47°.
Resultado: ≈ 19,47°.',0,2,'Nivel Intermedio','Ley de Snell (refracción de la luz)','FIS5-N2-14',''),
('b6026b5d-24ad-43b1-a82c-2e42a052a9e1','fisica',5,'Equilibrio de carga en campo eléctrico','Hallar el campo eléctrico (magnitud y sentido) necesario para mantener en equilibrio vertical una partícula de masa m = 2 g y carga q = +4 μC (g = 9,8 m/s^2).','Datos: m = 2 g = 2 * 10^-3 kg, q = +4 μC = 4 * 10^-6 C, g = 9,8 m/s^2.
Fórmula: q * E = m * g -> E = m * g / q.
Peso: m * g = (2 * 10^-3) * 9,8 = 0,0196 N.
E = 0,0196 / (4 * 10^-6) = 4900 N/C.
Por ser carga positiva y el peso ir hacia abajo, el campo apunta hacia arriba.
Resultado: 4900 N/C hacia arriba.',0,3,'Nivel Avanzado','Equilibrio de carga en campo eléctrico','FIS5-N3-15',''),
('fd283c9d-c42d-4782-a03a-241afd202693','fisica',5,'Campo eléctrico nulo entre dos cargas','Dos cargas positivas q1 = +4 μC y q2 = +1 μC están separadas 0,6 m. Hallar el punto entre ellas donde el campo eléctrico es nulo.','Datos: q1 = +4 μC, q2 = +1 μC, distancia total = 0,6 m.
Condición: k * q1 / x^2 = k * q2 / (0,6 - x)^2 (con x desde q1).
Simplificamos k y 10^-6 y extraemos raíz: 2 / x = 1 / (0,6 - x).
2 * (0,6 - x) = x -> 1,2 - 2x = x -> 3x = 1,2.
x = 0,4 m desde q1 (0,2 m desde q2).
Resultado: a 0,4 m de q1 (0,2 m de q2).',0,3,'Nivel Avanzado','Campo eléctrico nulo entre dos cargas','FIS5-N3-16',''),
('468b5ccd-348c-4fde-9bcf-f08cf46a50c2','fisica',5,'Circuito mixto con fuente y resistencia interna','Una fuente tiene fem ε = 24 V y resistencia interna r = 2 Ω conectada a R = 10 Ω. Hallar la corriente y el voltaje en bornes.','Datos: ε = 24 V, r = 2 Ω, R = 10 Ω.
Fórmulas: I = ε / (R + r) y Vbornes = ε - I * r.
I = 24 / (10 + 2) = 24 / 12 = 2 A.
Vbornes = 24 - 2 * 2 = 20 V (coincide con I * R = 2 * 10 = 20 V).
Resultado: I = 2 A; Vbornes = 20 V.',0,3,'Nivel Avanzado','Circuito mixto con fuente y resistencia interna','FIS5-N3-17',''),
('5be99ea6-c490-42e8-948f-9f0afec0cac2','fisica',5,'Radio de órbita en campo magnético','Un protón (mp ≈ 1,67 * 10^-27 kg, q = 1,6 * 10^-19 C) entra perpendicularmente a B = 0,5 T con v = 3 * 10^6 m/s. Hallar el radio de su órbita.','Datos: mp ≈ 1,67 * 10^-27 kg, q = 1,6 * 10^-19 C, B = 0,5 T, v = 3 * 10^6 m/s.
Fórmula: r = m * v / (q * B).
Numerador: 1,67 * 10^-27 * 3 * 10^6 = 5,01 * 10^-21; denominador: 1,6 * 10^-19 * 0,5 = 8 * 10^-20.
r = (5,01 * 10^-21) / (8 * 10^-20) ≈ 0,0626 m (o 6,26 cm).
Resultado: ≈ 0,0626 m (6,26 cm).',0,3,'Nivel Avanzado','Radio de órbita en campo magnético','FIS5-N3-18',''),
('92687bef-ceef-4028-b4a5-633983d5d20b','fisica',5,'Ley de Faraday (fem inducida)','El flujo magnético varía de Φi = 0,8 Wb a Φf = 0,2 Wb en Δt = 0,15 s. Calcular la magnitud de la fem inducida.','Datos: Φi = 0,8 Wb, Φf = 0,2 Wb, Δt = 0,15 s.
Fórmula: |ε| = |ΔΦ / Δt| = |Φf - Φi| / Δt.
|0,2 - 0,8| = 0,6 Wb.
|ε| = 0,6 / 0,15 = 4 V.
Resultado: 4 V.',0,3,'Nivel Avanzado','Ley de Faraday (fem inducida)','FIS5-N3-19',''),
('e59202cc-6573-4f53-aafc-7087a49ad306','fisica',5,'Efecto fotoeléctrico','Con función trabajo φ = 2,0 eV y energía de fotón E_fotón = 3,2 eV, hallar la energía cinética máxima en eV y en julios (1 eV ≈ 1,6 * 10^-19 J).','Datos: φ = 2,0 eV, E_fotón = 3,2 eV, 1 eV ≈ 1,6 * 10^-19 J.
Fórmula: Kmax = E_fotón - φ.
Kmax = 3,2 eV - 2,0 eV = 1,2 eV.
En julios: Kmax = 1,2 * 1,6 * 10^-19 J = 1,92 * 10^-19 J.
Resultado: 1,2 eV (1,92 * 10^-19 J).',0,3,'Nivel Avanzado','Efecto fotoeléctrico','FIS5-N3-20',''),
('5375efa3-c0a2-4b0a-8f25-5062c3f62071','fisica',6,'Capacitancia de un capacitor plano','Calcular la capacitancia de un capacitor plano con área A = 0,02 m^2 y separación d = 1 mm (ε0 ≈ 8,85 * 10^-12 C^2/(N*m^2)).','Datos: A = 0,02 m^2, d = 1 mm = 1 * 10^-3 m, ε0 ≈ 8,85 * 10^-12 C^2/(N*m^2).
Fórmula: C = ε0 * (A / d).
Relación geométrica: 0,02 / (1 * 10^-3) = 20 m.
C = 8,85 * 10^-12 * 20 = 1,77 * 10^-10 F (o 177 pF).
Resultado: 1,77 * 10^-10 F (177 pF).',0,1,'Nivel Básico','Capacitancia de un capacitor plano','FIS6-N1-01',''),
('d4dc436e-2aa0-47cd-9b8e-41416bb9606f','fisica',6,'Carga almacenada en un capacitor','Calcular la carga almacenada en un capacitor de C = 50 μF conectado a una diferencia de potencial de V = 12 V.','Datos: C = 50 μF = 50 * 10^-6 F, V = 12 V.
Fórmula: Q = C * V.
Sustitución y cálculo: Q = (50 * 10^-6 F) * 12 V = 600 * 10^-6 C = 6 * 10^-4 C (o 0,6 mC).
Resultado: 6 * 10^-4 C (0,6 mC).',0,1,'Nivel Básico','Carga almacenada en un capacitor','FIS6-N1-02',''),
('09777cad-86ff-4b7a-9b24-d232a906c5ce','fisica',6,'Flujo magnético uniforme','Calcular el flujo magnético uniforme a través de un área A = 0,05 m^2 en un campo B = 0,3 T con ángulo de 0° respecto a la normal.','Datos: B = 0,3 T, A = 0,05 m^2, θ = 0° respecto a la normal.
Fórmula: ΦB = B * A * cos(0°).
cos(0°) = 1.
ΦB = 0,3 * 0,05 * 1 = 0,015 Wb.
Resultado: 0,015 Wb.',0,1,'Nivel Básico','Flujo magnético uniforme','FIS6-N1-03',''),
('a4befd15-c38f-4d97-9512-0106a68d02e2','fisica',6,'Frecuencia angular en CA','Calcular la frecuencia angular en corriente alterna para una frecuencia f = 60 Hz.','Datos: f = 60 Hz.
Fórmula: ω = 2 * π * f.
ω = 2 * π * 60 = 120π rad/s.
Aproximando con π ≈ 3,14159: ω ≈ 376,99 rad/s.
Resultado: 120π rad/s (≈ 376,99 rad/s).',0,1,'Nivel Básico','Frecuencia angular en CA','FIS6-N1-04',''),
('6b18aae2-591e-4200-bb21-e9906e42a68d','fisica',6,'Longitud de onda de Broglie','Calcular la longitud de onda de De Broglie de un electrón (me ≈ 9,11 * 10^-31 kg) que se mueve con rapidez v = 2 * 10^6 m/s (h ≈ 6,63 * 10^-34 J*s).','Datos: me ≈ 9,11 * 10^-31 kg, v = 2 * 10^6 m/s, h ≈ 6,63 * 10^-34 J*s.
Fórmula: λ = h / (m * v).
Momento lineal: 9,11 * 10^-31 * 2 * 10^6 = 1,822 * 10^-24 kg*m/s.
λ = (6,63 * 10^-34) / (1,822 * 10^-24) ≈ 3,64 * 10^-10 m (o 0,364 nm).
Resultado: ≈ 3,64 * 10^-10 m (0,364 nm).',0,1,'Nivel Básico','Longitud de onda de Broglie','FIS6-N1-05',''),
('6b369c9e-62e2-4dbc-be1f-51caa4384ace','fisica',6,'Equivalencia masa-energía','Calcular la energía en reposo equivalente a una masa m = 1 g (c ≈ 3 * 10^8 m/s).','Datos: m = 1 g = 1 * 10^-3 kg, c ≈ 3 * 10^8 m/s.
Fórmula: E0 = m * c^2.
c^2 = (3 * 10^8)^2 = 9 * 10^16 m^2/s^2.
E0 = (1 * 10^-3) * (9 * 10^16) = 9 * 10^13 J.
Resultado: 9 * 10^13 J.',0,1,'Nivel Básico','Equivalencia masa-energía','FIS6-N1-06',''),
('40428fb0-984d-48c9-81e6-cac69680e377','fisica',6,'Período de semidesintegración','Una muestra radiactiva tiene semiperíodo T1/2 = 4 días. Hallar cuántos períodos transcurren en 12 días y qué fracción resta.','Datos: T1/2 = 4 días, t = 12 días.
Fórmulas: n = t / T1/2 y fracción restante = (1/2)^n.
n = 12 / 4 = 3 períodos.
Fracción restante: (1/2)^3 = 1/8 (12,5%).
Resultado: 3 períodos; resta 1/8 (12,5%).',0,1,'Nivel Básico','Período de semidesintegración','FIS6-N1-07',''),
('9596d3d2-ca6a-48d2-b1f3-aca7b5a14ba5','fisica',6,'Energía almacenada en un capacitor','Calcular la energía electrostática almacenada en un capacitor de C = 20 μF cargado a V = 100 V.','Datos: C = 20 μF = 20 * 10^-6 F, V = 100 V.
Fórmula: UE = (1/2) * C * V^2.
V^2 = 100^2 = 10 000 V^2.
UE = 0,5 * (20 * 10^-6) * 10 000 = 0,1 J.
Resultado: 0,1 J.',0,2,'Nivel Intermedio','Energía almacenada en un capacitor','FIS6-N2-08',''),
('00a77aa3-e7cc-45be-8d4f-b074cbf74aaa','fisica',6,'Capacitores en serie','Calcular la capacitancia equivalente de dos capacitores en serie con C1 = 6 μF y C2 = 3 μF.','Datos: C1 = 6 μF, C2 = 3 μF (en serie).
Fórmula: Ceq = (C1 * C2) / (C1 + C2).
Producto sobre suma: (6 * 3) / (6 + 3) = 18 / 9.
Ceq = 2 μF.
Resultado: 2 μF.',0,2,'Nivel Intermedio','Capacitores en serie','FIS6-N2-09',''),
('e1b3a70b-d486-4834-b45c-449e91625ef0','fisica',6,'Reactancia capacitiva en CA','Calcular la reactancia capacitiva en corriente alterna para C = 10 μF y frecuencia f = 60 Hz.','Datos: C = 10 μF = 10 * 10^-6 F, f = 60 Hz.
Fórmula: XC = 1 / (2 * π * f * C).
Denominador: 2 * π * 60 * (10 * 10^-6) = 120π * 10^-5 ≈ 3,7699 * 10^-3.
XC ≈ 1 / (3,7699 * 10^-3) ≈ 265,26 Ω.
Resultado: ≈ 265,26 Ω.',0,2,'Nivel Intermedio','Reactancia capacitiva en CA','FIS6-N2-10',''),
('205d737b-7275-40ab-baab-86536c19032f','fisica',6,'Reactancia inductiva en CA','Calcular la reactancia inductiva en corriente alterna para una inductancia L = 0,2 H y frecuencia f = 60 Hz.','Datos: L = 0,2 H, f = 60 Hz.
Fórmula: XL = 2 * π * f * L.
XL = 2 * π * 60 * 0,2 = 24π Ω.
XL ≈ 75,40 Ω.
Resultado: 24π Ω (≈ 75,40 Ω).',0,2,'Nivel Intermedio','Reactancia inductiva en CA','FIS6-N2-11',''),
('acef6c45-5de7-433e-85fd-bfcc1036aff9','fisica',6,'Transformador ideal','Un transformador ideal tiene Np = 100 espiras en el primario y Ns = 400 espiras en el secundario. Si Vp = 120 V, hallar Vs.','Datos: Np = 100, Ns = 400, Vp = 120 V.
Fórmula: Vs / Vp = Ns / Np -> Vs = Vp * (Ns / Np).
Relación de espiras: 400 / 100 = 4.
Vs = 120 * 4 = 480 V.
Resultado: 480 V.',0,2,'Nivel Intermedio','Transformador ideal','FIS6-N2-12',''),
('03e7c539-4b00-4ce1-98b3-2b85f3e25a59','fisica',6,'Interferencia constructiva (doble rendija de Young)','En un experimento de doble rendija con d = 0,5 mm y pantalla a L = 2,0 m, el máximo de orden m = 2 aparece en y2 = 2,4 mm. Hallar la longitud de onda λ.','Datos: d = 0,5 mm = 5 * 10^-4 m, L = 2,0 m, m = 2, y2 = 2,4 mm = 2,4 * 10^-3 m.
Fórmula: ym = m * λ * L / d -> λ = (y2 * d) / (m * L).
Numerador: (2,4 * 10^-3) * (5 * 10^-4) = 1,2 * 10^-6; denominador: 2 * 2,0 = 4.
λ = (1,2 * 10^-6) / 4 = 3 * 10^-7 m (o 300 nm, ultravioleta cercano).
Resultado: 3 * 10^-7 m (300 nm).',0,2,'Nivel Intermedio','Interferencia constructiva (doble rendija de Young)','FIS6-N2-13',''),
('3cc72511-3798-4aad-bbe1-546344c94014','fisica',6,'Dilatación temporal relativista','Una nave viaja a rapidez v = 0,8c. Si en la Tierra transcurren Δt = 10 años, hallar el factor de Lorentz γ y el tiempo propio Δt0.','Datos: v = 0,8c, Δt = 10 años.
Fórmulas: γ = 1 / sqrt(1 - v^2 / c^2) y Δt0 = Δt / γ.
γ = 1 / sqrt(1 - 0,8^2) = 1 / sqrt(0,36) = 1 / 0,6 = 5/3.
Δt0 = 10 / (5/3) = 30 / 5 = 6 años.
Resultado: γ = 5/3; Δt0 = 6 años.',0,2,'Nivel Intermedio','Dilatación temporal relativista','FIS6-N2-14',''),
('c6bc2035-c894-4dd5-bbd6-2b50e1c12c94','fisica',6,'Circuito RLC serie (impedancia y corriente)','En un circuito RLC serie con R = 30 Ω, XL = 50 Ω, XC = 10 Ω y Vrms = 100 V, hallar la impedancia Z y la corriente eficaz Irms.','Datos: R = 30 Ω, XL = 50 Ω, XC = 10 Ω, Vrms = 100 V.
Fórmulas: Z = sqrt(R^2 + (XL - XC)^2) y Irms = Vrms / Z.
Z = sqrt(30^2 + (50 - 10)^2) = sqrt(900 + 1600) = sqrt(2500) = 50 Ω.
Irms = 100 / 50 = 2 A.
Resultado: Z = 50 Ω; Irms = 2 A.',0,3,'Nivel Avanzado','Circuito RLC serie (impedancia y corriente)','FIS6-N3-15',''),
('365e0660-ce75-42a4-a5e2-b64b258198bf','fisica',6,'Frecuencia de resonancia en LC','Calcular la frecuencia de resonancia de un circuito LC con inductancia L = 0,5 H y capacitancia C = 8 μF.','Datos: L = 0,5 H, C = 8 μF = 8 * 10^-6 F.
Fórmula: f0 = 1 / (2 * π * sqrt(L * C)).
L * C = 0,5 * 8 * 10^-6 = 4 * 10^-6; su raíz es 2 * 10^-3.
f0 = 1 / (2 * π * 2 * 10^-3) = 1000 / (4π) ≈ 79,58 Hz.
Resultado: ≈ 79,58 Hz.',0,3,'Nivel Avanzado','Frecuencia de resonancia en LC','FIS6-N3-16',''),
('31134079-46e4-4281-91d6-9c4bad977e4e','fisica',6,'Fem autoinducida por variación de corriente','Una bobina de L = 0,4 H ve variar su corriente de 5 A a 1 A en Δt = 0,08 s. Calcular la magnitud de la fem autoinducida.','Datos: L = 0,4 H, Ii = 5 A, If = 1 A, Δt = 0,08 s.
Fórmula: |εL| = L * |ΔI / Δt|.
Tasa de variación: |1 - 5| / 0,08 = 4 / 0,08 = 50 A/s.
|εL| = 0,4 * 50 = 20 V.
Resultado: 20 V.',0,3,'Nivel Avanzado','Fem autoinducida por variación de corriente','FIS6-N3-17',''),
('0acf16d3-68c2-4da7-9753-f52494125221','fisica',6,'Energía de enlace nuclear','La masa del deuterio es md ≈ 2,014102 u y la suma de nucleones libres es 2,015941 u. Hallar el defecto de masa y la energía de enlace (1 u ≈ 931,5 MeV/c^2).','Datos: md ≈ 2,014102 u, m_nucleones = 2,015941 u, 1 u ≈ 931,5 MeV/c^2.
Fórmulas: Δm = m_nucleones - m_núcleo y Eb ≈ Δm * 931,5 MeV.
Δm = 2,015941 - 2,014102 = 0,001839 u.
Eb ≈ 0,001839 * 931,5 MeV ≈ 1,71 MeV (1,7 MeV en la guía).
Resultado: Δm = 0,001839 u; Eb ≈ 1,71 MeV.',0,3,'Nivel Avanzado','Energía de enlace nuclear','FIS6-N3-18',''),
('46da7ba7-d607-4c0e-9818-a876912c71ee','fisica',6,'Desplazamiento Compton','Un fotón con longitud de onda inicial λ0 = 0,020 nm = 20 pm se dispersa a θ = 90° (λC ≈ 2,426 pm). Hallar la nueva longitud de onda λ.','Datos: λ0 = 0,020 nm = 20 pm, θ = 90°, λC ≈ 2,426 pm.
Fórmula: λ = λ0 + λC * (1 - cos(90°)).
cos(90°) = 0 -> λ = 20 pm + 2,426 * (1 - 0) = 22,426 pm (o 0,022426 nm).
Resultado: 22,426 pm (0,022426 nm).',0,3,'Nivel Avanzado','Desplazamiento Compton','FIS6-N3-19',''),
('e8326437-9ba5-434b-a874-e4ada5733dd9','fisica',6,'Energía total y momento relativista','Un protón con energía en reposo E0 ≈ 938,3 MeV tiene energía cinética K = 2 * E0. Hallar su energía total E y su momento lineal p (en MeV/c).','Datos: E0 = mp * c^2 ≈ 938,3 MeV, K = 2 * E0.
Fórmulas: E = K + E0 y E^2 = (p * c)^2 + (mp * c^2)^2.
E = 2 * E0 + E0 = 3 * E0 = 3 * 938,3 MeV = 2814,9 MeV.
(p * c)^2 = (3 * E0)^2 - E0^2 = 8 * E0^2 -> p * c = sqrt(8) * E0 ≈ 2,8284 * 938,3 ≈ 2653,9 MeV.
p ≈ 2653,9 MeV/c.
Resultado: E = 2814,9 MeV; p ≈ 2653,9 MeV/c.',0,3,'Nivel Avanzado','Energía total y momento relativista','FIS6-N3-20',''),
('6fc25f7d-b178-47d8-8c90-16fa19a742e0','matematicas',1,'Ecuaciones sencillas en ℕ (multiplicación y división)','Resuelve en ℕ las ecuaciones 6z = 168 y w / 9 = 24.','1. Ecuación 6z = 168: - Dividimos ambos miembros entre 6: z = 168 / 6 = 28
Verificación: 6 × 28 = 168 ∈ ℕ.
2. Ecuación w / 9 = 24: - Multiplicamos ambos miembros por 9: w = 24 × 9 = 216
Verificación: 216 / 9 = 24 ∈ ℕ.
Resultado final: z = 28 w = 216',1,4,'Nivel 4: Ecuaciones sencillas en ℕ (multiplicación y división)','1. Conjunto de los Números Naturales (ℕ)','NUM-N-08','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/6fc25f7d-b178-47d8-8c90-16fa19a742e0.jpeg?v=1797201748025'),
('9b46986d-d4d6-46e1-9876-4212e5a85d95','quimica',3,'Nomenclatura de óxido básico','Nombrar el compuesto CaO en nomenclatura tradicional y sistemática.','Datos: CaO (calcio con valencia fija +2 y oxígeno con estado -2).
Nomenclatura tradicional: óxido cálcico (o de calcio).
Nomenclatura sistemática: monóxido de calcio.
Resultado: óxido cálcico / monóxido de calcio.',0,1,'Nivel Básico','Nomenclatura de óxido básico','QUI3-N1-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/9b46986d-d4d6-46e1-9876-4212e5a85d95.jpeg?v=1797099211783'),
('359202be-61f2-4314-88f5-8dbf1305b752','quimica',3,'Masa molar de un compuesto','Calcular la masa molar del agua (H2O) usando H ≈ 1 g/mol y O ≈ 16 g/mol.','Datos: H2O; M(H) ≈ 1 g/mol, M(O) ≈ 16 g/mol.
Fórmula: M = Σ (número de átomos * masa molar atómica).
M(H2O) = 2 * 1 + 1 * 16 = 2 + 16 = 18 g/mol.
Resultado: 18 g/mol.',0,1,'Nivel Básico','Masa molar de un compuesto','QUI3-N1-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/359202be-61f2-4314-88f5-8dbf1305b752.jpeg?v=1797099765368'),
('94bf7e23-99e8-4a7a-95f1-32bdbe0ba6a7','quimica',3,'Moles a gramos','Calcular la masa en gramos correspondiente a 2 mol de NaCl (M(NaCl) ≈ 58,5 g/mol).','Datos: n = 2 mol de NaCl, M(NaCl) ≈ 58,5 g/mol.
Fórmula: m = n * M.
Sustitución y cálculo: m = 2 mol * 58,5 g/mol = 117 g.
Resultado: 117 g.',0,1,'Nivel Básico','Moles a gramos','QUI3-N1-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/94bf7e23-99e8-4a7a-95f1-32bdbe0ba6a7.jpeg?v=1797099853507'),
('f21dc1ec-2e35-4ce7-b4dc-5af5416c7d27','quimica',3,'Iones (catión / anión)','Determinar protones, neutrones y electrones del anión S^2- a partir del azufre con Z = 16 y A = 32.','Datos: azufre Z = 16, A = 32, ganancia de 2 electrones (S^2-).
Protones: 16; Neutrones: 32 - 16 = 16.
Electrones: 16 + 2 = 18.
Resultado: 16 p+, 16 n0 y 18 e-.',0,2,'Nivel Intermedio','Iones (catión / anión)','QUI3-N2-08','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/f21dc1ec-2e35-4ce7-b4dc-5af5416c7d27.jpeg?v=1797100035602'),
('fa6d5b5e-58ce-4bf4-b086-52c3473c97d2','quimica',3,'Nomenclatura de hidruros y ácidos','Nombrar los compuestos NaH y HCl (ac).','Datos: NaH y HCl (ac).
NaH (metal + hidrógeno): hidruro de sodio.
HCl (ac) (hidrácido en disolución acuosa): ácido clorhídrico.
Resultado: hidruro de sodio; ácido clorhídrico.',0,2,'Nivel Intermedio','Nomenclatura de hidruros y ácidos','QUI3-N2-10','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/fa6d5b5e-58ce-4bf4-b086-52c3473c97d2.jpeg?v=1797100779969'),
('326fbada-7560-4eb1-a871-83732a1541d1','quimica',3,'Porcentaje en masa (% m/m)','Calcular el porcentaje en masa de una disolución preparada con 15 g de azúcar y 135 g de agua.','Datos: m_soluto = 15 g, m_disolvente = 135 g.
Fórmulas: m_solución = m_soluto + m_disolvente y % m/m = (m_soluto / m_solución) * 100%.
m_solución = 15 g + 135 g = 150 g.
% m/m = (15 / 150) * 100% = 0,10 * 100% = 10%.
Resultado: 10%.',0,2,'Nivel Intermedio','Porcentaje en masa (% m/m)','QUI3-N2-12','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/326fbada-7560-4eb1-a871-83732a1541d1.jpeg?v=1797101558893'),
('89f62d7c-8515-4f9d-a050-e62cf700af16','quimica',4,'Ley de Boyle-Mariotte','A temperatura constante, un gas ocupa V1 = 4,0 L a P1 = 2,0 atm. Calcular el volumen final V2 si la presión sube a P2 = 8,0 atm.','Datos: V1 = 4,0 L, P1 = 2,0 atm, P2 = 8,0 atm, T constante.
Fórmula: P1 * V1 = P2 * V2.
(2,0) * (4,0) = (8,0) * V2 -> 8,0 = 8,0 * V2.
V2 = 8,0 / 8,0 = 1,0 L.
Resultado: 1,0 L.',0,1,'Nivel Básico','Ley de Boyle-Mariotte','QUI4-N1-01',''),
('bf0ce184-bb49-4e41-b603-9a5f9665af0d','quimica',4,'Ley de Charles','A presión constante, un gas ocupa V1 = 3,0 L a T1 = 27 °C (300 K). Calcular el volumen V2 al calentar hasta T2 = 127 °C (400 K).','Datos: V1 = 3,0 L, T1 = 27 °C = 300 K, T2 = 127 °C = 400 K, P constante.
Fórmula: V1 / T1 = V2 / T2.
3,0 / 300 = V2 / 400.
V2 = 3,0 * (400 / 300) = 3,0 * (4 / 3) = 4,0 L.
Resultado: 4,0 L.',0,1,'Nivel Básico','Ley de Charles','QUI4-N1-02',''),
('7a690c88-7a0d-45d1-8980-ff315e5d4d64','quimica',4,'Fracción molar','Calcular la fracción molar del etanol en una mezcla con n_etanol = 3 mol y n_agua = 7 mol.','Datos: n_etanol = 3 mol, n_agua = 7 mol.
Fórmulas: n_total = n_etanol + n_agua y χ_etanol = n_etanol / n_total.
n_total = 3 + 7 = 10 mol.
χ_etanol = 3 / 10 = 0,3.
Resultado: 0,3.',0,1,'Nivel Básico','Fracción molar','QUI4-N1-05',''),
('6a8fa8ad-c433-4cfe-8951-7a1d8a87042e','quimica',4,'Nomenclatura de alcano','Dar el nombre IUPAC del hidrocarburo saturado de cadena lineal C4H10 (CH3-CH2-CH2-CH3).','Datos: alcano lineal de fórmula C4H10 (CH3-CH2-CH2-CH3).
Cadena lineal de 4 carbonos -> prefijo but- y terminación -ano.
Nombre IUPAC: butano.
Resultado: butano.',0,1,'Nivel Básico','Nomenclatura de alcano','QUI4-N1-06',''),
('f33f03c5-cf4a-4341-a2b0-d9069c03156a','quimica',4,'Grupo funcional orgánico','Identificar la función química y el nombre IUPAC del compuesto CH3-CH2-OH.','Datos: compuesto CH3-CH2-OH.
Función química: alcohol (grupo hidroxilo -OH).
Nombre IUPAC: etanol (2 carbonos, terminación -ol).
Resultado: función alcohol; nombre IUPAC: etanol.',0,1,'Nivel Básico','Grupo funcional orgánico','QUI4-N1-07',''),
('3b350032-ca7b-411c-96b1-a9d68c152657','quimica',4,'Ecuación del gas ideal (PV = nRT)','Calcular el volumen ocupado por n = 2,0 mol de gas ideal a T = 27 °C (300 K) y P = 1,64 atm (R = 0,0821 atm*L/(mol*K)).','Datos: n = 2,0 mol, T = 27 °C = 300 K, P = 1,64 atm, R = 0,0821 atm*L/(mol*K).
Fórmula: V = (n * R * T) / P.
Numerador: 2,0 * 0,0821 * 300 = 49,26 atm*L.
V = 49,26 / 1,64 ≈ 30,04 L.
Resultado: ≈ 30,04 L.',0,2,'Nivel Intermedio','Ecuación del gas ideal (PV = nRT)','QUI4-N2-08',''),
('08a446cf-4ea6-422a-9f6a-19cfdf8b7fd0','quimica',4,'Ley combinada de los gases','Un gas ocupa V1 = 6,0 L a P1 = 1,0 atm y T1 = 300 K. Hallar la presión P2 cuando V2 = 2,0 L y T2 = 400 K.','Datos: V1 = 6,0 L, P1 = 1,0 atm, T1 = 300 K; V2 = 2,0 L, T2 = 400 K.
Fórmula: (P1 * V1) / T1 = (P2 * V2) / T2.
(1,0 * 6,0) / 300 = (P2 * 2,0) / 400 -> 6,0 / 300 = P2 / 200.
6,0 / 300 = 0,02 -> P2 = 0,02 * 200 = 4,0 atm.
Resultado: 4,0 atm.',0,2,'Nivel Intermedio','Ley combinada de los gases','QUI4-N2-09',''),
('e5620022-249f-4867-9968-ca589c58be24','quimica',4,'Normalidad de un ácido o base','Calcular la normalidad de una disolución 0,5 M de H2SO4 (θ = 2 eq/mol).','Datos: M = 0,5 mol/L de H2SO4, θ = 2 eq/mol.
Fórmula: N = M * θ.
Sustitución y cálculo: N = 0,5 mol/L * 2 eq/mol = 1,0 eq/L (o 1,0 N).
Resultado: 1,0 eq/L (1,0 N).',0,2,'Nivel Intermedio','Normalidad de un ácido o base','QUI4-N2-10',''),
('3d1c1d84-0198-4bdb-8ab1-93b6762c8389','quimica',3,'Estequiometría mol-mol','En la reacción N2 + 3 H2 -> 2 NH3, calcular los moles de NH3 producidos a partir de 6 mol de H2 con exceso de N2.','Datos: N2 + 3 H2 -> 2 NH3; 6 mol de H2 con exceso de N2.
Factor molar: 2 mol NH3 / 3 mol H2.
n(NH3) = 6 mol H2 * (2 mol NH3 / 3 mol H2) = 12 / 3 = 4 mol NH3.
Resultado: 4 mol de NH3.',0,3,'Nivel Avanzado','Estequiometría mol-mol','QUI3-N3-18','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/3d1c1d84-0198-4bdb-8ab1-93b6762c8389.jpeg?v=1797101869590'),
('b15a6fe1-15f0-4d2e-afed-9b71b66f20b4','quimica',3,'Estequiometría masa-masa','A partir de CaCO3(s) -> CaO(s) + CO2(g) (M(CaCO3) ≈ 100 g/mol, M(CaO) ≈ 56 g/mol), calcular la masa de CaO obtenida con 50 g de CaCO3 puro.','Datos: CaCO3(s) -> CaO(s) + CO2(g); M(CaCO3) ≈ 100 g/mol, M(CaO) ≈ 56 g/mol, m(CaCO3) = 50 g.
n(CaCO3) = 50 g / 100 g/mol = 0,5 mol.
1 mol de CaCO3 produce 1 mol de CaO -> m(CaO) = 0,5 mol * 56 g/mol = 28 g.
Resultado: 28 g de CaO.',0,3,'Nivel Avanzado','Estequiometría masa-masa','QUI3-N3-17','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/b15a6fe1-15f0-4d2e-afed-9b71b66f20b4.jpeg?v=1797102355202'),
('7054d4c2-ab72-475a-bcd0-1c0ddac99bcf','quimica',3,'Nomenclatura de oxoácido y sal oxisal','Escribir las fórmulas del ácido sulfúrico y del sulfato de calcio.','Datos: ácido sulfúrico y sulfato de calcio (Ca^2+ y SO4^2-).
Ácido sulfúrico: H2SO4.
Sulfato de calcio: CaSO4 (cargas +2 y -2 equilibradas 1:1).
Resultado: H2SO4 y CaSO4.',0,3,'Nivel Avanzado','Nomenclatura de oxoácido y sal oxisal','QUI3-N3-15','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/7054d4c2-ab72-475a-bcd0-1c0ddac99bcf.jpeg?v=1797102526270'),
('63b5e4c9-9967-4e3f-affc-8b96fc5c6032','matematicas',2,'Cuadrado de binomio con coeficiente y variable','Desarrolla: (5a + 2b)².','(5a)² + 2(5a)(2b) + (2b)² = 25a² + 20ab + 4b².
Resultado final: 25a² + 20ab + 4b².',2,3,'Nivel 3: Cuadrado de binomio con coeficiente y variable','6. Productos Notables (Introducción)','U2-06-06','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('460a3588-ae8a-49c1-8476-1ca7027f06a9','quimica',4,'Molalidad (m)','Calcular la molalidad de una disolución preparada con 18 g de glucosa (C6H12O6, M ≈ 180 g/mol) en 500 g (0,50 kg) de agua.','Datos: m_soluto = 18 g, M ≈ 180 g/mol, m_disolvente = 500 g = 0,50 kg.
Fórmulas: n_soluto = m_soluto / M y Molalidad = n_soluto / kg_disolvente.
n_soluto = 18 g / 180 g/mol = 0,10 mol.
Molalidad = 0,10 mol / 0,50 kg = 0,20 mol/kg (o 0,20 m).
Resultado: 0,20 mol/kg (0,20 m).',0,2,'Nivel Intermedio','Molalidad (m)','QUI4-N2-11',''),
('db4fe08f-f1b4-42a9-8d36-5b2b3557eb8e','quimica',4,'Calor sensible (Q = m * c * ΔT)','Calcular el calor absorbido al calentar m = 200 g de agua desde 20 °C hasta 70 °C (c_agua ≈ 4,184 J/(g*°C)).','Datos: m = 200 g, Ti = 20 °C, Tf = 70 °C, c_agua ≈ 4,184 J/(g*°C).
Fórmulas: ΔT = Tf - Ti y Q = m * c * ΔT.
ΔT = 70 - 20 = 50 °C.
Q = 200 * 4,184 * 50 = 41 840 J (o 41,84 kJ).
Resultado: 41 840 J (41,84 kJ).',0,2,'Nivel Intermedio','Calor sensible (Q = m * c * ΔT)','QUI4-N2-12',''),
('a1d221de-8f5f-439b-8cf1-89e22c9e39dd','quimica',4,'Nomenclatura de alqueno','Nombrar según IUPAC el alqueno CH2=CH-CH2-CH3.','Datos: compuesto CH2=CH-CH2-CH3.
Cadena de 4 carbonos (but-) con enlace doble en posición 1.
Nombre IUPAC: but-1-eno (o 1-buteno).
Resultado: but-1-eno (1-buteno).',0,2,'Nivel Intermedio','Nomenclatura de alqueno','QUI4-N2-13',''),
('7ddbd15b-21c5-4ddf-bc7e-675165880570','quimica',4,'Reacción de neutralización (ácido-base)','Escribir y balancear la ecuación de neutralización entre ácido clorhídrico (HCl) e hidróxido de sodio (NaOH).','Datos: HCl y NaOH.
Ácido fuerte + base fuerte -> sal + agua.
Ecuación balanceada: HCl(ac) + NaOH(ac) -> NaCl(ac) + H2O(l) (relación 1:1:1:1).
Resultado: HCl(ac) + NaOH(ac) -> NaCl(ac) + H2O(l).',0,2,'Nivel Intermedio','Reacción de neutralización (ácido-base)','QUI4-N2-14',''),
('bfdff9ab-a4ec-476b-8e16-0d2692686c12','quimica',4,'Densidad y masa molar de un gas ideal','Un gas ideal tiene densidad d = 1,25 g/L a T = 27 °C (300 K) y P = 1,0 atm. Calcular su masa molar M (R = 0,0821 atm*L/(mol*K)).','Datos: d = 1,25 g/L, T = 27 °C = 300 K, P = 1,0 atm, R = 0,0821 atm*L/(mol*K).
Fórmula: M = (d * R * T) / P.
M = (1,25 * 0,0821 * 300) / 1,0 = 30,7875 g/mol (compatible con NO, M ≈ 30 g/mol).
Resultado: ≈ 30,79 g/mol (30,7875 g/mol).',0,3,'Nivel Avanzado','Densidad y masa molar de un gas ideal','QUI4-N3-15',''),
('eff08836-79e2-4dbf-a2b8-f63c5cb2ecc0','quimica',4,'Ley de presiones parciales de Dalton','Una mezcla gaseosa contiene n_O2 = 0,20 mol y n_N2 = 0,80 mol a una presión total P_total = 2,5 atm. Hallar las presiones parciales de O2 y N2.','Datos: n_O2 = 0,20 mol, n_N2 = 0,80 mol, P_total = 2,5 atm.
Fórmulas: n_total = n_O2 + n_N2 y Pi = (ni / n_total) * P_total.
n_total = 0,20 + 0,80 = 1,0 mol.
P_O2 = (0,20 / 1,0) * 2,5 = 0,50 atm.
P_N2 = (0,80 / 1,0) * 2,5 = 2,00 atm (0,50 + 2,00 = 2,50 atm).
Resultado: P_O2 = 0,50 atm; P_N2 = 2,00 atm.',0,3,'Nivel Avanzado','Ley de presiones parciales de Dalton','QUI4-N3-16',''),
('152b539a-ddb4-4271-9278-0c297a88a1bf','quimica',4,'Entalpía de reacción por entalpías de formación','Calcular ΔH°_rxn para CH4(g) + 2 O2(g) -> CO2(g) + 2 H2O(l) usando ΔHf°(CH4) = -74,8 kJ/mol, ΔHf°(CO2) = -393,5 kJ/mol, ΔHf°(H2O,l) = -285,8 kJ/mol y ΔHf°(O2) = 0.','Datos: CH4(g) + 2 O2(g) -> CO2(g) + 2 H2O(l); ΔHf°(CH4) = -74,8 kJ/mol, ΔHf°(CO2) = -393,5 kJ/mol, ΔHf°(H2O,l) = -285,8 kJ/mol, ΔHf°(O2) = 0.
Fórmula: ΔH°_rxn = Σ v_prod * ΔHf° - Σ v_react * ΔHf°.
Productos: -393,5 + 2 * (-285,8) = -393,5 - 571,6 = -965,1 kJ/mol.
Reactivos: -74,8 + 2 * (0) = -74,8 kJ/mol.
ΔH°_rxn = -965,1 - (-74,8) = -890,3 kJ/mol (reacción exotérmica).
Resultado: -890,3 kJ/mol (exotérmica).',0,3,'Nivel Avanzado','Entalpía de reacción por entalpías de formación','QUI4-N3-17',''),
('27df0a0f-1a02-4445-a9d7-26c22110b7dc','quimica',4,'Constante de equilibrio (Kc)','En un matraz de V = 2,0 L en equilibrio N2O4(g) <=> 2 NO2(g) hay 0,40 mol de N2O4 y 0,80 mol de NO2. Calcular Kc.','Datos: V = 2,0 L, n(N2O4) = 0,40 mol, n(NO2) = 0,80 mol.
Fórmulas: [i] = ni / V y Kc = [NO2]^2 / [N2O4].
[N2O4] = 0,40 / 2,0 = 0,20 M; [NO2] = 0,80 / 2,0 = 0,40 M.
Kc = (0,40)^2 / 0,20 = 0,16 / 0,20 = 0,80 M.
Resultado: 0,80 M.',0,3,'Nivel Avanzado','Constante de equilibrio (Kc)','QUI4-N3-18',''),
('d1a2cd7e-cd8b-4c69-994a-3bb1290bd0ad','quimica',4,'Titulación ácido-base','Se requieren 25,0 mL (0,0250 L) de NaOH 0,20 M para neutralizar 50,0 mL (0,0500 L) de HCl. Calcular la molaridad del HCl.','Datos: V(NaOH) = 25,0 mL = 0,0250 L, M(NaOH) = 0,20 M, V(HCl) = 50,0 mL = 0,0500 L.
Relación: en HCl + NaOH -> NaCl + H2O, en el punto de equivalencia n_HCl = n_NaOH.
n_NaOH = 0,20 mol/L * 0,0250 L = 0,0050 mol -> n_HCl = 0,0050 mol.
M_HCl = 0,0050 mol / 0,0500 L = 0,10 M.
Resultado: 0,10 M.',0,3,'Nivel Avanzado','Titulación ácido-base','QUI4-N3-19',''),
('ef8dcc0e-1353-4099-980b-4ff8ce1752f8','quimica',4,'Fórmula empírica a partir de composición porcentual','Determinar la fórmula empírica de un compuesto con 40,0% C, 6,7% H y 53,3% O en masa (C ≈ 12 g/mol, H ≈ 1 g/mol, O ≈ 16 g/mol).','Datos: 40,0% C, 6,7% H, 53,3% O; M(C) ≈ 12 g/mol, M(H) ≈ 1 g/mol, M(O) ≈ 16 g/mol.
En 100 g: C = 40,0 / 12 = 3,33 mol; H = 6,7 / 1 = 6,70 mol; O = 53,3 / 16 = 3,33 mol.
Dividimos entre 3,33: C = 3,33 / 3,33 = 1; H = 6,70 / 3,33 ≈ 2; O = 3,33 / 3,33 = 1.
Fórmula empírica: CH2O.
Resultado: CH2O.',0,3,'Nivel Avanzado','Fórmula empírica a partir de composición porcentual','QUI4-N3-20',''),
('669c19fe-2a5c-42f6-a5d8-99f5ceea968b','quimica',5,'Función orgánica: aldehído y cetona','Identificar la función orgánica y el nombre IUPAC de CH3-CH2-CHO y CH3-CO-CH3.','Compuestos: CH3-CH2-CHO y CH3-CO-CH3.
Criterio: -CHO terminal = aldehído (-al); -CO- interno = cetona (-ona).
CH3-CH2-CHO: aldehído de 3 carbonos -> propanal.
CH3-CO-CH3: cetona de 3 carbonos -> propanona (acetona).
Resultado: propanal y propanona (acetona).',0,1,'Nivel Básico','Función orgánica: aldehído y cetona','QUI5-N1-01',''),
('d0ca6592-3f71-48e8-a7e5-567a69ebfa5c','quimica',5,'Ácido carboxílico','Dar el nombre IUPAC del compuesto CH3-CH2-COOH.','Compuesto: CH3-CH2-COOH (grupo carboxilo -COOH).
Regla IUPAC: prefijo según cadena principal + sufijo -oico, anteponiendo "ácido".
Cadena principal de 3 carbonos -> prefijo prop-.
Nombre IUPAC: ácido propanoico.
Resultado: ácido propanoico.',0,1,'Nivel Básico','Ácido carboxílico','QUI5-N1-02',''),
('87950e28-b2e8-4570-85a2-3fdff251547c','quimica',5,'Isomería estructural de cadena','Escribir dos isómeros estructurales de cadena para el pentano (C5H12) e indicar sus nombres IUPAC.','Fórmula molecular: C5H12 (pentano).
Concepto: misma fórmula molecular, distinta ramificación del esqueleto carbonado.
Cadena lineal de 5 carbonos: CH3-CH2-CH2-CH2-CH3 -> pentano.
Cadena ramificada de 4 carbonos con metilo en C2: CH3-CH(CH3)-CH2-CH3 -> 2-metilbutano.
Resultado: pentano y 2-metilbutano.',0,1,'Nivel Básico','Isomería estructural de cadena','QUI5-N1-03',''),
('ee531cd7-1ca2-4e09-a2c3-a3f21a20803f','quimica',5,'pH de ácido fuerte diluido','Calcular el pH de una disolución acuosa 1,0 * 10^-3 M de HCl (disociación completa).','Datos: [H+] = 1,0 * 10^-3 M (disociación completa).
Fórmula: pH = -log10[H+].
pH = -log10(1,0 * 10^-3).
pH = -(-3,0) = 3,0.
Resultado: pH = 3,0.',0,1,'Nivel Básico','pH de ácido fuerte diluido','QUI5-N1-04',''),
('8d89d263-558b-4d66-97a8-7a45ced7a7a1','quimica',5,'pOH y pH a 25 °C','Si una disolución a 25 °C tiene pOH = 4,0, calcular su pH e indicar si es ácida, neutra o básica.','Datos: pOH = 4,0 a 25 °C.
Relación a 25 °C: pH + pOH = 14,0 -> pH = 14,0 - pOH.
pH = 14,0 - 4,0 = 10,0.
Como pH = 10,0 > 7,0, la disolución es básica.
Resultado: pH = 10,0 (básica).',0,1,'Nivel Básico','pOH y pH a 25 °C','QUI5-N1-05',''),
('ec76c0e9-00cc-4a03-b78e-73d6beefb1b3','quimica',5,'Estados de oxidación','Determinar el estado de oxidación del manganeso (Mn) en el ion permanganato MnO4^-.','Datos: ion MnO4^- (carga neta -1; O con estado -2).
Regla: la suma de estados de oxidación iguala a la carga del ion.
x + 4 * (-2) = -1 -> x - 8 = -1.
x = -1 + 8 = +7.
Resultado: +7.',0,1,'Nivel Básico','Estados de oxidación','QUI5-N1-06',''),
('b65b8c14-d3a6-486c-aa2f-03304eb8a64a','quimica',5,'Carga eléctrica en electrólisis','Calcular la carga eléctrica transferida si circula una corriente constante de I = 2,0 A durante t = 30 min.','Datos: I = 2,0 A, t = 30 min = 1800 s.
Fórmula: Q = I * t.
Convertimos tiempo: 30 * 60 = 1800 s.
Q = 2,0 A * 1800 s = 3600 C.
Resultado: 3600 C.',0,1,'Nivel Básico','Carga eléctrica en electrólisis','QUI5-N1-07',''),
('4a629e08-4c2f-4d9f-bcf2-9f0817610f6a','quimica',5,'Nomenclatura de éster','Nombrar según IUPAC el éster CH3-COO-CH2-CH3.','Compuesto: CH3-COO-CH2-CH3.
Regla IUPAC: alcanoato (parte acilo) de alquilo (cadena unida al oxígeno).
Fragmento acilo de 2 carbonos: etanoato (o acetato).
Grupo alquilo de 2 carbonos: de etilo -> etanoato de etilo (acetato de etilo).
Resultado: etanoato de etilo (acetato de etilo).',0,2,'Nivel Intermedio','Nomenclatura de éster','QUI5-N2-08',''),
('e12ad879-3a37-4396-972f-993caf18568a','quimica',5,'Velocidad media de reacción','En la reacción A -> B, [A] pasa de 0,50 M a 0,20 M en Δt = 15 s. Calcular la velocidad media de reacción.','Datos: [A]i = 0,50 M, [A]f = 0,20 M, Δt = 15 s.
Fórmula: v_med = -Δ[A] / Δt = -([A]f - [A]i) / Δt.
Δ[A] = 0,20 - 0,50 = -0,30 M.
v_med = -(-0,30) / 15 = 0,30 / 15 = 0,020 mol/(L*s).
Resultado: 0,020 mol/(L*s).',0,2,'Nivel Intermedio','Velocidad media de reacción','QUI5-N2-09',''),
('04e5a0e7-a89b-4749-ba24-5c11f2cdb79e','quimica',5,'Relación entre Kp y Kc','Para el equilibrio N2(g) + 3 H2(g) <=> 2 NH3(g) a T = 500 K, expresar Kp en función de Kc (R ≈ 0,0821 L*atm/(mol*K)).','Datos: N2(g) + 3 H2(g) <=> 2 NH3(g), T = 500 K, R ≈ 0,0821 L*atm/(mol*K).
Fórmulas: Δn_gas = Σ v_gases,prod - Σ v_gases,react y Kp = Kc * (R * T)^Δn.
Δn_gas = 2 - (1 + 3) = -2.
R * T = 0,0821 * 500 = 41,05; (41,05)^-2 = 1 / (41,05)^2 ≈ 5,93 * 10^-4.
Kp ≈ 5,93 * 10^-4 * Kc.
Resultado: Kp ≈ 5,93 * 10^-4 * Kc.',0,2,'Nivel Intermedio','Relación entre Kp y Kc','QUI5-N2-10',''),
('63069a56-74c3-4fa4-878b-8f5a7fc287e5','quimica',5,'pH de base fuerte','Calcular el pH a 25 °C de una disolución 0,020 M de NaOH ([OH-] = 0,020 M).','Datos: [OH-] = 0,020 M a 25 °C.
Fórmulas: pOH = -log10[OH-] y pH = 14,00 - pOH.
pOH = -log10(0,020) ≈ 1,70.
pH = 14,00 - 1,70 = 12,30.
Resultado: pH = 12,30.',0,2,'Nivel Intermedio','pH de base fuerte','QUI5-N2-11',''),
('079f2d98-8e42-42fc-94ad-0b45051f6417','quimica',5,'Identificación redox (oxidación y reducción)','En Zn(s) + Cu^2+(ac) -> Zn^2+(ac) + Cu(s), identificar qué especie se oxida, cuál se reduce y los agentes oxidante y reductor.','Reacción: Zn(s) + Cu^2+(ac) -> Zn^2+(ac) + Cu(s).
Definiciones: oxidación = sube estado de oxidación (pierde e-); reducción = baja (gana e-).
Zn pasa de 0 a +2: se oxida (agente reductor).
Cu^2+ pasa de +2 a 0: se reduce (agente oxidante).
Resultado: se oxida Zn (reductor); se reduce Cu^2+ (oxidante).',0,2,'Nivel Intermedio','Identificación redox (oxidación y reducción)','QUI5-N2-12',''),
('dda6ad6f-086a-43a9-a8e0-e2a13ef4b484','quimica',5,'Potencial estándar de celda galvánica','Calcular el potencial estándar de celda para un ánodo de Zn (E°_Zn^2+/Zn = -0,76 V) y cátodo de Cu (E°_Cu^2+/Cu = +0,34 V).','Datos: E°_ánodo (Zn) = -0,76 V, E°_cátodo (Cu) = +0,34 V.
Fórmula: E°_celda = E°_cátodo - E°_ánodo.
E°_celda = +0,34 V - (-0,76 V).
E°_celda = +1,10 V (proceso galvánico espontáneo).
Resultado: +1,10 V.',0,2,'Nivel Intermedio','Potencial estándar de celda galvánica','QUI5-N2-13',''),
('4f795656-7016-4438-8c8a-2cfb5beccee9','quimica',5,'Primera ley de Faraday (masa depositada)','Calcular la masa de plata (Ag, M ≈ 107,87 g/mol, n = 1 e-/ion) depositada con I = 1,93 A durante t = 1000 s (F ≈ 96 500 C/mol).','Datos: M ≈ 107,87 g/mol, n = 1, I = 1,93 A, t = 1000 s, F ≈ 96 500 C/mol.
Fórmula: m = (M * I * t) / (n * F).
Numerador: 107,87 * 1,93 * 1000 = 208 189,1; denominador: 1 * 96 500 = 96 500.
m = 208 189,1 / 96 500 ≈ 2,16 g.
Resultado: ≈ 2,16 g.',0,2,'Nivel Intermedio','Primera ley de Faraday (masa depositada)','QUI5-N2-14',''),
('17f3ee82-836f-44e4-8fea-344c0f0f6768','quimica',5,'Reacción de esterificación','Escribir la ecuación de esterificación entre ácido propanoico (CH3-CH2-COOH) y metanol (CH3OH) y nombrar el éster formado.','Reactivos: ácido propanoico (CH3-CH2-COOH) y metanol (CH3OH).
Proceso: condensación reversible de ácido carboxílico + alcohol -> éster + agua.
Ecuación: CH3-CH2-COOH + CH3OH <=> CH3-CH2-COO-CH3 + H2O.
Nombre del éster: propanoato de metilo.
Resultado: propanoato de metilo.',0,3,'Nivel Avanzado','Reacción de esterificación','QUI5-N3-15',''),
('ba9844e0-555a-4006-b312-9689ff4ead26','quimica',5,'Ley de velocidad de primer orden','Calcular el tiempo de vida media (t_1/2) de una reacción de primer orden con constante k = 0,0693 s^-1 (ln(2) ≈ 0,693).','Datos: k = 0,0693 s^-1, ln(2) ≈ 0,693.
Fórmula: t_1/2 = ln(2) / k_1.
t_1/2 ≈ 0,693 / 0,0693 s^-1.
t_1/2 = 10 s.
Resultado: 10 s.',0,3,'Nivel Avanzado','Ley de velocidad de primer orden','QUI5-N3-16',''),
('f2761153-6791-4fb9-99ee-923c7efcd1a9','quimica',5,'Grado de disociación y Ka de ácido débil','Una disolución 0,10 M de un ácido monoprótico débil HA tiene [H+]eq = 1,0 * 10^-3 M. Hallar el porcentaje de ionización y Ka.','Datos: [HA]0 = 0,10 M, [H+]eq = 1,0 * 10^-3 M.
Fórmulas: % ionización = ([H+]eq / [HA]0) * 100% y Ka = ([H+] * [A-]) / [HA]eq.
% ionización = (1,0 * 10^-3 / 0,10) * 100% = 0,010 * 100% = 1,0%.
[HA]eq = 0,10 - 0,001 = 0,099 M; Ka = (1,0 * 10^-3)^2 / 0,099 = (1,0 * 10^-6) / 0,099 ≈ 1,01 * 10^-5.
Resultado: 1,0% de ionización; Ka ≈ 1,01 * 10^-5.',0,3,'Nivel Avanzado','Grado de disociación y Ka de ácido débil','QUI5-N3-17',''),
('fd6d996a-7980-4abd-87dc-e3c407bb07e9','quimica',5,'Principio de Le Chatelier','Dado N2O4(g) + 57,1 kJ <=> 2 NO2(g) (endotérmico, ΔH > 0, volumen fijo), indicar el desplazamiento al (a) aumentar la temperatura y (b) añadir N2O4.','Sistema: N2O4(g) + 57,1 kJ <=> 2 NO2(g) (endotérmico, ΔH > 0).
(a) Aumentar la temperatura favorece la reacción endotérmica (absorbe calor): desplaza hacia la derecha (más NO2).
(b) Añadir N2O4 desplaza hacia la derecha para consumir el exceso.
Resultado: (a) hacia la derecha; (b) hacia la derecha.',0,3,'Nivel Avanzado','Principio de Le Chatelier','QUI5-N3-18',''),
('9d406c06-2c66-428b-820e-5310ce85d1af','matematicas',2,'Binomios conjugados con fracciones','Resuelve: (x + 1/2)(x - 1/2).','x² - (1/2)² = x² - 1/4.
Resultado final: x² - 1/4.',2,4,'Nivel 4: Binomios conjugados con fracciones','6. Productos Notables (Introducción)','U2-06-07',''),
('93d01b0b-efd0-4296-b09b-019efe3e4c3f','fisica',3,'Rapidez media en trayecto de ida y vuelta','Un corredor recorre 60 m a 6 m/s y vuelve los mismos 60 m a 4 m/s. Calcula su rapidez media total.','Tiempo ida: 60 / 6 = 10 s; tiempo vuelta: 60 / 4 = 15 s -> tiempo total: 25 s.
Distancia total: 120 m -> rapidez media: 120 / 25 = 4,8 m/s.
Resultado final: Rapidez media = 4,8 m/s.',2,5,'Nivel 5: Rapidez media en trayecto de ida y vuelta','3. Conceptos Básicos y MRU','F3-03-09',''),
('66e02b7d-9a5e-4b55-ad0a-32767b6160f4','quimica',5,'Balanceo redox en medio ácido','Balancear por método ion-electrón en medio ácido: MnO4^-(ac) + Fe^2+(ac) -> Mn^2+(ac) + Fe^3+(ac).','Reacción: MnO4^-(ac) + Fe^2+(ac) -> Mn^2+(ac) + Fe^3+(ac) en medio ácido.
Oxidación (* 5): 5 Fe^2+ -> 5 Fe^3+ + 5 e^-.
Reducción (* 1): MnO4^- + 8 H^+ + 5 e^- -> Mn^2+ + 4 H2O.
Sumamos eliminando 5 e^-: MnO4^-(ac) + 5 Fe^2+(ac) + 8 H^+(ac) -> Mn^2+(ac) + 5 Fe^3+(ac) + 4 H2O(l).
Resultado: MnO4^-(ac) + 5 Fe^2+(ac) + 8 H^+(ac) -> Mn^2+(ac) + 5 Fe^3+(ac) + 4 H2O(l).',0,3,'Nivel Avanzado','Balanceo redox en medio ácido','QUI5-N3-19',''),
('bca1db41-6bae-4513-b0d2-331098a2f436','quimica',5,'Ecuación de Nernst','Calcular el potencial de celda para Zn(s) + Cu^2+(0,010 M) -> Zn^2+(1,0 M) + Cu(s) a 25 °C (E°_celda = +1,10 V, n = 2 e^-).','Datos: [Cu^2+] = 0,010 M, [Zn^2+] = 1,0 M, T = 25 °C, E°_celda = +1,10 V, n = 2 e^-.
Fórmulas: Q = [Zn^2+] / [Cu^2+] y E = E° - (0,0592 / n) * log10(Q).
Q = 1,0 / 0,010 = 100.
Término de Nernst: (0,0592 / 2) * log10(100) = 0,0296 * 2 = 0,0592 V.
E = 1,10 - 0,0592 ≈ 1,04 V.
Resultado: ≈ 1,04 V.',0,3,'Nivel Avanzado','Ecuación de Nernst','QUI5-N3-20',''),
('226077da-419a-4fcb-ad89-55cca2d14708','quimica',6,'Cambio de entalpía en reacción inversa','Si la combustión de 1 mol de H2(g) para formar H2O(l) tiene ΔH° = -285,8 kJ/mol, hallar ΔH° de la reacción inversa (descomposición de 1 mol de H2O(l)).','Datos: H2(g) + (1/2) O2(g) -> H2O(l) tiene ΔH° = -285,8 kJ/mol.
Propiedad: invertir una ecuación cambia el signo de ΔH° manteniendo su magnitud.
Reacción directa: ΔH° = -285,8 kJ/mol.
Reacción inversa: H2O(l) -> H2(g) + (1/2) O2(g) con ΔH° = +285,8 kJ/mol.
Resultado: +285,8 kJ/mol.',0,1,'Nivel Básico','Cambio de entalpía en reacción inversa','QUI6-N1-01',''),
('f954f880-214d-449c-9205-8ed6478bfed4','quimica',6,'Expresión de constante de equilibrio (Kc)','Escribir la expresión de la constante de equilibrio Kc para N2(g) + 3 H2(g) <=> 2 NH3(g).','Equilibrio homogéneo: N2(g) + 3 H2(g) <=> 2 NH3(g).
Ley de acción de masas: productos elevados a sus coeficientes sobre reactivos elevados a los suyos.
Numerador: [NH3]^2.
Denominador: [N2]^1 * [H2]^3 -> Kc = [NH3]^2 / ([N2] * [H2]^3).
Resultado: Kc = [NH3]^2 / ([N2] * [H2]^3).',0,1,'Nivel Básico','Expresión de constante de equilibrio (Kc)','QUI6-N1-02',''),
('1384333d-d5da-4de7-ba81-bb17271b53d5','quimica',6,'Producto iónico del agua (Kw)','A 25 °C, Kw = 1,0 * 10^-14 y [H3O+] = 2,0 * 10^-5 M. Calcular [OH-].','Datos: Kw = 1,0 * 10^-14, [H3O+] = 2,0 * 10^-5 M a 25 °C.
Fórmula: Kw = [H3O+] * [OH-] -> [OH-] = Kw / [H3O+].
[OH-] = (1,0 * 10^-14) / (2,0 * 10^-5).
0,5 * 10^-9 = 5,0 * 10^-10 M.
Resultado: 5,0 * 10^-10 M.',0,1,'Nivel Básico','Producto iónico del agua (Kw)','QUI6-N1-03',''),
('530654fe-82bf-45ab-aa7d-ecccd18a9cda','quimica',6,'Solubilidad y producto de solubilidad (Kps)','Calcular el producto de solubilidad Kps del AgCl a 25 °C si su solubilidad molar es s ≈ 1,3 * 10^-5 mol/L.','Datos: AgCl(s) <=> Ag+(ac) + Cl-(ac); s ≈ 1,3 * 10^-5 mol/L ([Ag+] = s, [Cl-] = s).
Fórmula: Kps = [Ag+] * [Cl-] = s^2.
Kps = s^2.
Kps = (1,3 * 10^-5)^2 = 1,69 * 10^-10.
Resultado: 1,69 * 10^-10.',0,1,'Nivel Básico','Solubilidad y producto de solubilidad (Kps)','QUI6-N1-04',''),
('ad65be9a-0e8c-4822-b56e-2d7aec3f8446','quimica',6,'Orden de reacción a partir de ley de velocidad','Dada la ley de velocidad v = k * [A]^2 * [B]^1, indicar el orden parcial respecto a A, respecto a B y el orden global.','Ley de velocidad: v = k * [A]^2 * [B]^1.
Definición: exponente de cada reactivo = orden parcial; suma de exponentes = orden global.
Orden respecto a A: 2 (segundo orden); respecto a B: 1 (primer orden).
Orden global: 2 + 1 = 3 (tercer orden global).
Resultado: 2 respecto a A, 1 respecto a B, 3 global.',0,1,'Nivel Básico','Orden de reacción a partir de ley de velocidad','QUI6-N1-05',''),
('30a6b14d-573a-4dc2-8f79-f36d224facfe','quimica',6,'Energía libre estándar de Gibbs (ΔG°)','A 298 K, ΔH° = -120 kJ y -T * ΔS° = +30 kJ. Calcular ΔG° e indicar si es espontánea en condiciones estándar.','Datos: T = 298 K, ΔH° = -120 kJ, -T * ΔS° = +30 kJ.
Fórmula: ΔG° = ΔH° - T * ΔS°.
ΔG° = -120 kJ + 30 kJ = -90 kJ.
Como ΔG° < 0, la reacción es espontánea en condiciones estándar.
Resultado: -90 kJ (espontánea).',0,1,'Nivel Básico','Energía libre estándar de Gibbs (ΔG°)','QUI6-N1-06',''),
('4ee644b0-b110-4c7f-999c-c31e07b62025','quimica',6,'Grupo funcional amida / amina','Identificar la función orgánica y dar un nombre para CH3-CH2-NH2 y CH3-CONH2.','Compuestos: CH3-CH2-NH2 y CH3-CONH2.
CH3-CH2-NH2: grupo -NH2 -> amina primaria (etilamina o etanamina).
CH3-CONH2: grupo carbonilo unido a nitrógeno (-CONH2) -> amida (etanamida o acetamida).
Resultado: amina primaria (etilamina / etanamina) y amida (etanamida / acetamida).',0,1,'Nivel Básico','Grupo funcional amida / amina','QUI6-N1-07',''),
('6ab4ca9e-2348-4a03-b05c-dfc68de75fae','quimica',6,'Espontaneidad según temperatura','Un proceso tiene ΔH° = +40 kJ/mol y ΔS° = +100 J/(mol*K) (+0,100 kJ/(mol*K)). Determinar a partir de qué temperatura es espontáneo.','Datos: ΔH° = +40 kJ/mol, ΔS° = +0,100 kJ/(mol*K).
Condición: ΔG° < 0 -> ΔH° - T * ΔS° < 0 -> T > ΔH° / ΔS° (con ΔS° > 0).
ΔH° / ΔS° = 40 / 0,100 = 400 K.
Es espontáneo para temperaturas T > 400 K.
Resultado: T > 400 K.',0,2,'Nivel Intermedio','Espontaneidad según temperatura','QUI6-N2-08',''),
('d52e027e-b8db-4d81-85f9-03b5557cd9ba','quimica',6,'Cociente de reacción (Qc) y sentido del equilibrio','En 2 SO2(g) + O2(g) <=> 2 SO3(g) (Kc = 4,0), en cierto instante [SO2] = 1,0 M, [O2] = 1,0 M y [SO3] = 4,0 M. Calcular Qc e indicar el sentido del desplazamiento.','Datos: Kc = 4,0; [SO2] = 1,0 M, [O2] = 1,0 M, [SO3] = 4,0 M.
Fórmula: Qc = [SO3]^2 / ([SO2]^2 * [O2]).
Qc = (4,0)^2 / ((1,0)^2 * 1,0) = 16,0 / 1,0 = 16,0.
Como Qc > Kc (16,0 > 4,0), el sistema evoluciona hacia la izquierda (hacia los reactivos).
Resultado: Qc = 16,0; desplaza hacia la izquierda.',0,2,'Nivel Intermedio','Cociente de reacción (Qc) y sentido del equilibrio','QUI6-N2-09',''),
('1e0907a6-056c-472f-9069-ba7c65f4e344','quimica',6,'Ecuación de Henderson-Hasselbalch (buffer)','Calcular el pH de una disolución amortiguadora con [CH3COOH] = 0,20 M (pKa ≈ 4,76) y [CH3COONa] = 0,20 M.','Datos: [HA] = 0,20 M, [A-] = 0,20 M, pKa ≈ 4,76.
Fórmula: pH = pKa + log10([A-] / [HA]).
pH = 4,76 + log10(0,20 / 0,20) = 4,76 + log10(1).
Como log10(1) = 0, pH = 4,76.
Resultado: pH = 4,76.',0,2,'Nivel Intermedio','Ecuación de Henderson-Hasselbalch (buffer)','QUI6-N2-10',''),
('aa331ba3-3ec5-4fb4-8965-ede453c87526','quimica',6,'Solubilidad molar a partir de Kps','Calcular la solubilidad molar s del Mg(OH)2 a 25 °C sabiendo que Kps ≈ 1,8 * 10^-11.','Datos: Mg(OH)2(s) <=> Mg^2+(ac) + 2 OH-(ac); Kps ≈ 1,8 * 10^-11.
Expresión: [Mg^2+] = s, [OH-] = 2s -> Kps = s * (2s)^2 = 4s^3.
4s^3 = 1,8 * 10^-11.
s^3 = (1,8 * 10^-11) / 4 = 4,5 * 10^-12 -> s = cbrt(4,5 * 10^-12) ≈ 1,65 * 10^-4 mol/L.
Resultado: ≈ 1,65 * 10^-4 mol/L.',0,2,'Nivel Intermedio','Solubilidad molar a partir de Kps','QUI6-N2-11',''),
('06ca586b-68a2-47fd-a672-e2b01592b63a','quimica',6,'Cinética de primer orden (fracción restante)','Una reacción de primer orden tiene vida media t_1/2 = 20 min. Hallar el número de ciclos y la fracción restante tras t = 60 min.','Datos: t_1/2 = 20 min, t = 60 min.
Fórmulas: n = t / t_1/2 y fracción restante = (1/2)^n.
n = 60 / 20 = 3 ciclos.
Fracción restante: (1/2)^3 = 1/8 (o 12,5%).
Resultado: 3 ciclos; fracción restante 1/8 (12,5%).',0,2,'Nivel Intermedio','Cinética de primer orden (fracción restante)','QUI6-N2-12',''),
('9bc9712f-ccfc-4c52-8099-2ecfdb0b1677','quimica',6,'Relación entre ΔG° y Keq','Calcular ΔG° (en J/mol y kJ/mol) a T = 298 K para una reacción con Keq = 1,0 * 10^2 = 100 (R ≈ 8,314 J/(mol*K)).','Datos: T = 298 K, Keq = 100, R ≈ 8,314 J/(mol*K).
Fórmula: ΔG° = -R * T * ln(Keq).
-R * T = -(8,314) * (298) ≈ -2477,6 J/mol; ln(100) ≈ 4,6052.
ΔG° ≈ -2477,6 * 4,6052 ≈ -11 410 J/mol ≈ -11,41 kJ/mol.
Resultado: ≈ -11 410 J/mol (-11,41 kJ/mol).',0,2,'Nivel Intermedio','Relación entre ΔG° y Keq','QUI6-N2-13',''),
('38621202-9d0f-42ff-9e21-818f7728f95b','quimica',6,'Hidrólisis básica de éster (saponificación)','Indicar los productos obtenidos al hidrolizar el etanoato de metilo (CH3-COO-CH3) en medio básico (por ejemplo, NaOH).','Compuesto: etanoato de metilo (CH3-COO-CH3) en medio básico.
Reacción de saponificación: produce irreversiblemente la sal del ácido carboxílico y el alcohol.
Sal del ácido carboxílico: etanoato (o acetato) de sodio (CH3-COONa).
Alcohol: metanol (CH3OH).
Resultado: etanoato de sodio (CH3-COONa) y metanol (CH3OH).',0,2,'Nivel Intermedio','Hidrólisis básica de éster (saponificación)','QUI6-N2-14',''),
('ca469756-39a9-4dcb-ad5b-80e8d56bd797','quimica',6,'pH en sistema buffer asimétrico','Calcular el pH a 25 °C de una disolución buffer con [NH3] = 0,10 M (Kb ≈ 1,8 * 10^-5, pKb ≈ 4,74) y [NH4Cl] = 0,20 M.','Datos: [NH3] = 0,10 M, [NH4Cl] = 0,20 M, pKb ≈ 4,74 a 25 °C.
Fórmulas: pOH = pKb + log10([NH4+] / [NH3]) y pH = 14,00 - pOH.
pOH = 4,74 + log10(0,20 / 0,10) = 4,74 + log10(2) ≈ 4,74 + 0,301 = 5,04.
pH = 14,00 - 5,04 = 8,96.
Resultado: pH = 8,96.',0,3,'Nivel Avanzado','pH en sistema buffer asimétrico','QUI6-N3-15',''),
('2e2b25f7-d5a2-4551-8e22-05b2824e90f0','quimica',6,'Equilibrio gaseoso con grado de disociación','Se coloca 1,0 mol de PCl5(g) en un recipiente de 1,0 L y se disocia un 20% (α = 0,20) según PCl5(g) <=> PCl3(g) + Cl2(g). Hallar Kc.','Datos: 1,0 mol de PCl5 en 1,0 L, α = 0,20.
Concentraciones: [PCl5] = 1,0 * (1 - α), [PCl3] = 1,0 * α, [Cl2] = 1,0 * α.
[PCl5] = 0,80 M; [PCl3] = 0,20 M; [Cl2] = 0,20 M.
Kc = ([PCl3] * [Cl2]) / [PCl5] = (0,20 * 0,20) / 0,80 = 0,04 / 0,80 = 0,050 M.
Resultado: Kc = 0,050 M.',0,3,'Nivel Avanzado','Equilibrio gaseoso con grado de disociación','QUI6-N3-16',''),
('9b5b94bb-b316-4d99-9511-b8eadf4a6644','quimica',6,'Ecuación de Arrhenius (energía de activación)','Si k2 / k1 = 2,0 entre T1 = 300 K y T2 = 310 K, calcular la energía de activación Ea (R ≈ 8,314 J/(mol*K)).','Datos: k2 / k1 = 2,0, T1 = 300 K, T2 = 310 K, R ≈ 8,314 J/(mol*K).
Fórmula: ln(k2 / k1) = (Ea / R) * (1 / T1 - 1 / T2).
1 / 300 - 1 / 310 = (310 - 300) / (300 * 310) = 10 / 93 000 ≈ 1,0753 * 10^-4 K^-1.
Ea = (ln(2,0) * 8,314) / (1,0753 * 10^-4) ≈ (0,69315 * 8,314) / (1,0753 * 10^-4) ≈ 53 590 J/mol ≈ 53,6 kJ/mol.
Resultado: ≈ 53 590 J/mol (≈ 53,6 kJ/mol).',0,3,'Nivel Avanzado','Ecuación de Arrhenius (energía de activación)','QUI6-N3-17',''),
('81e2e9c5-e31f-418b-a1df-8440c31fcf3d','quimica',6,'Efecto del ion común en solubilidad','Calcular la solubilidad molar del AgCl (Kps = 1,69 * 10^-10) en una disolución 0,10 M de NaCl.','Datos: Kps(AgCl) = 1,69 * 10^-10, [Cl-] inicial = 0,10 M.
Efecto del ion común: [Cl-]total = 0,10 + s ≈ 0,10 M; [Ag+] = s.
s * (0,10) = 1,69 * 10^-10.
s = (1,69 * 10^-10) / 0,10 = 1,69 * 10^-9 mol/L (menor que 1,3 * 10^-5 mol/L en agua pura).
Resultado: 1,69 * 10^-9 mol/L.',0,3,'Nivel Avanzado','Efecto del ion común en solubilidad','QUI6-N3-18','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('dfaf76cc-2dbd-400b-8d1a-9d12c5ffb12a','quimica',6,'Segunda ley de Faraday (celdas en serie)','En dos celdas electrolíticas en serie (misma carga), se depositan 5,40 g de Ag (n_Ag = 1, M_Ag ≈ 107,87 g/mol). Hallar la masa de Cu depositada en CuSO4 (n_Cu = 2, M_Cu ≈ 63,55 g/mol).','Datos: m_Ag = 5,40 g, n_Ag = 1, M_Ag ≈ 107,87 g/mol; n_Cu = 2, M_Cu ≈ 63,55 g/mol.
Fórmula: m_Cu / m_Ag = (M_Cu / n_Cu) / (M_Ag / n_Ag).
Masas equivalentes: Cu -> 63,55 / 2 = 31,775 g/eq; Ag -> 107,87 / 1 = 107,87 g/eq.
m_Cu = 5,40 * (31,775 / 107,87) ≈ 1,59 g.
Resultado: ≈ 1,59 g.',0,3,'Nivel Avanzado','Segunda ley de Faraday (celdas en serie)','QUI6-N3-19',''),
('09de3a1c-dd24-4960-802b-7ce18349cc69','quimica',6,'Relación entre ΔG° y E°_celda','Calcular ΔG° (en J y kJ) para una celda con E°_celda = +1,10 V y n = 2 mol de electrones transferidos (F ≈ 96 500 C/mol).','Datos: E°_celda = +1,10 V, n = 2 mol, F ≈ 96 500 C/mol.
Fórmula: ΔG° = -n * F * E°_celda.
En julios: -(2) * (96 500) * (1,10) = -212 300 J.
En kilojulios: ΔG° = -212,3 kJ.
Resultado: -212 300 J (-212,3 kJ).',0,3,'Nivel Avanzado','Relación entre ΔG° y E°_celda','QUI6-N3-20',''),
('7561c89b-4ec5-4d6e-a752-1d7488777344','fisica',3,'Conversión de rapidez','Convertir 54 km/h a m/s.','Datos: v = 54 km/h; 1 km = 1000 m; 1 h = 3600 s.
Fórmula / factor: multiplicar por 1000/3600 (equivalente a dividir entre 3,6).
v = 54 * (1000 m / 3600 s)
Simplificamos 1000/3600 = 10/36 = 5/18 v = 54 * (5/18) = 3 * 5 = 15 m/s.
Resultado: 15 m/s.',0,1,'Nivel Básico','Conversión de rapidez','FIS3-N1-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/7561c89b-4ec5-4d6e-a752-1d7488777344.jpeg?v=1797069818391'),
('3cfdd92f-e47d-4a72-90b3-ce8aae2cb149','fisica',3,'Notación científica y conversión de longitud','Expresar 384 000 km en metros y en notación científica.','Datos: distancia = 384 000 km; 1 km = 10^3 m = 1000 m.
Pasamos a metros: 384 000 * 1000 = 384 000 000 m.
Notación científica (a * 10^n con 1 <= a < 10): movemos la coma 8 lugares a la izquierda hasta 3,84.
Resultado: 384 000 000 m = 3,84 * 10^8 m.',0,1,'Nivel Básico','Notación científica y conversión de longitud','FIS3-N1-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/3cfdd92f-e47d-4a72-90b3-ce8aae2cb149.jpeg?v=1797069881316'),
('8327ccfc-5c44-4a35-8ff6-dcab295d7e8d','fisica',3,'Movimiento Rectilíneo Uniforme (MRU)','Calcular el tiempo en MRU para recorrer 120 km a una rapidez constante de 60 km/h.','Datos: x = 120 km, v = 60 km/h (unidades ya compatibles en km y h).
Fórmula: t = x / v.
Sustitución y cálculo: t = 120 km / 60 km/h = 2 h.
Resultado: 2 h.',0,1,'Nivel Básico','Movimiento Rectilíneo Uniforme (MRU)','FIS3-N1-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/8327ccfc-5c44-4a35-8ff6-dcab295d7e8d.jpeg?v=1797070000168'),
('e0af96b0-0598-449f-9cd6-8d3d37dc6258','matematicas',1,'Expresiones Decimales','Convierte la fracción 7/4 a expresión decimal y calcula cuánto falta para llegar a 2,5.','Unidad 5: Expresiones Decimales.
Dividimos 7 entre 4: 7 / 4 = 1,75 (decimal exacto).
Restamos: 2,50 - 1,75 = 0,75.
Resultado final: 7/4 = 1,75 y faltan 0,75 para llegar a 2,5.',2,2,'Nivel 2: Expresiones Decimales','Segundo Momento Pedagógico: Números Racionales (Q) y Proporcionalidad','P2-U5-01',''),
('2aff6cc0-3eee-401c-80db-ed057b209357','fisica',3,'Aceleración media','Calcular la aceleración media de un móvil que parte del reposo y alcanza 20 m/s en 5 s.','Datos: v0 = 0 m/s, vf = 20 m/s, t = 5 s.
Fórmula: a = (vf - v0) / t.
vf - v0 = 20 m/s - 0 m/s = 20 m/s.
a = 20 m/s / 5 s = 4 m/s^2.
Resultado: 4 m/s^2.',0,1,'Nivel Básico','Aceleración media','FIS3-N1-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/2aff6cc0-3eee-401c-80db-ed057b209357.jpeg?v=1797070064184'),
('f6e61c5b-ccad-469d-81ae-154d280de8de','matematicas',2,'Valor numérico con fracciones','Evalúa 4x - 2y para x = 1/2 e y = 3/4.','4(1/2) - 2(3/4) = 2 - 6/4 = 2 - 3/2.
Restamos: 4/2 - 3/2 = 1/2.
Resultado final: 1/2.',2,4,'Nivel 4: Valor numérico con fracciones','4. Expresiones Algebraicas y Monomios','U2-04-07',''),
('12949ca2-cff4-4ccd-b0f6-5f13b959c9fe','fisica',3,'Movimiento Rectilíneo Uniformemente Variado (MRUV)','Calcular el desplazamiento en MRUV con rapidez inicial v0 = 12 m/s, aceleración a = 3 m/s^2 y tiempo t = 6 s.','Datos: v0 = 12 m/s, a = 3 m/s^2, t = 6 s.
Fórmula: x = v0 * t + (1/2) * a * t^2.
v0 * t = 12 * 6 = 72 m.
(1/2) * a * t^2 = 0,5 * 3 * (6^2) = 1,5 * 36 = 54 m.
x = 72 + 54 = 126 m.
Resultado: 126 m.',0,2,'Nivel Intermedio','Movimiento Rectilíneo Uniformemente Variado (MRUV)','FIS3-N2-08','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/12949ca2-cff4-4ccd-b0f6-5f13b959c9fe.jpeg?v=1797070146716'),
('c03776ff-8d5c-4a7a-abb7-3f5af25265fa','fisica',3,'Frenado en MRUV','Calcular el tiempo de frenado de un móvil con rapidez inicial v0 = 25 m/s que se detiene (vf = 0 m/s) con desaceleración a = -5 m/s^2.','Datos: v0 = 25 m/s, vf = 0 m/s, a = -5 m/s^2.
Fórmula: t = (vf - v0) / a.
vf - v0 = 0 - 25 = -25 m/s.
t = (-25) / (-5) = 5 s.
Resultado: 5 s.',0,2,'Nivel Intermedio','Frenado en MRUV','FIS3-N2-09','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/c03776ff-8d5c-4a7a-abb7-3f5af25265fa.jpeg?v=1797070205609'),
('1cf0ecad-1076-49a6-ab11-a786c2b9494b','fisica',3,'Caída libre (rapidez final)','Calcular la rapidez final de un cuerpo soltado desde el reposo (v0 = 0 m/s) tras caer una altura h = 45 m con g = 9,8 m/s^2.','Datos: v0 = 0 m/s, h = 45 m, g = 9,8 m/s^2.
Fórmula: vf = sqrt(2 * g * h).
2 * 9,8 * 45 = 19,6 * 45 = 882 m^2/s^2.
vf = sqrt(882) ≈ 29,7 m/s.
Resultado: ≈ 29,7 m/s.',0,2,'Nivel Intermedio','Caída libre (rapidez final)','FIS3-N2-11','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/1cf0ecad-1076-49a6-ab11-a786c2b9494b.jpeg?v=1797070347943'),
('2c2e6e5b-6968-4802-bba8-365300c9d8dd','fisica',3,'Trabajo mecánico y potencia','Calcular el trabajo mecánico y la potencia al elevar una carga de 500 kg una altura de 6 m en 15 s a rapidez constante (g = 9,8 m/s^2).','Datos: m = 500 kg, h = 6 m, t = 15 s, g = 9,8 m/s^2.
Fórmulas: P = m * g, W = P * h, Potencia = W / t.
P = 500 * 9,8 = 4900 N.
W = 4900 N * 6 m = 29 400 J.
Potencia = 29 400 J / 15 s = 1960 W.
Resultado: W = 29 400 J; Potencia = 1960 W.',0,2,'Nivel Intermedio','Trabajo mecánico y potencia','FIS3-N2-14','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/2c2e6e5b-6968-4802-bba8-365300c9d8dd.jpeg?v=1797070514228'),
('01850e04-c3b6-481f-8cb0-00d65bc076b2','fisica',3,'Peso de un cuerpo','Calcular el peso de un cuerpo de 30 kg de masa considerando g = 9,8 m/s^2.','Datos: m = 30 kg, g = 9,8 m/s^2.
Fórmula: P = m * g.
Sustitución y cálculo: P = 30 kg * 9,8 m/s^2 = 294 N (recordando que kg*m/s^2 = N).
Resultado: 294 N.',0,1,'Nivel Básico','Peso de un cuerpo','FIS3-N1-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/01850e04-c3b6-481f-8cb0-00d65bc076b2.jpeg?v=1797098254700'),
('b3a7d6bf-4308-4dbc-9bc9-c437631ff9a5','fisica',3,'Energía potencial gravitatoria','Calcular la energía potencial gravitatoria de una masa de 1,5 kg a una altura de 2 m (g = 9,8 m/s^2).','Datos: m = 1,5 kg, h = 2 m, g = 9,8 m/s^2.
Fórmula: Ep = m * g * h.
Multiplicamos primero 1,5 * 2 = 3.
Ep = 3 * 9,8 = 29,4 J (recordando que N*m = J).
Resultado: 29,4 J.',0,1,'Nivel Básico','Energía potencial gravitatoria','FIS3-N1-07','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/b3a7d6bf-4308-4dbc-9bc9-c437631ff9a5.jpeg?v=1797098331710'),
('fbb02c3c-99b9-4555-891f-2a170eeb8a5b','quimica',3,'Partículas subatómicas','Determinar el número de protones, electrones y neutrones de un átomo neutro de carbono-12 (Z = 6, A = 12).','Datos: carbono-12 neutro, Z = 6, A = 12.
Relaciones: p+ = Z; en átomo neutro e- = Z; n0 = A - Z.
Protones (p+): 6.
Electrones (e-): 6.
Neutrones (n0): 12 - 6 = 6.
Resultado: 6 protones, 6 electrones y 6 neutrones.',0,1,'Nivel Básico','Partículas subatómicas','QUI3-N1-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/fbb02c3c-99b9-4555-891f-2a170eeb8a5b.jpeg?v=1797098487508'),
('f4b186e6-f7fd-4ef5-a80a-6239f17e93b4','quimica',3,'Configuración electrónica','Escribir la configuración electrónica del sodio (Z = 11) en estado neutro e indicar niveles ocupados y electrones de valencia.','Datos: sodio con Z = 11 (11 electrones en estado neutro).
Principio de Aufbau: llenado en orden creciente de energía (1s, 2s, 2p, 3s...).
Configuración: 1s^2 2s^2 2p^6 3s^1 (2 + 2 + 6 + 1 = 11).
Ocupa 3 niveles de energía y tiene 1 electrón de valencia en 3s^1.
Resultado: 1s^2 2s^2 2p^6 3s^1 (3 niveles, 1 e- de valencia).',0,1,'Nivel Básico','Configuración electrónica','QUI3-N1-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/f4b186e6-f7fd-4ef5-a80a-6239f17e93b4.jpeg?v=1797098739920'),
('97134fee-1f6d-48db-be48-8160210e73b7','quimica',3,'Nomenclatura de óxido ácido (anhídrido)','Formular y nombrar el compuesto formado por azufre con valencia +4 y oxígeno (O^-2).','Datos: azufre con valencia +4 y oxígeno con estado -2.
Intercambiamos y simplificamos (S2O4) -> SO2.
Nombre: dióxido de azufre (sistemática) o anhídrido sulfuroso (tradicional).
Resultado: SO2 (dióxido de azufre / anhídrido sulfuroso).',0,1,'Nivel Básico','Nomenclatura de óxido ácido (anhídrido)','QUI3-N1-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/97134fee-1f6d-48db-be48-8160210e73b7.jpeg?v=1797099496220'),
('b266592a-bc9f-43bb-9099-8aafaffcbedc','quimica',3,'Balanceo por tanteo','Balancear por tanteo la ecuación química: H2 + O2 -> H2O.','Datos: H2 + O2 -> H2O.
Colocamos coeficiente 2 en H2O para igualar oxígenos: H2 + O2 -> 2 H2O.
Colocamos coeficiente 2 en H2 para igualar hidrógenos: 2 H2 + O2 -> 2 H2O (4 H y 2 O en cada lado).
Resultado: 2 H2 + O2 -> 2 H2O.',0,1,'Nivel Básico','Balanceo por tanteo','QUI3-N1-07','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/b266592a-bc9f-43bb-9099-8aafaffcbedc.jpeg?v=1797099912155'),
('ee55e49e-2bf1-4035-a0b9-7e074080b7a6','quimica',3,'Nomenclatura de hidróxido','Escribir la fórmula y el nombre tradicional del hidróxido formado por Al^3+ y OH^-.','Datos: catión Al^3+ y grupo hidroxilo OH^-.
Para equilibrar +3 se requieren tres grupos OH^-: Al(OH)3.
Nombre tradicional: hidróxido de aluminio.
Resultado: Al(OH)3 (hidróxido de aluminio).',0,2,'Nivel Intermedio','Nomenclatura de hidróxido','QUI3-N2-09','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/ee55e49e-2bf1-4035-a0b9-7e074080b7a6.jpeg?v=1797100161286'),
('920204eb-34c1-4b70-b69e-4d2744788620','quimica',3,'Moles a número de partículas','Calcular el número de moléculas en 0,5 mol de CO2 (NA ≈ 6,022 * 10^23 mol^-1).','Datos: n = 0,5 mol de CO2, NA ≈ 6,022 * 10^23 mol^-1.
Fórmula: N = n * NA.
Sustitución y cálculo: N = 0,5 * 6,022 * 10^23 = 3,011 * 10^23 moléculas.
Resultado: 3,011 * 10^23 moléculas.',0,2,'Nivel Intermedio','Moles a número de partículas','QUI3-N2-11','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/920204eb-34c1-4b70-b69e-4d2744788620.jpeg?v=1797100888418'),
('d8fbf7a5-8547-456c-b782-7c9039da350e','quimica',3,'Balanceo de combustión completa','Balancear la ecuación de combustión completa: C3H8 + O2 -> CO2 + H2O.','Datos: C3H8 + O2 -> CO2 + H2O.
Orden: balancear C, luego H y finalmente O.
C y H: C3H8 + O2 -> 3 CO2 + 4 H2O.
Oxígenos a la derecha: 3 * 2 + 4 * 1 = 10 O -> 5 O2 a la izquierda.
Ecuación balanceada: C3H8 + 5 O2 -> 3 CO2 + 4 H2O.
Resultado: C3H8 + 5 O2 -> 3 CO2 + 4 H2O.',0,2,'Nivel Intermedio','Balanceo de combustión completa','QUI3-N2-14','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/d8fbf7a5-8547-456c-b782-7c9039da350e.jpeg?v=1797101626076'),
('d5906b99-1039-41a7-a41b-4b46114d4d18','quimica',3,'Dilución de disoluciones','Calcular el volumen inicial necesario de una disolución 6,0 M para preparar 250 mL de disolución 1,5 M.','Datos: C1 = 6,0 M, C2 = 1,5 M, V2 = 250 mL.
Fórmula: C1 * V1 = C2 * V2.
6,0 * V1 = 1,5 * 250 -> V1 = 375 / 6,0 = 62,5 mL.
Resultado: 62,5 mL.',0,3,'Nivel Avanzado','Dilución de disoluciones','QUI3-N3-20','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/d5906b99-1039-41a7-a41b-4b46114d4d18.jpeg?v=1797101707597'),
('f6802b30-2e25-4acd-8cc0-615d4a1bd4c5','quimica',3,'Reactivo limitante','Si reaccionan 4 mol de H2 con 3 mol de O2 según 2 H2 + O2 -> 2 H2O, identificar el reactivo limitante y los moles de H2O formados.','Datos: 4 mol H2 y 3 mol O2 en 2 H2 + O2 -> 2 H2O.
4 mol H2 requieren 2 mol O2; sobra 1 mol O2, por lo que el reactivo limitante es H2.
H2O formada: 4 mol H2 * (2 mol H2O / 2 mol H2) = 4 mol H2O.
Resultado: reactivo limitante H2; se forman 4 mol de H2O.',0,3,'Nivel Avanzado','Reactivo limitante','QUI3-N3-19','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/f6802b30-2e25-4acd-8cc0-615d4a1bd4c5.jpeg?v=1797101772056'),
('206a23d1-7498-433b-8a86-02ef8b21c25d','quimica',3,'Molaridad de una disolución','Calcular la molaridad de una disolución que contiene 8 g de NaOH (M ≈ 40 g/mol) en 500 mL de disolución.','Datos: m = 8 g de NaOH, M(NaOH) ≈ 40 g/mol, V = 500 mL = 0,5 L.
Fórmulas: n = m / M y Molaridad = n / V_L.
n = 8 g / 40 g/mol = 0,2 mol.
Molaridad = 0,2 mol / 0,5 L = 0,4 mol/L (0,4 M).
Resultado: 0,4 mol/L (0,4 M).',0,3,'Nivel Avanzado','Molaridad de una disolución','QUI3-N3-16','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/206a23d1-7498-433b-8a86-02ef8b21c25d.jpeg?v=1797102457959'),
('d5673d64-757d-4e80-a757-352c438d429e','fisica',3,'Dinámica con fuerza de roce','Un trineo de 20 kg parte del reposo bajo una fuerza de 90 N con fuerza de roce de 24 N. Calcular la distancia recorrida en 4 s.','Datos: m = 20 kg, F = 90 N, fr = 24 N, v0 = 0, t = 4 s.
Fórmulas: F_neta = F - fr, a = F_neta / m, x = (1/2) * a * t^2.
F_neta = 90 N - 24 N = 66 N.
a = 66 N / 20 kg = 3,3 m/s^2.
x = 0,5 * 3,3 * (4^2) = 0,5 * 3,3 * 16 = 26,4 m.
Resultado: 26,4 m.',0,3,'Nivel Avanzado','Dinámica con fuerza de roce','FIS3-N3-18','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/d5673d64-757d-4e80-a757-352c438d429e.jpeg?v=1797102629116'),
('6d55b1b4-7c28-4945-a21b-df228255ee79','matematicas',3,'Inecuación lineal sencilla','Resuelve en ℝ: 2x + 5 > 13 y expresa su conjunto solución.','Restamos 5: 2x > 8.
Dividimos entre 2: x > 4.
Resultado final: x > 4; intervalo (4, +∞).',1,1,'Nivel 1: Inecuación lineal sencilla','3. Ecuaciones e Inecuaciones Lineales en ℝ','U3-03-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/6d55b1b4-7c28-4945-a21b-df228255ee79.jpeg?v=1797258867630'),
('8263b593-791f-4378-993d-5912ede38015','fisica',3,'Plano inclinado sin roce','Un bloque de 5 kg parte del reposo desde lo alto de un plano inclinado de 10 m de largo y 30° de inclinación sin roce. Calcular su aceleración y rapidez final (g = 9,8 m/s^2).','Datos: m = 5 kg, θ = 30°, x = 10 m, v0 = 0, g = 9,8 m/s^2.
Fórmulas: a = g * sin(θ), vf = sqrt(2 * a * x).
a = 9,8 * sin(30°) = 9,8 * 0,5 = 4,9 m/s^2.
vf = sqrt(2 * 4,9 * 10) = sqrt(98) ≈ 9,9 m/s.
Resultado: a = 4,9 m/s^2; vf ≈ 9,9 m/s.',0,3,'Nivel Avanzado','Plano inclinado sin roce','FIS3-N3-19','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/8263b593-791f-4378-993d-5912ede38015.jpeg?v=1797103245265'),
('63fe4854-f0d1-4fff-8e0c-1e4463f20fad','matematicas',3,'Productos notables y simplificación algebraica inicial','(2x + 5)^2','Tema: Productos notables y simplificación algebraica inicial (3.er Año · Matemática · Nivel 1).
Regla general: El cuadrado de una suma es igual al cuadrado del primer término, más el doble producto del primero por el segundo, más el cuadrado del segundo término: $(a + b)^2 = a^2 + 2ab + b^2$.
Desarrollo paso a paso para $(2x + 5)^2$: Paso 1: identifica $a = 2x$ y $b = 5$.
Paso 2: sustituye en la fórmula: $(2x)^2 + 2(2x)(5) + (5)^2$.
Paso 3: desarrolla potencias y productos: $4x^2 + 20x + 25$.
Resultado final: $4x^2 + 20x + 25$.',0,1,'Nivel 1: Productos notables y simplificación algebraica inicial','Cuadrado de una suma','G3-N1-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/63fe4854-f0d1-4fff-8e0c-1e4463f20fad.jpeg?v=1797106665900'),
('45e0bc1b-e97b-444a-94d5-f741912c0e21','matematicas',3,'Productos notables y simplificación algebraica inicial','(3a - 4b)^2','Tema: Productos notables y simplificación algebraica inicial (3.er Año · Matemática · Nivel 1).
Regla general: El cuadrado de una diferencia es igual al cuadrado del primer término, menos el doble producto del primero por el segundo, más el cuadrado del segundo término: $(a - b)^2 = a^2 - 2ab + b^2$.
Desarrollo paso a paso para $(3a - 4b)^2$: Paso 1: identifica $a = 3a$ y $b = 4b$.
Paso 2: sustituye: $(3a)^2 - 2(3a)(4b) + (4b)^2$.
Paso 3: desarrolla: $9a^2 - 24ab + 16b^2$.
Resultado final: $9a^2 - 24ab + 16b^2$.',0,1,'Nivel 1: Productos notables y simplificación algebraica inicial','Cuadrado de una diferencia','G3-N1-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/45e0bc1b-e97b-444a-94d5-f741912c0e21.jpeg?v=1797106748015'),
('3c36c785-41e7-4271-8768-e506b0cf3c55','matematicas',3,'Productos notables y simplificación algebraica inicial','(5m + 2n)(5m - 2n)','Tema: Productos notables y simplificación algebraica inicial (3.er Año · Matemática · Nivel 1).
Regla general: El producto de la suma por la diferencia de dos términos conjugados es igual al cuadrado del primer término menos el cuadrado del segundo: $(a + b)(a - b) = a^2 - b^2$.
Desarrollo paso a paso para $(5m + 2n)(5m - 2n)$: Paso 1: eleva al cuadrado el primer término menos el cuadrado del segundo: $(5m)^2 - (2n)^2$.
Resultado final: $25m^2 - 4n^2$.',0,1,'Nivel 1: Productos notables y simplificación algebraica inicial','Producto de binomios conjugados','G3-N1-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/3c36c785-41e7-4271-8768-e506b0cf3c55.jpeg?v=1797106849722'),
('ff475cf2-6f3e-43bc-b0f0-0898ed009b06','matematicas',3,'Productos notables y simplificación algebraica inicial','(6x^2y - 9xy^2) / (3xy)','Tema: Productos notables y simplificación algebraica inicial (3.er Año · Matemática · Nivel 1).
Regla general: Se divide cada término del numerador entre el monomio denominador y se restan los exponentes de bases iguales: $\frac{x^m}{x^n} = x^{m-n}$.
Desarrollo paso a paso para $\frac{6x^2y - 9xy^2}{3xy}$: - Paso 1: divide cada término del numerador entre el denominador y resta exponentes ($\frac{x^m}{x^n} = x^{m-n}$): $\frac{6x^2y}{3xy} = 2x^{2-1}y^{1-1} = 2x$
$\frac{-9xy^2}{3xy} = -3x^{1-1}y^{2-1} = -3y$
Resultado final: $2x - 3y$.',0,1,'Nivel 1: Productos notables y simplificación algebraica inicial','División de polinomio entre monomio','G3-N1-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/ff475cf2-6f3e-43bc-b0f0-0898ed009b06.jpeg?v=1797107111167'),
('0c4f81a8-a550-4d74-b710-a5707a8d5356','matematicas',3,'Factorización básica y trinomios','16x^2 - 25y^2','Tema: Factorización básica y trinomios (3.er Año · Matemática · Nivel 2).
Regla general: Una diferencia de cuadrados se factoriza como el producto de la suma por la diferencia de las raíces cuadradas de ambos términos.
Desarrollo paso a paso para $16x^2 - 25y^2$: Paso 1: extrae la raíz cuadrada exacta de cada término: $\sqrt{16x^2} = 4x$ y $\sqrt{25y^2} = 5y$.
Paso 2: escribe el producto de la suma por la diferencia de esas raíces.
Resultado final: $(4x + 5y)(4x - 5y)$.',0,2,'Nivel 2: Factorización básica y trinomios','Diferencia de cuadrados','G3-N2-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/0c4f81a8-a550-4d74-b710-a5707a8d5356.jpeg?v=1797110835002'),
('dfde0e38-3fe8-4b05-a9c3-9ea8e6dee55e','matematicas',1,'Razones, Proporciones y Porcentajes','Un cuaderno cuesta 80 y tiene un 15 % de descuento. ¿Cuál es el monto del descuento y cuánto se paga finalmente?','Unidad 6: Razones, Proporciones y Porcentajes.
Calculamos el 15 % de 80: 80 * 0,15 = 12.
Restamos el descuento: 80 - 12 = 68.
Resultado final: el descuento es de 12 y el precio final es de 68.',2,3,'Nivel 3: Razones, Proporciones y Porcentajes','Segundo Momento Pedagógico: Números Racionales (Q) y Proporcionalidad','P2-U6-01',''),
('782ec264-7e53-472f-9b71-c687b94f0eb5','matematicas',3,'Factorización básica y trinomios','x^2 + 5x - 14','Tema: Factorización básica y trinomios (3.er Año · Matemática · Nivel 2).
Regla general: Se abren dos factores con $x$ y se buscan dos números cuyo producto sea $c$ y cuya suma algebraica sea $b$.
Desarrollo paso a paso para $x^2 + 5x - 14$: Paso 1: abre dos paréntesis con $x$ al inicio: $(x)(x)$.
Paso 2: busca dos números que multiplicados den $-14$ y sumados/restados den $+5$: son $+7$ y $-2$ porque $(+7)(-2) = -14$ y $7 - 2 = +5$.
Resultado final: $(x + 7)(x - 2)$.',0,2,'Nivel 2: Factorización básica y trinomios','Trinomio de la forma x^2 + bx + c','G3-N2-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/782ec264-7e53-472f-9b71-c687b94f0eb5.jpeg?v=1797110977359'),
('5b8fc23b-1580-4c19-81b0-0d84bc2e23b8','matematicas',1,'Nociones Fundamentales de Geometría','Dos ángulos son complementarios. Si uno mide 37° 20'', ¿cuánto mide el otro ángulo?','Unidad 7: Nociones Fundamentales de Geometría.
Dos ángulos complementarios suman 90° (que equivale a 89° 60'').
Restamos: 89° 60'' - 37° 20'' = 52° 40''.
Resultado final: el otro ángulo mide 52° 40''.',3,1,'Nivel 1: Nociones Fundamentales de Geometría','Tercer Momento Pedagógico: Geometría, Medición y Estadística','P3-U7-01',''),
('b4b4eb60-a865-4b21-84a2-6d18ec74b905','matematicas',1,'Polígonos, Triángulos y Circunferencia','En un triángulo, dos ángulos interiores miden 65° y 48°. ¿Cuánto mide el tercer ángulo interior?','Unidad 8: Polígonos, Triángulos y Circunferencia.
La suma de los ángulos interiores de un triángulo es 180°.
Sumamos los ángulos conocidos: 65° + 48° = 113°.
Restamos a 180°: 180° - 113° = 67°.
Resultado final: el tercer ángulo mide 67°.',3,2,'Nivel 2: Polígonos, Triángulos y Circunferencia','Tercer Momento Pedagógico: Geometría, Medición y Estadística','P3-U8-01',''),
('16a1165b-34c9-474a-ab2c-a13e87d678e8','matematicas',1,'Sistema Métrico, Perímetro, Área y Volumen','Calcula el área de un terreno rectangular de 14 m de largo por 9 m de ancho y expresa una valla perimetral completa alrededor.','Unidad 9: Sistema Métrico, Perímetro, Área y Volumen.
Área del rectángulo: A = largo * ancho = 14 m * 9 m = 126 m^2.
Perímetro: P = 2 * (14 m + 9 m) = 2 * 23 m = 46 m.
Resultado final: el área es 126 m^2 y el perímetro es 46 m.',3,2,'Nivel 2: Sistema Métrico, Perímetro, Área y Volumen','Tercer Momento Pedagógico: Geometría, Medición y Estadística','P3-U9-01',''),
('f157401c-efa3-4aef-b806-42fe24f0eb51','matematicas',1,'Introducción a la Estadística y Probabilidad','Las calificaciones de 5 estudiantes en una prueba corta fueron: 12, 16, 14, 18 y 15. Calcula la media aritmética (promedio).','Unidad 10: Introducción a la Estadística y Probabilidad.
Sumamos los datos: 12 + 16 + 14 + 18 + 15 = 75.
Dividimos entre el número de datos (5): 75 / 5 = 15.
Resultado final: la media aritmética es 15.',3,3,'Nivel 3: Introducción a la Estadística y Probabilidad','Tercer Momento Pedagógico: Geometría, Medición y Estadística','P3-U10-01',''),
('c7a34cd5-76da-48e1-9ce7-272cad7c97dc','matematicas',1,'Problemas con fracciones (mediciones y recetas)','Una receta pide 1 3/4 kg de harina para preparar 2 tortas iguales. ¿Cuánta harina se necesita para 1 torta y cuánta para 5 tortas?','Convertimos 1 3/4 = 7/4 kg.
2. Para 1 torta dividimos entre 2: (7/4) ÷ 2 = (7/4) × (1/2) = 7/8 kg.
3. Para 5 tortas multiplicamos por 5: (7/8) × 5 = 35/8 kg = 4 3/8 kg.
Resultado final: 1 torta requiere 7/8 kg y 5 tortas requieren 35/8 kg (4 3/8 kg).',2,5,'Nivel 5: Problemas con fracciones (mediciones y recetas)','4. Conjunto de los Números Racionales (ℚ)','NUM-Q-08',''),
('7423a305-c3c3-4756-b7ea-f4cca4b9248c','matematicas',1,'Problemas con fracciones (partición de terrenos)','Un terreno de 15/2 hectáreas destina 1/3 a yuca y 2/5 a hortalizas. ¿Qué fracción queda disponible y cuántas hectáreas representa?','Fracción ocupada: 1/3 + 2/5 = 5/15 + 6/15 = 11/15.
Fracción disponible: 15/15 - 11/15 = 4/15.
Hectáreas disponibles: (4/15) × (15/2) = 4/2 = 2 hectáreas.
Resultado final: Quedan disponibles 4/15 del terreno, equivalentes a 2 hectáreas.',2,5,'Nivel 5: Problemas con fracciones (partición de terrenos)','4. Conjunto de los Números Racionales (ℚ)','NUM-Q-09',''),
('6c060967-3214-4d35-a015-6ca09f513c0a','matematicas',1,'Problemas con fracciones (distribución de recursos)','Un tanque de 240 litros está lleno hasta sus 3/4 partes. Si en el primer día se consumen 2/5 del agua que contiene, ¿cuántos litros quedan?','Litros iniciales: (3/4) × 240 = 180 litros.
Litros consumidos: (2/5) × 180 = 72 litros.
Litros restantes: 180 - 72 = 108 litros.
Resultado final: Quedan 108 litros en el tanque.',2,6,'Nivel 6: Problemas con fracciones (distribución de recursos)','4. Conjunto de los Números Racionales (ℚ)','NUM-Q-10',''),
('a993dcbd-6645-42e0-a6b8-8ff01249e30b','matematicas',1,'Conversión de fracción a decimal y clasificación','Convierte a expresión decimal y clasifica (exacto, periódico puro o periódico mixto): 7/20, 5/6 y 4/11.','7 ÷ 20 = 0,35 -> decimal exacto.
5 ÷ 6 = 0,8333... = 0,83̂ (período en 3) -> decimal periódico mixto (anteperíodo 8, período 3).
4 ÷ 11 = 0,3636... = 0,36̂ (período en 36) -> decimal periódico puro (período 36).
Resultado final: 7/20 = 0,35 (exacto); 5/6 = 0,8333... (periódico mixto); 4/11 = 0,3636... (periódico puro).',2,1,'Nivel 1: Conversión de fracción a decimal y clasificación','5. Expresiones Decimales','EXP-D-01',''),
('ebca7681-0b27-4a56-af17-341568874dde','matematicas',1,'Fracción generatriz de un decimal exacto','Halla la fracción generatriz irreducible de 1,25 y de 0,048.','1,25 = 125/100; simplificamos entre 25 -> 5/4.
0,048 = 48/1000; simplificamos entre 8 -> 6/125.
Resultado final: 1,25 = 5/4 y 0,048 = 6/125.',2,2,'Nivel 2: Fracción generatriz de un decimal exacto','5. Expresiones Decimales','EXP-D-02',''),
('85a185e4-1dfb-48c3-9332-2a259598c9dd','matematicas',1,'Fracción generatriz de un decimal periódico puro','Determina la fracción generatriz irreducible de 0,2727... (período 27) y de 2,444... (período 4).','Sea x = 0,2727... -> 100x = 27,2727...
Restamos: 99x = 27 -> x = 27/99 = 3/11.
Sea y = 2,444... -> 10y = 24,444...
Restamos: 9y = 22 -> y = 22/9.
Resultado final: 0,2727... = 3/11 y 2,444... = 22/9.',2,2,'Nivel 2: Fracción generatriz de un decimal periódico puro','5. Expresiones Decimales','EXP-D-03',''),
('928ea5cb-5172-42a4-a867-a91c9c493242','matematicas',2,'Reducción de términos semejantes puros','14ab - 23ab + 6ab','Tema: Reducción de términos semejantes puros (2.º Año · Matemática · Nivel 1).
Regla general: Para reducir términos semejantes, se suman o restan únicamente sus coeficientes numéricos y se conserva intacta la parte literal (letras con sus mismos exponentes).
Desarrollo paso a paso para $14ab - 23ab + 6ab$: Paso 1: agrupa los coeficientes: $(14 - 23 + 6)ab$.
Paso 2: suma los positivos ($14 + 6 = 20$) y resta el negativo ($20 - 23 = -3$).
Exponentes: $a$ y $b$ conservan su exponente $1$.
Resultado final: $-3ab$.',0,1,'Nivel 1: Reducción de términos semejantes puros','Reducción de términos semejantes puros','G2-N1-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/928ea5cb-5172-42a4-a867-a91c9c493242.jpeg?v=1797175957332'),
('a8e0d24a-8426-4262-a146-a7f54df54614','matematicas',2,'Polinomios con términos de distintas clases y signos de agrupación','8x^2 - 5x + 3 - 4x^2 + 9x - 7','Tema: Polinomios con términos de distintas clases y signos de agrupación (2.º Año · Matemática · Nivel 2).
Regla general: Se agrupan y reducen por separado los términos semejantes de cada clase y grado, conservando la parte literal de cada grupo.
Desarrollo paso a paso para $8x^2 - 5x + 3 - 4x^2 + 9x - 7$: Paso 1: agrupa términos semejantes por grado: $(8x^2 - 4x^2) + (-5x + 9x) + (3 - 7)$.
Paso 2: reduce cada grupo: $4x^2 + 4x - 4$.
Exponentes: los exponentes $2$ y $1$ de cada clase permanecen intactos.
Resultado final: $4x^2 + 4x - 4$.',0,2,'Nivel 2: Polinomios con términos de distintas clases y signos de agrupación','Polinomios y signos de agrupación','G2-N2-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/a8e0d24a-8426-4262-a146-a7f54df54614.jpeg?v=1797176170286'),
('9e09a3ce-1089-4235-9393-6f77116c6f05','matematicas',2,'Polinomios con términos de distintas clases y signos de agrupación','6a^2b - 4ab^2 + 2a^2b - 5ab^2 + ab^2','Tema: Polinomios con términos de distintas clases y signos de agrupación (2.º Año · Matemática · Nivel 2).
Regla general: Solo son semejantes los términos que comparten exactamente la misma parte literal y los mismos exponentes en cada variable.
Desarrollo paso a paso para $6a^2b - 4ab^2 + 2a^2b - 5ab^2 + ab^2$: Paso 1: agrupa por parte literal exacta: $(6a^2b + 2a^2b) + (-4ab^2 - 5ab^2 + 1ab^2)$.
Paso 2: opera coeficientes: $8a^2b + (-9 + 1)ab^2 = 8a^2b - 8ab^2$.
Exponentes: $a^2b$ y $ab^2$ son partes literales distintas y conservan sus exponentes.
Resultado final: $8a^2b - 8ab^2$.',0,2,'Nivel 2: Polinomios con términos de distintas clases y signos de agrupación','Polinomios y signos de agrupación','G2-N2-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/9e09a3ce-1089-4235-9393-6f77116c6f05.jpeg?v=1797176267546'),
('f5dabe05-afba-40a7-850b-c3cef06c3f4d','matematicas',2,'Polinomios con términos de distintas clases y signos de agrupación','5x - [3y - (2x - 4y) + x]','Tema: Polinomios con términos de distintas clases y signos de agrupación (2.º Año · Matemática · Nivel 2).
Regla general: Elimina signos de agrupación desde adentro hacia afuera (paréntesis -> corchetes -> llaves): si hay un signo + delante, los signos internos no cambian; si hay un signo -, todos cambian al signo opuesto.
Desarrollo paso a paso para $5x - [3y - (2x - 4y) + x]$: Paso 1: elimina el paréntesis interno (precedido de $-$): $5x - [3y - 2x + 4y + x]$.
Paso 2: reduce dentro del corchete: $5x - [-x + 7y]$.
Paso 3: elimina el corchete (precedido de $-$): $5x + x - 7y$.
Paso 4: reduce términos semejantes en $x$: $6x - 7y$.
Resultado final: $6x - 7y$.',0,2,'Nivel 2: Polinomios con términos de distintas clases y signos de agrupación','Polinomios y signos de agrupación','G2-N2-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/f5dabe05-afba-40a7-850b-c3cef06c3f4d.jpeg?v=1797176333190'),
('aea429cf-b80d-4136-94c4-eb6132ed8d87','matematicas',2,'Polinomios con términos de distintas clases y signos de agrupación','7x^2 - {2x - [x^2 - (3x + 4) - 2x^2] + 5}','Tema: Polinomios con términos de distintas clases y signos de agrupación (2.º Año · Matemática · Nivel 2).
Regla general: Resuelve desde adentro hacia afuera (paréntesis -> corchetes -> llaves) y reduce términos semejantes antes y después de suprimir cada signo.
Desarrollo paso a paso para $7x^2 - \{2x - [x^2 - (3x + 4) - 2x^2] + 5\}$: Paso 1: elimina paréntesis: $7x^2 - \{2x - [x^2 - 3x - 4 - 2x^2] + 5\}$.
Paso 2: reduce dentro del corchete: $7x^2 - \{2x - [-x^2 - 3x - 4] + 5\}$.
Paso 3: elimina corchete (precedido de $-$): $7x^2 - \{2x + x^2 + 3x + 4 + 5\}$.
Paso 4: reduce dentro de la llave: $7x^2 - \{x^2 + 5x + 9\}$.
Paso 5: elimina llave y reduce: $7x^2 - x^2 - 5x - 9 = 6x^2 - 5x - 9$.
Resultado final: $6x^2 - 5x - 9$.',0,2,'Nivel 2: Polinomios con términos de distintas clases y signos de agrupación','Polinomios y signos de agrupación','G2-N2-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/aea429cf-b80d-4136-94c4-eb6132ed8d87.jpeg?v=1797176550659'),
('c12cd1ef-8cdc-4a32-9ad5-a49862dd94a1','fisica',3,'Cálculo de aceleración media','Un auto pasa de 10 m/s a 26 m/s en 4 s. Halla su aceleración (a = (v - v₀) / t).','a = (26 - 10) / 4 = 16 / 4 = 4 m/s².
Resultado final: a = 4 m/s²',2,1,'Nivel 1: Cálculo de aceleración media','4. Movimiento Rectilíneo Uniformemente Variado (MRUV)','F3-04-01','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('b7b945a0-2e95-49dd-9af8-ab544d2bc8ec','matematicas',1,'Criterios de divisibilidad (2, 3, 5 y 10)','Evalúa si el número 4.290 es divisible por 2, 3, 5 y 10, justificando con el criterio correspondiente.','Divisibilidad por 2: Termina en cifra par (0), por lo tanto sí es divisible por 2.
Divisibilidad por 3: Sumamos sus cifras: 4 + 2 + 9 + 0 = 15. Como 15 es múltiplo de 3 (15 ÷ 3 = 5), sí es divisible por 3.
Divisibilidad por 5: Termina en 0, por lo tanto sí es divisible por 5.
Divisibilidad por 10: Termina en 0, por lo tanto sí es divisible por 10.
Resultado final: El número 4.290 es divisible por 2, 3, 5 y 10.',1,1,'Nivel 1: Criterios de divisibilidad (2, 3, 5 y 10)','2. Divisibilidad en ℕ','DIV-N-02',''),
('d1d1baca-3326-44a9-8f6a-e02704cb5a33','matematicas',2,'Suma y resta de polinomios completos','Suma 1/2a^2 - 2/3ab + b^2 con 3/2a^2 + 1/3ab - 1/2b^2','Tema: Suma y resta de polinomios completos (2.º Año · Matemática · Nivel 3).
Regla general: Se agrupan términos semejantes y se operan sus coeficientes fraccionarios manteniendo intacta la parte literal.
Desarrollo paso a paso para sumar $\frac{1}{2}a^2 - \frac{2}{3}ab + b^2$ con $\frac{3}{2}a^2 + \frac{1}{3}ab - \frac{1}{2}b^2$: Paso 1: agrupa términos semejantes: $\left(\frac{1}{2} + \frac{3}{2}\right)a^2 + \left(-\frac{2}{3} + \frac{1}{3}\right)ab + \left(1 - \frac{1}{2}\right)b^2$.
Paso 2: opera cada fracción: $\frac{4}{2}a^2 - \frac{1}{3}ab + \frac{1}{2}b^2$.
Paso 3: simplifica $\frac{4}{2} = 2$.
Resultado final: $2a^2 - \frac{1}{3}ab + \frac{1}{2}b^2$.',0,3,'Nivel 3: Suma y resta de polinomios completos','Suma y resta de polinomios','G2-N3-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/d1d1baca-3326-44a9-8f6a-e02704cb5a33.jpeg?v=1797176724956'),
('a97515a5-6016-4396-9d0f-3d9ab02f61bb','matematicas',2,'Suma y resta de polinomios completos','De 6m^4 - 3m^2 + 8m - 1, resta 2m^4 + 4m^3 - 3m^2 - 5','Tema: Suma y resta de polinomios completos (2.º Año · Matemática · Nivel 3).
Regla general: Al minuendo (después de "De") se le suma el sustraendo (después de "resta") con todos sus signos cambiados, ordenando y reduciendo semejantes.
Desarrollo paso a paso para restar $2m^4 + 4m^3 - 3m^2 - 5$ de $6m^4 - 3m^2 + 8m - 1$: Paso 1: cambia los signos al sustraendo: $6m^4 - 3m^2 + 8m - 1 - 2m^4 - 4m^3 + 3m^2 + 5$.
Paso 2: ordena por grado descendente y reduce: $(6m^4 - 2m^4) - 4m^3 + (-3m^2 + 3m^2) + 8m + (-1 + 5)$.
Paso 3: nota que $-3m^2 + 3m^2 = 0$.
Resultado final: $4m^4 - 4m^3 + 8m + 4$.',0,3,'Nivel 3: Suma y resta de polinomios completos','Suma y resta de polinomios','G2-N3-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/2/a97515a5-6016-4396-9d0f-3d9ab02f61bb.jpeg?v=1797176948556'),
('c27011e7-947c-4194-933c-472de1155291','matematicas',1,'Fracción generatriz de un decimal periódico mixto','Encuentra la fracción generatriz irreducible de 0,1666... (período 6) y de 1,2333... (período 3).','Sea x = 0,1666... -> 100x = 16,666... y 10x = 1,666...
Restamos: 90x = 15 -> x = 15/90 = 1/6.
Sea z = 1,2333... -> 100z = 123,333... y 10z = 12,333...
Restamos: 90z = 111 -> z = 111/90 = 37/30.
Resultado final: 0,1666... = 1/6 y 1,2333... = 37/30.',2,3,'Nivel 3: Fracción generatriz de un decimal periódico mixto','5. Expresiones Decimales','EXP-D-04',''),
('564ca8e0-1f83-4695-a363-7dd5e49b8b08','matematicas',1,'Adición y sustracción con números decimales','Calcula: 24,8 - 9,35 + 6,475.','Restamos alineando la coma: 24,80 - 9,35 = 15,45.
Sumamos alineando la coma: 15,450 + 6,475 = 21,925.
Resultado final: 21,925.',2,3,'Nivel 3: Adición y sustracción con números decimales','5. Expresiones Decimales','EXP-D-05',''),
('d5c49ea5-c89e-4ac6-bf3e-3f9681c467fd','matematicas',1,'Multiplicación y división con números decimales','Resuelve: a) 3,4 × 0,25 y b) 7,56 ÷ 1,2.','Multiplicación: 34 × 25 = 850. Con 3 cifras decimales en total -> 0,850 = 0,85.
División: Multiplicamos ambos por 10 para eliminar el decimal del divisor: 75,6 ÷ 12 = 6,3.
Resultado final: a) 0,85 y b) 6,3.',2,4,'Nivel 4: Multiplicación y división con números decimales','5. Expresiones Decimales','EXP-D-06',''),
('8c54c1d2-ee30-4d0f-bb9b-511a7bfbd27e','matematicas',1,'Aproximación por redondeo y truncamiento','Aproxima 3,7486 a las centésimas (2 decimales) y a las milésimas (3 decimales) por redondeo y por truncamiento.','Centésimas: truncamiento = 3,74; como la tercera cifra es 8 (≥ 5), redondeo = 3,75.
Milésimas: truncamiento = 3,748; como la cuarta cifra es 6 (≥ 5), redondeo = 3,749.
Resultado final: Centésimas: 3,74 (truncamiento) y 3,75 (redondeo). Milésimas: 3,748 (truncamiento) y 3,749 (redondeo).',2,4,'Nivel 4: Aproximación por redondeo y truncamiento','5. Expresiones Decimales','EXP-D-07',''),
('5b23c9d9-365e-4989-a56b-e6b5bfb1a3e3','matematicas',1,'Notación científica básica','Expresa en notación científica 45.000.000 y 0,0000082, y pasa a notación decimal 3,6 × 10⁴ y 1,5 × 10⁻³.','45.000.000: movemos la coma 7 lugares a la izquierda -> 4,5 × 10⁷.
0,0000082: movemos la coma 6 lugares a la derecha -> 8,2 × 10⁻⁶.
3,6 × 10⁴ = 36.000; 1,5 × 10⁻³ = 0,0015.
Resultado final: 4,5 × 10⁷; 8,2 × 10⁻⁶; 36.000 y 0,0015.',2,5,'Nivel 5: Notación científica básica','5. Expresiones Decimales','EXP-D-08',''),
('a5d6e4a3-d8da-4baf-8ccf-6d8527ff4dc8','matematicas',1,'Problemas con decimales (calificaciones escolares)','Un estudiante obtiene las calificaciones 14,5; 16,0; 13,75 y 15,75 en cuatro evaluaciones. Calcula su promedio final.','Sumamos las cuatro calificaciones: 14,5 + 16,0 + 13,75 + 15,75 = 60,0.
Dividimos entre 4 evaluaciones: 60,0 ÷ 4 = 15,0.
Resultado final: El promedio final es 15,0 puntos.',2,5,'Nivel 5: Problemas con decimales (calificaciones escolares)','5. Expresiones Decimales','EXP-D-09',''),
('0717b50a-919b-4d48-adbb-a3f81be85a2c','matematicas',1,'Notación científica y medidas de precisión','Cada muestra pesa 0,00045 kg y se toman 120 muestras. Expresa la masa de una muestra en notación científica y calcula la masa total.','Una muestra: 0,00045 kg = 4,5 × 10⁻⁴ kg.
2. Total de 120 muestras: 120 × (4,5 × 10⁻⁴) = 540 × 10⁻⁴ = 5,4 × 10² × 10⁻⁴ = 5,4 × 10⁻² kg = 0,054 kg.
Resultado final: Una muestra = 4,5 × 10⁻⁴ kg; total de 120 muestras = 5,4 × 10⁻² kg (0,054 kg).',2,6,'Nivel 6: Notación científica y medidas de precisión','5. Expresiones Decimales','EXP-D-10',''),
('205eed71-7898-46c2-afce-7f59a7fbf106','matematicas',1,'Clasificación de polígonos y suma de ángulos internos','Indica cómo se llama un polígono de 6 lados y calcula la suma de sus ángulos interiores usando S = 180° × (n - 2).','Un polígono de n = 6 lados se denomina hexágono.
Sustituimos n = 6 en la fórmula: S = 180° × (6 - 2).
Calculamos: S = 180° × 4 = 720°.
Resultado final: Es un hexágono y la suma de sus ángulos internos es 720°.',3,1,'Nivel 1: Clasificación de polígonos y suma de ángulos internos','8. Polígonos, Triángulos y Circunferencia','POL-T-01',''),
('6344d227-2164-46de-87a2-77cbb131c241','matematicas',1,'Criterios de divisibilidad (7 y 11)','Determina si el número 5.082 es divisible por 7 y por 11.','1. Criterio del 7: Separamos la última cifra (2), la duplicamos (2 × 2 = 4) y restamos al número restante (508): 508 - 4 = 504
2. Repetimos el proceso con 504: separamos el 4, duplicamos (4 × 2 = 8) y restamos a 50: 50 - 8 = 42
Como 42 es múltiplo de 7 (7 × 6 = 42), 5.082 sí es divisible por 7.
4. Criterio del 11: Sumamos las cifras en posición impar (de derecha a izquierda: 2 y 0) y restamos la suma de las cifras en posición par (8 y 5): Posiciones impares: 2 + 0 = 2
Posiciones pares: 8 + 5 = 13
Diferencia: 13 - 2 = 11
Como el resultado es 11 (múltiplo de 11), 5.082 sí es divisible por 11.
Resultado final: El número 5.082 es divisible tanto por 7 como por 11.',1,2,'Nivel 2: Criterios de divisibilidad (7 y 11)','2. Divisibilidad en ℕ','DIV-N-03',''),
('1ada1d5d-4b62-4446-bb65-f2c5fb6e8343','matematicas',1,'Primos, compuestos y factorización','Clasifica los números 29, 51, 73 y 120 en primos o compuestos, y realiza la descomposición en factores primos de 120.','1. Clasificación: 29: solo tiene dos divisores (1 y 29) -> Primo.
51: la suma de sus cifras es 5 + 1 = 6 (múltiplo de 3), además 51 = 3 × 17 -> Compuesto.
73: no es divisible por 2, 3, 5 ni 7 (√73 ≈ 8,54) -> Primo.
120: termina en 0, tiene múltiples divisores -> Compuesto.
2. Descomposición en factores primos de 120: 120 ÷ 2 = 60
60 ÷ 2 = 30
30 ÷ 2 = 15
15 ÷ 3 = 5
5 ÷ 5 = 1
Resultado final: Primos: 29 y 73. Compuestos: 51 y 120.
Factorización de 120: 120 = 2³ × 3 × 5.',1,2,'Nivel 2: Primos, compuestos y factorización','2. Divisibilidad en ℕ','DIV-N-04',''),
('29084cbd-fdd3-474c-85eb-5b7212ffe887','matematicas',1,'Cálculo del M.C.D.','Calcula el M.C.D. de 84, 126 y 210 mediante descomposición en factores primos.','1. Descomponemos cada número en factores primos: 84 = 2² × 3 × 7
126 = 2 × 3² × 7
210 = 2 × 3 × 5 × 7
2. Identificamos los factores primos comunes con su menor exponente: Factor 2: menor exponente es 1 -> 2¹
Factor 3: menor exponente es 1 -> 3¹
Factor 5: no es común a los tres.
Factor 7: menor exponente es 1 -> 7¹
3. Multiplicamos los factores comunes seleccionados: M.C.D.(84, 126, 210) = 2 × 3 × 7 = 42
Resultado final: M.C.D.(84, 126, 210) = 42',1,3,'Nivel 3: Cálculo del M.C.D.','2. Divisibilidad en ℕ','DIV-N-05',''),
('8a787216-acf3-426d-ba96-ef84a44b5688','matematicas',1,'Cálculo del m.c.m.','Calcula el m.c.m. de 18, 24 y 30.','1. Descomponemos cada número en factores primos: 18 = 2 × 3²
24 = 2³ × 3
30 = 2 × 3 × 5
2. Tomamos todos los factores primos (comunes y no comunes) con su mayor exponente: Mayor potencia de 2: 2³ = 8
Mayor potencia de 3: 3² = 9
Mayor potencia de 5: 5¹ = 5
3. Multiplicamos: m.c.m.(18, 24, 30) = 2³ × 3² × 5 = 8 × 9 × 5 = 360
Resultado final: m.c.m.(18, 24, 30) = 360',1,3,'Nivel 3: Cálculo del m.c.m.','2. Divisibilidad en ℕ','DIV-N-06',''),
('b0562a30-debf-4ddc-9c0d-b75fb3bcfb0b','matematicas',1,'Reparto equitativo (M.C.D.)','Una cooperativa agrícola dispone de 96 kg de caraotas negras y 144 kg de maíz blanco. Desea empacarlos en sacos idénticos, lo más pesados posible, sin mezclar granos ni que sobre producto. ¿Cuántos kilogramos debe tener cada saco y cuántos sacos se obtendrán en total?','Identificar el tipo de problema: Dividir cantidades exactas en partes iguales de tamaño máximo corresponde al M.C.D.(96, 144).
2. Factorizamos: 96 = 2⁵ × 3
144 = 2⁴ × 3²
3. Calculamos el M.C.D. (factores comunes al menor exponente): M.C.D.(96, 144) = 2⁴ × 3 = 16 × 3 = 48
4. Calculamos la cantidad de sacos: Sacos de caraotas: 96 ÷ 48 = 2 sacos.
Sacos de maíz: 144 ÷ 48 = 3 sacos.
Total de sacos: 2 + 3 = 5 sacos.
Resultado final: Cada saco debe pesar 48 kg.
Se obtendrán 5 sacos en total (2 de caraotas y 3 de maíz).',1,4,'Nivel 4: Reparto equitativo (M.C.D.)','2. Divisibilidad en ℕ','DIV-N-07',''),
('045e5a24-6a5a-450b-a743-d5120b8ae3e5','matematicas',1,'Coincidencia de ciclos periódicos (m.c.m.)','En una estación de transporte, una ruta sale cada 12 minutos, otra cada 18 minutos y una tercera cada 20 minutos. Si las tres salen juntas a las 6:00 a.m., ¿a qué hora volverán a coincidir en la salida?','Identificar el tipo de problema: Encontrar el próximo instante en que coinciden eventos repetitivos corresponde al m.c.m.(12, 18, 20).
2. Factorizamos: 12 = 2² × 3
18 = 2 × 3²
20 = 2² × 5
3. Calculamos el m.c.m. (factores comunes y no comunes al mayor exponente): m.c.m.(12, 18, 20) = 2² × 3² × 5 = 4 × 9 × 5 = 180 minutos
4. Convertimos minutos a horas y sumamos a la hora inicial: 180 minutos ÷ 60 = 3 horas.
6:00 a.m. + 3 horas = 9:00 a.m.
Resultado final: Volverán a coincidir transcurridos 180 minutos (3 horas), es decir, a las 9:00 a.m.',1,5,'Nivel 5: Coincidencia de ciclos periódicos (m.c.m.)','2. Divisibilidad en ℕ','DIV-N-08',''),
('748b907a-73d9-4026-99e8-d3e2e7285436','matematicas',2,'Volumen de un cono','Un cono tiene radio r = 3 cm y altura h = 10 cm. Calcula su volumen (V = (πr²h) / 3, π ≈ 3,14).','V = (3,14 × 9 × 10) / 3 = 3,14 × 3 × 10 = 94,2 cm³.
Resultado final: V = 94,2 cm³.',3,4,'Nivel 4: Volumen de un cono','9. Cuerpos Geométricos y Volumen','U2-09-07',''),
('c3ea62b6-3674-4ccb-8a09-adfb53f37298','fisica',3,'Magnitudes fundamentales y derivadas','Indica si longitud, tiempo, rapidez y área son fundamentales o derivadas en el SI.','Fundamentales: longitud (m) y tiempo (s).
Derivadas: rapidez (m/s) y área (m²).
Resultado final: Fundamentales: longitud y tiempo; Derivadas: rapidez y área.',1,3,'Nivel 3: Magnitudes fundamentales y derivadas','1. Naturaleza de la Física y Medición','F3-01-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/c3ea62b6-3674-4ccb-8a09-adfb53f37298.jpeg?v=1797328539726'),
('031d136f-6762-4d23-9ab1-0cf06d1f4117','matematicas',1,'Potenciación en ℚ','Evalúa: (2/3)³, (-5/7)⁰ y (3/4)⁻².','Exponente positivo: (2/3)³ = 2³ / 3³ = 8/27.
Exponente cero: Todo número racional distinto de cero elevado a 0 es igual a 1: (-5/7)⁰ = 1.
3. Exponente negativo: Invertimos la fracción para cambiar el signo del exponente: (3/4)⁻² = (4/3)² = 4² / 3² = 16/9.
Resultado final: (2/3)³ = 8/27; (-5/7)⁰ = 1; (3/4)⁻² = 16/9.',2,3,'Nivel 3: Potenciación en ℚ','4. Conjunto de los Números Racionales (ℚ)','NUM-Q-06',''),
('a8891ec3-fb7d-46fe-acf2-a4641e1ebe8c','matematicas',1,'Reducción de términos semejantes puros (una sola clase)','4x + 7x','Tema: Reducción de términos semejantes puros (1.er Año · Matemática · Nivel 1).
Regla general: Si los términos tienen el mismo signo, se suman los coeficientes y se pone delante el signo común; si tienen signos distintos, se restan los coeficientes y se pone el signo del mayor en valor absoluto. A continuación se escribe la parte literal sin alterar sus exponentes (en suma o resta algebraica no se suman exponentes).
Desarrollo paso a paso para $4x + 7x$: Verificación: ambos términos tienen la misma parte literal ($x$) con exponente $1$.
Signos y coeficientes: los dos son positivos ($+$); los coeficientes son $4$ y $7$.
Paso a paso: sumamos $4 + 7 = 11$ y conservamos el signo positivo y la letra $x$.
Exponentes: el exponente $1$ de $x$ no cambia porque es una suma.
Resultado final: $11x$.',1,1,'Nivel 1: Reducción de términos semejantes puros (una sola clase)','Reducción de términos semejantes puros','G1-N1-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/a8891ec3-fb7d-46fe-acf2-a4641e1ebe8c-26ab1335-c874-4cf5-a8c0-0458c35bd881.jpeg'),
('844c5a23-7c6b-4200-b8af-7fd63c47dbac','matematicas',1,'Reducción de términos semejantes puros (una sola clase)','-6a - 3a','Tema: Reducción de términos semejantes puros (1.er Año · Matemática · Nivel 1).
Regla general: Si los términos tienen el mismo signo, se suman los coeficientes y se pone delante el signo común; si tienen signos distintos, se restan los coeficientes y se pone el signo del mayor en valor absoluto. A continuación se escribe la parte literal sin alterar sus exponentes.
Desarrollo paso a paso para $-6a - 3a$: Verificación: ambos términos comparten la parte literal $a$ con exponente $1$.
Signos y coeficientes: ambos tienen signo negativo ($-$); los coeficientes son $6$ y $3$.
Paso a paso: sumamos $6 + 3 = 9$ y colocamos el signo común negativo ($-$) junto a $a$.
Exponentes: el exponente $1$ de $a$ permanece igual.
Resultado final: $-9a$.',1,1,'Nivel 1: Reducción de términos semejantes puros (una sola clase)','Reducción de términos semejantes puros','G1-N1-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/844c5a23-7c6b-4200-b8af-7fd63c47dbac-b1be9bec-04c8-4ba2-8f8c-23c3100dda0c.jpeg'),
('e824a300-ef4f-4c4d-ad4c-c34d5538c7f4','matematicas',1,'Reducción de términos semejantes puros (una sola clase)','12m - 5m','Tema: Reducción de términos semejantes puros (1.er Año · Matemática · Nivel 1).
Regla general: Si los términos tienen el mismo signo, se suman los coeficientes y se pone delante el signo común; si tienen signos distintos, se restan los coeficientes y se pone el signo del mayor en valor absoluto. A continuación se escribe la parte literal sin alterar sus exponentes.
Desarrollo paso a paso para $12m - 5m$: Verificación: ambos términos tienen parte literal $m$ con exponente $1$.
Signos y coeficientes: tienen signos distintos ($+12$ y $-5$).
Paso a paso: restamos $12 - 5 = 7$ y ponemos el signo del mayor en valor absoluto ($+12$, positivo) seguido de $m$.
Exponentes: el exponente de $m$ no se modifica.
Resultado final: $7m$.',1,1,'Nivel 1: Reducción de términos semejantes puros (una sola clase)','Reducción de términos semejantes puros','G1-N1-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/e824a300-ef4f-4c4d-ad4c-c34d5538c7f4-ccc66d16-80e5-40f5-bf53-5eaf4a25010a.jpeg'),
('430f78fa-38c9-499a-8ff1-038be90146d0','matematicas',3,'Raíz de una raíz','Simplifica: √(∛64).','Multiplicamos índices: 2 × 3 = 6 -> ⁶√64.
Como 64 = 2⁶, ⁶√(2⁶) = 2.
Resultado final: 2.',1,4,'Nivel 4: Raíz de una raíz','2. Radicación en ℝ y Racionalización','U3-02-07',''),
('26a9472f-ae84-4327-8cde-2af71f5c50d2','matematicas',3,'Racionalización con denominador monomio','Racionaliza: 6 / √3.','Multiplicamos numerador y denominador por √3: (6√3) / (√3 · √3) = (6√3) / 3.
Simplificamos 6 ÷ 3 = 2.
Resultado final: 2√3.',1,4,'Nivel 4: Racionalización con denominador monomio','2. Radicación en ℝ y Racionalización','U3-02-08',''),
('f2e02be0-e2f7-4ac1-8855-9ca0287bf757','matematicas',3,'Racionalización con denominador binomio conjugado','Racionaliza: 4 / (√5 - 1).','Multiplicamos por el conjugado (√5 + 1) arriba y abajo: 4(√5 + 1) / ((√5)² - 1²).
Denominador: 5 - 1 = 4 -> simplificamos 4/4 = 1.
Resultado final: √5 + 1.',1,5,'Nivel 5: Racionalización con denominador binomio conjugado','2. Radicación en ℝ y Racionalización','U3-02-09',''),
('7db06580-3965-4bcb-bb8c-d60c0f52c748','matematicas',3,'Diagonal de un cuadrado y racionalización','Un cuadrado tiene lado L = 1 cm; su diagonal es d = √2 cm. Racionaliza 1 / √2.','Multiplicamos numerador y denominador por √2: (1 · √2) / (√2 · √2) = √2 / 2.
Resultado final: √2 / 2.',1,6,'Nivel 6: Diagonal de un cuadrado y racionalización','2. Radicación en ℝ y Racionalización','U3-02-10',''),
('cd4e09b1-2492-486c-b9c8-645e80b34880','matematicas',3,'Desigualdades numéricas y propiedades de orden','Si a < b, indica el sentido de la desigualdad al multiplicar ambos miembros por -3.','Multiplicar o dividir una desigualdad por un número negativo invierte el signo de orden.
Resultado final: -3a > -3b.',1,1,'Nivel 1: Desigualdades numéricas y propiedades de orden','3. Ecuaciones e Inecuaciones Lineales en ℝ','U3-03-01',''),
('03eeeedc-02c2-46ee-b4aa-dbce1eac99f7','fisica',3,'Magnitud a partir de componentes','Si un desplazamiento tiene componentes dx = 6 m y dy = 8 m, halla su módulo |d|.','|d| = √(6² + 8²) = √(36 + 64) = √100 = 10 m.
Resultado final: |d| = 10 m.',1,1,'Nivel 1: Magnitud a partir de componentes','2. Vectores en el Plano','F3-02-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/03eeeedc-02c2-46ee-b4aa-dbce1eac99f7.jpeg?v=1797363595314'),
('d3fb70b6-ab46-41b3-b473-b966be14d9ac','matematicas',1,'Reducción de términos semejantes puros (una sola clase)','-8y + 14y','Tema: Reducción de términos semejantes puros (1.er Año · Matemática · Nivel 1).
Regla general: Si los términos tienen el mismo signo, se suman los coeficientes y se pone delante el signo común; si tienen signos distintos, se restan los coeficientes y se pone el signo del mayor en valor absoluto. A continuación se escribe la parte literal sin alterar sus exponentes.
Desarrollo paso a paso para $-8y + 14y$: Verificación: ambos comparten la parte literal $y$ con exponente $1$.
Signos y coeficientes: tienen signos distintos ($-8$ y $+14$).
Paso a paso: restamos $14 - 8 = 6$ y dejamos el signo del mayor en valor absoluto ($+14$, positivo) junto a $y$.
Exponentes: el exponente de $y$ no cambia.
Resultado final: $6y$.',1,1,'Nivel 1: Reducción de términos semejantes puros (una sola clase)','Reducción de términos semejantes puros','G1-N1-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/d3fb70b6-ab46-41b3-b473-b966be14d9ac-01da0698-439d-4977-a5f4-ccc4ee0a7d41.jpeg'),
('b7b87ad2-ca95-4307-a328-fca67f7df671','matematicas',1,'Reducción de términos semejantes puros (una sola clase)','9p - 9p','Tema: Reducción de términos semejantes puros (1.er Año · Matemática · Nivel 1).
Regla general: Si los términos tienen el mismo signo, se suman los coeficientes y se pone delante el signo común; si tienen signos distintos, se restan los coeficientes y se pone el signo del mayor en valor absoluto. Cuando dos términos semejantes iguales tienen signos contrarios, se anulan mutuamente.
Desarrollo paso a paso para $9p - 9p$: Verificación: ambos términos son semejantes en $p$.
Signos y coeficientes: tienen signos opuestos ($+9$ y $-9$) y el mismo coeficiente.
Paso a paso: restamos $9 - 9 = 0$; se anulan entre sí (no se escribe $0p$, solo $0$).
Exponentes: al anularse la expresión a $0$, no queda parte literal.
Resultado final: $0$.',1,1,'Nivel 1: Reducción de términos semejantes puros (una sola clase)','Reducción de términos semejantes puros','G1-N1-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/b7b87ad2-ca95-4307-a328-fca67f7df671-c0822651-40bc-4686-b9ee-e8421e1ef575.jpeg'),
('f1bb3473-b475-461c-96ef-ea54a3e73d5d','matematicas',1,'Reducción de términos semejantes puros (una sola clase)','-10x - 4x + 6x','Tema: Reducción de términos semejantes puros (1.er Año · Matemática · Nivel 1).
Regla general: Se reducen por separado los términos del mismo signo y luego se aplica la regla de distinto signo (restar y poner el signo del mayor en valor absoluto), manteniendo la parte literal sin alterar exponentes.
Desarrollo paso a paso para $-10x - 4x + 6x$: Verificación: todos los términos tienen la misma parte literal $x$ con exponente $1$.
Signos y coeficientes: dos negativos ($-10$ y $-4$) y uno positivo ($+6$).
3. Paso a paso: Reducimos los negativos: $-10x - 4x = -(10 + 4)x = -14x$.
Combinamos con el positivo: $-14x + 6x$; restamos $14 - 6 = 8$ y ponemos el signo del mayor en valor absoluto ($-14$, negativo): $-8x$.
Exponentes: el exponente $1$ de $x$ no cambia en ningún paso.
Resultado final: $-8x$.',1,1,'Nivel 1: Reducción de términos semejantes puros (una sola clase)','Reducción de términos semejantes puros','G1-N1-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/f1bb3473-b475-461c-96ef-ea54a3e73d5d-d0647642-4bc6-405a-9f52-bb8016ce17c2.jpeg'),
('7b06c21a-7cff-4830-a6b9-0cf179e5eb54','matematicas',1,'Reducción de términos de distintas clases y signos de agrupación','8x + 5y - 3x - 9y','Tema: Reducción de términos de distintas clases y signos de agrupación (1.er Año · Matemática · Nivel 2).
Reglas generales: Se reducen por separado los términos semejantes de cada clase.
Un paréntesis precedido de + se elimina dejando los signos internos iguales.
Un paréntesis precedido de - se elimina cambiando el signo a todos los términos internos.
Desarrollo paso a paso para $8x + 5y - 3x - 9y$: Para $x$: $8x - 3x = 5x$
Para $y$: $+5y - 9y = -4y$ (signo del mayor $-9$)
Resultado final: $5x - 4y$.',1,2,'Nivel 2: Reducción de términos de distintas clases y signos de agrupación','Reducción de distintas clases y signos de agrupación','G1-N2-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/7b06c21a-7cff-4830-a6b9-0cf179e5eb54-36b60dc0-9fba-4d56-907e-c2151540b68c.jpeg'),
('a1895ca6-0501-4c09-aa38-27db31576f66','matematicas',1,'Reducción de términos de distintas clases y signos de agrupación','-5m + 7n + 2m - 3n','Tema: Reducción de términos de distintas clases y signos de agrupación (1.er Año · Matemática · Nivel 2).
Reglas generales: Se reducen por separado los términos semejantes de cada clase.
Un paréntesis precedido de + se elimina dejando los signos internos iguales.
Un paréntesis precedido de - se elimina cambiando el signo a todos los términos internos.
Desarrollo paso a paso para $-5m + 7n + 2m - 3n$: Para $m$: $-5m + 2m = -3m$
Para $n$: $+7n - 3n = +4n$
Resultado final: $-3m + 4n$.',1,2,'Nivel 2: Reducción de términos de distintas clases y signos de agrupación','Reducción de distintas clases y signos de agrupación','G1-N2-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/a1895ca6-0501-4c09-aa38-27db31576f66-01fb152b-d75d-432d-8e48-21cd2bfd83e9.jpeg'),
('796dfdf6-76e3-4409-964f-c939cc0b5676','matematicas',3,'Teorema del Resto','Halla el residuo al dividir P(x) = x³ - 4x + 5 entre (x - 2).','Por el Teorema del Resto, evaluamos P(2): 2³ - 4(2) + 5 = 8 - 8 + 5 = 5.
Resultado final: Residuo = 5.',2,5,'Nivel 5: Teorema del Resto','4. Productos Notables y Factorización','U3-04-09',''),
('ab703344-b5a1-4351-b068-cfbc570f983f','matematicas',1,'Reducción de términos de distintas clases y signos de agrupación','(4x + 3y) + (2x - 5y)','Tema: Reducción de términos de distintas clases y signos de agrupación (1.er Año · Matemática · Nivel 2).
Reglas generales: Se reducen por separado los términos semejantes de cada clase.
Un paréntesis precedido de + se elimina dejando los signos internos iguales.
Un paréntesis precedido de - se elimina cambiando el signo a todos los términos internos.
Desarrollo paso a paso para $(4x + 3y) + (2x - 5y)$: Paso 1 (Suprimir paréntesis): ambos tienen signo $+$ delante, así que salen con sus mismos signos: $4x + 3y + 2x - 5y$.
- Paso 2 (Reducir semejantes): En $x$: $4x + 2x = 6x$
En $y$: $3y - 5y = -2y$
Resultado final: $6x - 2y$.',1,2,'Nivel 2: Reducción de términos de distintas clases y signos de agrupación','Reducción de distintas clases y signos de agrupación','G1-N2-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/ab703344-b5a1-4351-b068-cfbc570f983f-891a1e96-1fc8-4b3b-846e-90ac33417797.jpeg'),
('59797f2f-b74c-4a02-9217-6db089243b2e','matematicas',1,'Reducción de términos de distintas clases y signos de agrupación','(7a - 2b) - (3a + 4b)','Tema: Reducción de términos de distintas clases y signos de agrupación (1.er Año · Matemática · Nivel 2).
Reglas generales: Se reducen por separado los términos semejantes de cada clase.
Un paréntesis precedido de + se elimina dejando los signos internos iguales.
Un paréntesis precedido de - se elimina cambiando el signo a todos los términos internos.
Desarrollo paso a paso para $(7a - 2b) - (3a + 4b)$: Paso 1 (Suprimir paréntesis): el primero sale igual; el segundo está precedido de $-$, así que cambian sus signos ($+3a \to -3a$ y $+4b \to -4b$): $7a - 2b - 3a - 4b$.
- Paso 2 (Reducir semejantes): En $a$: $7a - 3a = 4a$
En $b$: $-2b - 4b = -6b$
Resultado final: $4a - 6b$.',1,2,'Nivel 2: Reducción de términos de distintas clases y signos de agrupación','Reducción de distintas clases y signos de agrupación','G1-N2-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/59797f2f-b74c-4a02-9217-6db089243b2e-d39de569-a566-4431-96e5-8f84bbfe735b.jpeg'),
('29126169-db3b-4a98-aff8-229f576b1caa','matematicas',1,'Suma y resta de polinomios','Suma 3x + 2y - 5 con 4x - 6y + 8','Tema: Suma y resta de polinomios (1.er Año · Matemática · Nivel 3).
Regla para la resta: identifica siempre cuál es el minuendo (va después de la palabra "De") y cuál es el sustraendo (va después de la palabra "Restar"). Al sustraendo se le cambian todos los signos y luego se suma en columna.
Desarrollo paso a paso para sumar $3x + 2y - 5$ con $4x - 6y + 8$: - Acomodamos y reducimos términos semejantes: En $x$: $3x + 4x = 7x$
En $y$: $2y - 6y = -4y$
Independientes: $-5 + 8 = +3$
Resultado final: $7x - 4y + 3$.',1,3,'Nivel 3: Suma y resta de polinomios','Suma y resta de polinomios','G1-N3-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/29126169-db3b-4a98-aff8-229f576b1caa.jpeg?v=1797174021121'),
('ffc35e39-57e5-45a3-9ae5-8c4e17bb16a2','matematicas',1,'Suma y resta de polinomios','Suma 5a^2 - 3a + 1 con -2a^2 + 7a - 4','Tema: Suma y resta de polinomios (1.er Año · Matemática · Nivel 3).
Regla para la resta: identifica siempre cuál es el minuendo (va después de la palabra "De") y cuál es el sustraendo (va después de la palabra "Restar"). Al sustraendo se le cambian todos los signos y luego se suma en columna.
Desarrollo paso a paso para sumar $5a^2 - 3a + 1$ con $-2a^2 + 7a - 4$: - Acomodamos y reducimos términos semejantes: En $a^2$: $5a^2 - 2a^2 = 3a^2$
En $a$: $-3a + 7a = +4a$
Independientes: $+1 - 4 = -3$
Resultado final: $3a^2 + 4a - 3$.',1,3,'Nivel 3: Suma y resta de polinomios','Suma y resta de polinomios','G1-N3-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/ffc35e39-57e5-45a3-9ae5-8c4e17bb16a2.jpeg?v=1797174177088'),
('60fe18ca-4d1a-4f38-a4fa-2a291a415717','matematicas',1,'Suma y resta de polinomios','De 9x^2 - 4x + 6, resta 3x^2 + 2x - 1','Tema: Suma y resta de polinomios (1.er Año · Matemática · Nivel 3).
Regla para la resta: identifica siempre cuál es el minuendo (va después de la palabra "De") y cuál es el sustraendo (va después de la palabra "Restar"). Al sustraendo se le cambian todos los signos y luego se suma en columna.
Desarrollo paso a paso para restar $3x^2 + 2x - 1$ de $9x^2 - 4x + 6$: Minuendo: $9x^2 - 4x + 6$
Sustraendo con signos cambiados: $-3x^2 - 2x + 1$
- Reducimos términos semejantes: En $x^2$: $9x^2 - 3x^2 = 6x^2$
En $x$: $-4x - 2x = -6x$
Independientes: $+6 + 1 = +7$
Resultado final: $6x^2 - 6x + 7$.',1,3,'Nivel 3: Suma y resta de polinomios','Suma y resta de polinomios','G1-N3-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/60fe18ca-4d1a-4f38-a4fa-2a291a415717.jpeg?v=1797175051571'),
('8ca0b9da-6fff-41e4-820b-4bfea01b6b2b','fisica',3,'Conversión de unidades de área','Convierte 2 m² a centímetros cuadrados (1 m = 100 cm -> 1 m² = 10.000 cm²).','2 m² × (100 cm / 1 m)² = 2 × 10.000 cm² = 20.000 cm².
Resultado final: 20.000 cm²',1,4,'Nivel 4: Conversión de unidades de área','1. Naturaleza de la Física y Medición','F3-01-08','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/8ca0b9da-6fff-41e4-820b-4bfea01b6b2b.jpeg?v=1797328694485'),
('5457195f-fbbf-4265-9f67-5d2bca3bd8cb','matematicas',1,'Suma y resta de polinomios','Suma 4x - 2y, -x + 5y y 3x - 3y','Tema: Suma y resta de polinomios (1.er Año · Matemática · Nivel 3).
Regla para la resta: identifica siempre cuál es el minuendo (va después de la palabra "De") y cuál es el sustraendo (va después de la palabra "Restar"). Al sustraendo se le cambian todos los signos y luego se suma en columna.
Desarrollo paso a paso para sumar $4x - 2y$, $-x + 5y$ y $3x - 3y$: En $x$: $4x - x + 3x = 6x$
En $y$: $-2y + 5y - 3y = 0$ (se cancela)
Resultado final: $6x$.',1,3,'Nivel 3: Suma y resta de polinomios','Suma y resta de polinomios','G1-N3-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/5457195f-fbbf-4265-9f67-5d2bca3bd8cb.jpeg?v=1797175119165'),
('0a221d27-bb44-47e5-9d72-dfae66484130','matematicas',1,'Suma y resta de polinomios','Resta -3a + 4b - 2 de 6a - b + 5','Tema: Suma y resta de polinomios (1.er Año · Matemática · Nivel 3).
Regla para la resta: identifica siempre cuál es el minuendo (va después de la palabra "De") y cuál es el sustraendo (va después de la palabra "Restar"). Al sustraendo se le cambian todos los signos y luego se suma en columna.
Desarrollo paso a paso para restar $-3a + 4b - 2$ de $6a - b + 5$: Minuendo: $6a - b + 5$
Sustraendo con signos cambiados: $+3a - 4b + 2$
- Reducimos términos semejantes: En $a$: $6a + 3a = 9a$
En $b$: $-b - 4b = -5b$
Independientes: $+5 + 2 = +7$
Resultado final: $9a - 5b + 7$.',1,3,'Nivel 3: Suma y resta de polinomios','Suma y resta de polinomios','G1-N3-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/0a221d27-bb44-47e5-9d72-dfae66484130.jpeg?v=1797175186884'),
('8dc24330-03db-44bf-8f8b-6060926906f4','matematicas',1,'Multiplicación introductoria (monomio y polinomio)','(3x)(4x)','Tema: Multiplicación introductoria de monomios y polinomios (1.er Año · Matemática · Nivel 4).
Reglas generales: Ley de signos: signos iguales dan +, signos distintos dan -.
Coeficientes: se multiplican los números.
Exponentes: para letras iguales, se copia la letra y se suman sus exponentes ($x^a \cdot x^b = x^{a+b}$).
Desarrollo paso a paso para $(3x)(4x)$: Signos: $(+) \times (+) = +$
Coeficientes: $3 \times 4 = 12$
Exponentes: $x^1 \cdot x^1 = x^{1+1} = x^2$
Resultado final: $12x^2$.',1,4,'Nivel 4: Multiplicación introductoria (monomio y polinomio)','Multiplicación introductoria de monomios y polinomios','G1-N4-01',''),
('271f18ca-a1f0-4836-9dfd-aa083ea260b7','matematicas',1,'Multiplicación introductoria (monomio y polinomio)','(-5a^2)(2a^3)','Tema: Multiplicación introductoria de monomios y polinomios (1.er Año · Matemática · Nivel 4).
Reglas generales: Ley de signos: signos iguales dan +, signos distintos dan -.
Coeficientes: se multiplican los números.
Exponentes: para letras iguales, se copia la letra y se suman sus exponentes ($x^a \cdot x^b = x^{a+b}$).
Desarrollo paso a paso para $(-5a^2)(2a^3)$: Signos: $(-) \times (+) = -$
Coeficientes: $5 \times 2 = 10$
Exponentes: $a^2 \cdot a^3 = a^{2+3} = a^5$
Resultado final: $-10a^5$.',1,4,'Nivel 4: Multiplicación introductoria (monomio y polinomio)','Multiplicación introductoria de monomios y polinomios','G1-N4-02',''),
('f98514c2-2931-43c6-bf3a-f3bfa5cf50fc','matematicas',1,'Multiplicación introductoria (monomio y polinomio)','(4m)(-3m^2n)','Tema: Multiplicación introductoria de monomios y polinomios (1.er Año · Matemática · Nivel 4).
Reglas generales: Ley de signos: signos iguales dan +, signos distintos dan -.
Coeficientes: se multiplican los números.
Exponentes: para letras iguales, se copia la letra y se suman sus exponentes ($x^a \cdot x^b = x^{a+b}$).
Desarrollo paso a paso para $(4m)(-3m^2n)$: Signos: $(+) \times (-) = -$
Coeficientes: $4 \times 3 = 12$
Letras y exponentes: $m^1 \cdot m^2 = m^{1+2} = m^3$, y la $n$ queda igual porque no tiene con quién multiplicarse.
Resultado final: $-12m^3n$.',1,4,'Nivel 4: Multiplicación introductoria (monomio y polinomio)','Multiplicación introductoria de monomios y polinomios','G1-N4-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/f98514c2-2931-43c6-bf3a-f3bfa5cf50fc.jpeg?v=1797175328211'),
('0eed8450-d6da-45a1-ab65-5f5def16a10a','matematicas',1,'Multiplicación introductoria (monomio y polinomio)','3(2x + 5)','Tema: Multiplicación introductoria de monomios y polinomios (1.er Año · Matemática · Nivel 4).
Reglas generales: Ley de signos: signos iguales dan +, signos distintos dan -.
Coeficientes: se multiplican los números.
Exponentes: para letras iguales, se copia la letra y se suman sus exponentes ($x^a \cdot x^b = x^{a+b}$).
Desarrollo paso a paso para $3(2x + 5)$: - Propiedad distributiva: el $3$ de afuera multiplica a cada término dentro del paréntesis: $3 \cdot 2x = 6x$
$3 \cdot (+5) = +15$
Resultado final: $6x + 15$.',1,4,'Nivel 4: Multiplicación introductoria (monomio y polinomio)','Multiplicación introductoria de monomios y polinomios','G1-N4-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/0eed8450-d6da-45a1-ab65-5f5def16a10a.jpeg?v=1797175391111'),
('1e716098-9b01-47d1-b2c0-b59db905941a','fisica',3,'Vectores perpendiculares','Dos fuerzas perpendiculares miden 3 N y 4 N. Halla la magnitud de la resultante.','R = √(3² + 4²) = √(9 + 16) = 5 N.
Resultado final: R = 5 N.',1,3,'Nivel 3: Vectores perpendiculares','2. Vectores en el Plano','F3-02-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/1e716098-9b01-47d1-b2c0-b59db905941a.jpeg?v=1797363695855'),
('75e8a6e1-e25c-45f4-b008-459b9d87384b','matematicas',1,'Multiplicación introductoria (monomio y polinomio)','-2a(4a - 3b)','Tema: Multiplicación introductoria de monomios y polinomios (1.er Año · Matemática · Nivel 4).
Reglas generales: Ley de signos: signos iguales dan +, signos distintos dan -.
Coeficientes: se multiplican los números.
Exponentes: para letras iguales, se copia la letra y se suman sus exponentes ($x^a \cdot x^b = x^{a+b}$).
Desarrollo paso a paso para $-2a(4a - 3b)$: Multiplicar $-2a$ por el primer término ($4a$): $(-) \times (+) = -$; $2 \times 4 = 8$; $a^1 \cdot a^1 = a^2 \to -8a^2$.
Multiplicar $-2a$ por el segundo término ($-3b$): $(-) \times (-) = +$; $2 \times 3 = 6$; $a \cdot b = ab \to +6ab$.
Resultado final: $-8a^2 + 6ab$.',1,4,'Nivel 4: Multiplicación introductoria (monomio y polinomio)','Multiplicación introductoria de monomios y polinomios','G1-N4-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/75e8a6e1-e25c-45f4-b008-459b9d87384b.jpeg?v=1797175737346'),
('b8c86778-a808-469e-99ee-91b91e64734a','matematicas',1,'Conjunto de los Números Racionales (Q)','Una receta pide 3/4 kg de harina para una torta y se preparan 2/5 de esa cantidad para una porción pequeña. ¿Qué fracción de kilogramo de harina se usa?','Unidad 4: Conjunto de los Números Racionales (Q).
Multiplicamos las fracciones: (3/4) * (2/5) = (3 * 2) / (4 * 5) = 6 / 20.
Simplificamos dividiendo numerador y denominador entre 2: 6 / 20 = 3 / 10.
Resultado final: se usan 3/10 kg de harina.',2,1,'Nivel 1: Conjunto de los Números Racionales (Q)','Segundo Momento Pedagógico: Números Racionales (Q) y Proporcionalidad','P2-U4-01','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('b4f5ddec-ae73-47a3-91ff-3fdd0f29a240','matematicas',1,'Conjunto de los Números Naturales (ℕ)','En una familia el presupuesto mensual es de 420. Se destinan 185 a alimentación, 90 a servicios y 65 a transporte. ¿Cuánto dinero queda disponible?','Unidad 1: Conjunto de los Números Naturales (ℕ).
Sumamos los gastos: 185 + 90 + 65 = 340.
Restamos del presupuesto total: 420 - 340 = 80.
Resultado final: quedan 80 disponibles.',1,1,'Nivel 1: Conjunto de los Números Naturales (ℕ)','Primer Momento Pedagógico: Números Naturales (ℕ) y Números Enteros (ℤ)','P1-U1-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/b4f5ddec-ae73-47a3-91ff-3fdd0f29a240.jpeg?v=1797197283990'),
('1334c4f4-2844-43b1-a0a7-a44f9b8f4adc','matematicas',1,'Potenciación en ℕ y ecuaciones sencillas','Resuelve en ℕ: (2^3 * 2^2) / 2^4 + x = 14. Halla el valor de x.','Tema: Potenciación en ℕ y ecuaciones sencillas — Primer Momento Pedagógico.
1. Aplicamos producto y cociente de potencias de igual base: 2^3 * 2^2 = 2^(3+2) = 2^5.
2^5 / 2^4 = 2^(5-4) = 2^1 = 2.
Sustituimos en la ecuación: 2 + x = 14.
Despejamos x: x = 14 - 2 = 12.
Resultado final: x = 12.',1,2,'Nivel 2: Potenciación en ℕ y ecuaciones sencillas','Primer Momento Pedagógico: Números Naturales (ℕ) y Números Enteros (ℤ)','M1P1-N02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/1334c4f4-2844-43b1-a0a7-a44f9b8f4adc.jpeg?v=1797197464608'),
('4baa674d-6d79-472f-be0c-03f55e36cfb4','matematicas',1,'Divisibilidad en ℕ (m.c.m. y M.C.D.)','Dos autobuses salen de una parada cada 12 min y cada 18 min. Si coinciden a las 7:00 a. m., ¿dentro de cuántos minutos coinciden de nuevo?','Unidad 2: Divisibilidad en ℕ.
Factorizamos: 12 = 2^2 * 3 y 18 = 2 * 3^2.
Calculamos el m.c.m.(12, 18) = 2^2 * 3^2 = 4 * 9 = 36.
Resultado final: vuelven a coincidir dentro de 36 minutos (a las 7:36 a. m.).',1,2,'Nivel 2: Divisibilidad en ℕ (m.c.m. y M.C.D.)','Primer Momento Pedagógico: Números Naturales (ℕ) y Números Enteros (ℤ)','P1-U2-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/4baa674d-6d79-472f-be0c-03f55e36cfb4.jpeg?v=1797197665529'),
('d637f82a-edaa-4fd1-bafc-bb2ad1a0b3ce','matematicas',1,'Conjunto de los Números Enteros (ℤ)','La temperatura de madrugada es de -4 °C y al mediodía sube 11 °C; luego en la noche baja 6 °C. ¿Cuál es la temperatura final?','Unidad 3: Conjunto de los Números Enteros (ℤ).
Planteamos en ℤ: -4 + 11 - 6.
Calculamos paso a paso: -4 + 11 = +7; luego +7 - 6 = +1.
Resultado final: la temperatura final es de 1 °C.',1,3,'Nivel 3: Conjunto de los Números Enteros (ℤ)','Primer Momento Pedagógico: Números Naturales (ℕ) y Números Enteros (ℤ)','P1-U3-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/d637f82a-edaa-4fd1-bafc-bb2ad1a0b3ce.jpeg?v=1797197891991'),
('7da5b77e-a8d9-4b53-b0bc-71297ca865af','matematicas',1,'Organización de grupos (M.C.D.)','Para una jornada de ciencias participan 60 estudiantes de primer año y 84 de segundo año. Se quieren formar equipos del mismo tamaño sin que quede ningún estudiante sin grupo, buscando el mayor número posible de estudiantes por equipo (cada equipo con estudiantes de un solo grado). ¿Cuántos estudiantes tendrá cada equipo y cuántos equipos se formarán?','Identificar el tipo de problema: Como cada grupo debe tener un solo grado y el mismo tamaño máximo que divida exactamente a 60 y 84, hallamos el M.C.D.(60, 84).
2. Factorizamos: 60 = 2² × 3 × 5
84 = 2² × 3 × 7
3. Calculamos el M.C.D.: M.C.D.(60, 84) = 2² × 3 = 4 × 3 = 12
4. Determinamos el número de equipos: Equipos de 1.er año: 60 ÷ 12 = 5 equipos.
Equipos de 2.do año: 84 ÷ 12 = 7 equipos.
Total de equipos: 5 + 7 = 12 equipos.
Resultado final: Cada equipo tendrá 12 estudiantes y se formarán 12 equipos en total (5 de primer año y 7 de segundo año).',1,5,'Nivel 5: Organización de grupos (M.C.D.)','2. Divisibilidad en ℕ','DIV-N-09',''),
('2468ae2d-7309-4826-a6f3-7a86a28b559a','matematicas',1,'Problema combinado de divisibilidad','Una biblioteca recibe lotes de libros de 3 dígitos (entre 100 y 999). Un lote cumple las siguientes condiciones: es divisible por 5, la suma de sus cifras es múltiplo de 3 y el número formado por sus dos últimas cifras es divisible por 4. Si el lote empieza con la cifra 2 y su cifra de las decenas es 4, ¿cuál es el número del lote?','Representar el número: Tiene la forma 24u, donde u es la cifra de las unidades (0 ≤ u ≤ 9).
Aplicar divisibilidad por 5: Para ser divisible por 5, la última cifra u debe ser 0 o 5.
3. Aplicar divisibilidad por 4 en las dos últimas cifras (4u): Si u = 0 -> 40 ÷ 4 = 10 (exacto, cumple).
Si u = 5 -> 45 ÷ 4 = 11,25 (no exacto, no cumple).
Por tanto, u = 0, lo que da el número 240.
4. Verificar divisibilidad por 3: Sumamos las cifras de 240: 2 + 4 + 0 = 6
Como 6 es múltiplo de 3, 240 cumple todas las condiciones.
Resultado final: El número del lote es 240.',1,6,'Nivel 6: Problema combinado de divisibilidad','2. Divisibilidad en ℕ','DIV-N-10',''),
('2f3c5459-5167-49f1-a534-e6399be81e87','matematicas',1,'Adición y sustracción en ℕ','Efectúa la operación combinada sin paréntesis: 48.250 - 19.875 + 12.640 - 8.915.','1. Operamos de izquierda a derecha: Primera resta: 48.250 - 19.875 = 28.375
Suma siguiente: 28.375 + 12.640 = 41.015
Última resta: 41.015 - 8.915 = 32.100
Resultado final: 32.100',1,1,'Nivel 1: Adición y sustracción en ℕ','1. Conjunto de los Números Naturales (ℕ)','NUM-N-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/2f3c5459-5167-49f1-a534-e6399be81e87.jpeg?v=1797197212815'),
('167bb7b0-75ed-47e1-8dab-0aae7036ad57','matematicas',1,'Multiplicación en ℕ','Calcula el producto 345 × 208 descomponiendo el multiplicador.','Descomponemos 208: 208 = 200 + 0 + 8.
2. Multiplicamos por cada valor posicional: 345 × 8 = 2.760
345 × 0 = 0 (decenas)
345 × 200 = 69.000
3. Sumamos los productos parciales: 69.000 + 2.760 = 71.760
Resultado final: 71.760',1,2,'Nivel 2: Multiplicación en ℕ','1. Conjunto de los Números Naturales (ℕ)','NUM-N-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/167bb7b0-75ed-47e1-8dab-0aae7036ad57.jpeg?v=1797197532543'),
('bcb507ee-362b-4e90-b2d7-a271fafcbe73','matematicas',1,'Potenciación en ℕ','Identifica la base y el exponente y calcula el valor de 2⁵, 7² y 10⁴.','1. 2⁵: Base = 2, exponente = 5. Multiplicamos 2 por sí mismo 5 veces: 2 × 2 × 2 × 2 × 2 = 32
7²: Base = 7, exponente = 2.
7 × 7 = 49
3. 10⁴: Base = 10, exponente = 4. El 1 seguido de 4 ceros: 10.000
Resultado final: 2⁵ = 32
7² = 49
10⁴ = 10.000',1,3,'Nivel 3: Potenciación en ℕ','1. Conjunto de los Números Naturales (ℕ)','NUM-N-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/1/bcb507ee-362b-4e90-b2d7-a271fafcbe73.jpeg?v=1797197777993'),
('8c51f44a-fa4a-4792-bf32-2501097cb43a','matematicas',1,'Clasificación y conversión de fracciones','Clasifica las fracciones 3/5, 9/4 y 2 1/3, y expresa las fracciones impropias como mixtas y las mixtas como impropias.','3/5: El numerador (3) es menor que el denominador (5) -> fracción propia.
9/4: El numerador (9) es mayor que el denominador (4) -> fracción impropia. Dividimos 9 ÷ 4 = 2 con residuo 1 -> 2 1/4.
2 1/3: Consta de parte entera y fracción -> fracción mixta. Convertimos a impropia: (2 × 3 + 1) / 3 = 7/3.
Resultado final: 3/5 (propia); 9/4 = 2 1/4 (impropia); 2 1/3 = 7/3 (mixta).',2,1,'Nivel 1: Clasificación y conversión de fracciones','4. Conjunto de los Números Racionales (ℚ)','NUM-Q-01',''),
('22c801e3-f612-4245-a5b4-124388603baf','matematicas',1,'Fracciones equivalentes, amplificación y simplificación','Obtén una fracción equivalente a 4/7 amplificando por 3 y simplifica 36/54 hasta su fracción irreducible.','1. Amplificación de 4/7 por 3: Multiplicamos numerador y denominador por 3: (4 × 3) / (7 × 3) = 12/21.
2. Simplificación de 36/54: Dividimos numerador y denominador entre su M.C.D., que es 18: (36 ÷ 18) / (54 ÷ 18) = 2/3.
Resultado final: Equivalente amplificada = 12/21; fracción irreducible = 2/3.',2,1,'Nivel 1: Fracciones equivalentes, amplificación y simplificación','4. Conjunto de los Números Racionales (ℚ)','NUM-Q-02',''),
('565319e7-1c03-4a0d-84dc-08bbc7920484','matematicas',1,'Relación de orden y recta numérica en ℚ','Ordena de menor a mayor las fracciones 3/4, 2/3 y 5/6, e indica cómo dividir cada unidad en la recta numérica para ubicarlas.','1. Hallamos el m.c.m.(4, 3, 6) = 12, y expresamos cada fracción con denominador 12: 3/4 = 9/12, 2/3 = 8/12 y 5/6 = 10/12.
Comparamos los numeradores: 8 < 9 < 10 -> 8/12 < 9/12 < 10/12.
En la recta numérica, dividimos cada unidad en 12 partes iguales y ubicamos en las marcas 8, 9 y 10 respectivamente.
Resultado final: 2/3 < 3/4 < 5/6.',2,2,'Nivel 2: Relación de orden y recta numérica en ℚ','4. Conjunto de los Números Racionales (ℚ)','NUM-Q-03',''),
('d403bb7f-5eb8-478f-b275-c95418046a14','matematicas',1,'Adición y sustracción en ℚ','Resuelve: a) 7/9 - 2/9 + 4/9 y b) 5/6 + 1/4 - 2/3.','1. Parte a: Como todos tienen denominador 9, operamos los numeradores: (7 - 2 + 4) / 9 = 9/9 = 1.
2. Parte b: El m.c.m.(6, 4, 3) = 12. Convertimos: 5/6 = 10/12, 1/4 = 3/12 y 2/3 = 8/12.
Operamos: (10 + 3 - 8) / 12 = 5/12.
Resultado final: a) 1 y b) 5/12.',2,2,'Nivel 2: Adición y sustracción en ℚ','4. Conjunto de los Números Racionales (ℚ)','NUM-Q-04',''),
('43ade559-38ed-42db-ae10-5679656d7ac3','matematicas',1,'Multiplicación y división en ℚ','Calcula y simplifica: a) (8/15) × (5/12) y b) (9/14) ÷ (3/7).','1. Multiplicación: Simplificamos cruzado antes de operar (8 y 12 entre 4 -> 2 y 3; 5 y 15 entre 5 -> 1 y 3): (2/3) × (1/3) = 2/9.
2. División: Multiplicamos por el inverso del divisor (3/7 -> 7/3): (9/14) × (7/3). Simplificamos (9 y 3 entre 3 -> 3 y 1; 7 y 14 entre 7 -> 1 y 2): (3/2) × (1/1) = 3/2 = 1 1/2.
Resultado final: a) 2/9 y b) 3/2 (o 1 1/2).',2,3,'Nivel 3: Multiplicación y división en ℚ','4. Conjunto de los Números Racionales (ℚ)','NUM-Q-05',''),
('d2783773-007a-454f-b95c-3c7826ab4983','matematicas',1,'Ecuaciones lineales con coeficientes fraccionarios','Resuelve en ℚ: a) (2/3)x + 1/6 = 5/6 y b) (3/4)y - 2 = 1/2.','1. Ecuación a: Restamos 1/6 a ambos lados: (2/3)x = 5/6 - 1/6 = 4/6 = 2/3.
Multiplicamos por 3/2: x = (2/3) × (3/2) = 1.
2. Ecuación b: Sumamos 2 a ambos lados: (3/4)y = 1/2 + 2 = 1/2 + 4/2 = 5/2.
Multiplicamos por 4/3: y = (5/2) × (4/3) = 20/6 = 10/3.
Resultado final: x = 1 y y = 10/3 (o 3 1/3).',2,4,'Nivel 4: Ecuaciones lineales con coeficientes fraccionarios','4. Conjunto de los Números Racionales (ℚ)','NUM-Q-07','')
on conflict (source_id) do nothing;
