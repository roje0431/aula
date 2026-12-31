-- Parte 2 de 3. Ejecutar en Neon después de neon.sql. Se puede repetir sin duplicar.
alter table exercises add column if not exists source_id text unique;
alter table exercises add column if not exists momento int not null default 0;
alter table exercises add column if not exists nivel int not null default 1;
alter table exercises add column if not exists nivel_titulo text not null default '';
alter table exercises add column if not exists unidad text not null default '';
alter table exercises add column if not exists codigo text not null default '';
alter table exercises add column if not exists image_url text not null default '';
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('01674131-9519-4049-b1e1-7151dda21687','matematicas',1,'División de un ángulo entre un natural','Divide el ángulo 53° 24′ entre 2.','Dividimos 53° ÷ 2 = 26° y sobra 1°.
Convertimos 1° = 60′ y sumamos a 24′: 60′ + 24′ = 84′.
Dividimos 84′ ÷ 2 = 42′ exactos.
Resultado final: 26° 42′.',3,6,'Nivel 6: División de un ángulo entre un natural','7. Nociones Fundamentales de Geometría','GEO-N-10',''),
('abbb4b92-842f-47db-8599-0a27c041a5af','matematicas',1,'Razón entre dos cantidades y escalas','En un mapa topográfico a escala 1 : 50.000, dos localidades están separadas por 6 cm en el papel. Expresa la razón de la escala y calcula la distancia real en kilómetros entre ambas localidades.','Interpretar la razón de escala: La razón 1/50.000 indica que 1 cm en el mapa equivale a 50.000 cm en la realidad.
2. Calcular la distancia real en centímetros: Distancia real = 6 cm × 50.000 = 300.000 cm
3. Convertir de centímetros a kilómetros: Sabemos que 1 m = 100 cm y 1 km = 1.000 m = 100.000 cm: 300.000 cm / 100.000 cm/km = 3 km
Resultado final: La distancia real entre ambas localidades es de 3 km.',2,1,'Nivel 1: Razón entre dos cantidades y escalas','6. Razones, Proporciones y Porcentajes','RAZ-P-01',''),
('0476eeeb-fae6-47ef-ab8e-937f4abc263e','matematicas',1,'Propiedad fundamental de las proporciones','Aplica la propiedad fundamental de las proporciones (a/b = c/d ⇔ a · d = b · c) para hallar el valor desconocido x en: x/12 = 15/20.','1. Plantear el producto cruzado: x · 20 = 12 · 15
2. Resolver el producto conocido: 20x = 180
3. Despejar x: x = 180 / 20 = 9
Comprobar: 9/12 = 3/4 y 15/20 = 3/4 (son iguales).
Resultado final: x = 9',2,1,'Nivel 1: Propiedad fundamental de las proporciones','6. Razones, Proporciones y Porcentajes','RAZ-P-02',''),
('48d7eaca-10d7-425c-9858-9e51b6f55dd5','matematicas',1,'Magnitudes directamente proporcionales y mezclas','Para preparar una mezcla de concreto se emplean 4 paladas de cemento por cada 10 paladas de arena. Verifica si el número de paladas de cemento y de arena son directamente proporcionales y calcula cuánta arena se necesita si se usan 14 paladas de cemento.','Relación de proporcionalidad directa: Al aumentar la cantidad de cemento manteniendo la misma proporción de mezcla, se requiere proporcionalmente más arena (arena / cemento = 10 / 4 = 2,5 constante de proporcionalidad).
2. Plantear la proporción: 4/10 = 14/x
3. Aplicar producto cruzado y despejar x: 4x = 14 × 10 => 4x = 140 => x = 140 / 4 = 35
Resultado final: Las magnitudes son directamente proporcionales y se necesitan 35 paladas de arena.',2,2,'Nivel 2: Magnitudes directamente proporcionales y mezclas','6. Razones, Proporciones y Porcentajes','RAZ-P-03',''),
('e04571bf-1eaa-4464-971c-f4089003e800','matematicas',1,'Magnitudes inversamente proporcionales y rendimientos','Un equipo de 6 trabajadores realiza una labor de mantenimiento en 15 días trabajando al mismo ritmo. Si se incorporan 4 trabajadores más con igual rendimiento, ¿en cuántos días completarán la misma labor?','Identificar proporcionalidad inversa: A mayor cantidad de trabajadores (manteniendo el rendimiento constante), menor será el tiempo necesario para terminar el mismo trabajo. En este caso, el producto trabajadores × días es constante.
2. Calcular el total de trabajadores: 6 + 4 = 10 trabajadores
3. Plantear la igualdad de productos: 6 × 15 = 10 × d => 90 = 10d
4. Despejar d: d = 90 / 10 = 9 días
Resultado final: Las magnitudes son inversamente proporcionales y completarán la labor en 9 días.',2,2,'Nivel 2: Magnitudes inversamente proporcionales y rendimientos','6. Razones, Proporciones y Porcentajes','RAZ-P-04',''),
('9adaa7b3-d3bb-4f9e-9030-f1d3f6640fd9','matematicas',1,'Regla de tres simple directa','Un vehículo consume 18 litros de combustible para recorrer 216 km. ¿Cuántos kilómetros recorrerá con 25 litros bajo las mismas condiciones?','1. Organizar los datos (relación directa: más litros -> más kilómetros): 18 L -> 216 km
25 L -> x km
2. Plantear y resolver: x = (25 × 216) / 18
3. Simplificamos 216 ÷ 18 = 12: x = 25 × 12 = 300 km
Resultado final: Recorrerá 300 km.',2,3,'Nivel 3: Regla de tres simple directa','6. Razones, Proporciones y Porcentajes','RAZ-P-05',''),
('9da0a5d4-14bf-4506-873a-ce47592af02d','matematicas',1,'Regla de tres simple inversa','Una bomba hidráulica de 120 litros por minuto llena un depósito en 35 minutos. Si se reemplaza por otra bomba de 210 litros por minuto, ¿cuántos minutos tardará en llenar el mismo depósito?','1. Organizar los datos (relación inversa: mayor caudal -> menos tiempo): 120 L/min -> 35 min
210 L/min -> t min
2. Multiplicar en línea (inversa) y despejar t: 210 · t = 120 × 35 => 210t = 4.200 t = 4.200 / 210 = 20 minutos
Resultado final: Tardará 20 minutos.',2,3,'Nivel 3: Regla de tres simple inversa','6. Razones, Proporciones y Porcentajes','RAZ-P-06',''),
('c2e87d14-8a4c-45e1-b7da-5f27dff6120c','matematicas',1,'Cálculo de porcentajes y descuentos comerciales','Un equipo de sonido tiene un precio de lista de $250 y ofrece un descuento comercial del 18%. Calcula el monto del descuento y el precio final a pagar.','1. Calcular el 18% de $250: Descuento = 250 × (18 / 100) = 250 × 0,18 = $45
2. Restar el descuento al precio de lista: Precio final = 250 - 45 = $205
Resultado final: Descuento: $45.
Precio final: $205.',2,4,'Nivel 4: Cálculo de porcentajes y descuentos comerciales','6. Razones, Proporciones y Porcentajes','RAZ-P-07',''),
('04082acf-0e15-4fc1-b358-35fddb6c2f5e','matematicas',1,'Aumentos porcentuales e impuestos','Una factura de servicios y materiales suma $140 antes de impuestos. Si se aplica un impuesto del 16%, calcula el monto del impuesto y el total final a pagar.','1. Calcular el 16% de $140: Impuesto = 140 × (16 / 100) = 140 × 0,16 = $22,40
2. Sumar el impuesto al monto base: Total a pagar = 140 + 22,40 = $162,40
Resultado final: Impuesto (16%): $22,40.
Total a pagar: $162,40.',2,4,'Nivel 4: Aumentos porcentuales e impuestos','6. Razones, Proporciones y Porcentajes','RAZ-P-08',''),
('99acca2b-702a-4bd1-8d57-2a6e2fa98867','matematicas',1,'Interés simple','Se deposita un capital C = $1.200 a una tasa de interés simple anual del 5% durante 3 años. Calcula el interés generado (I = C · r · t) y el monto total acumulado al final del plazo.','Convertir la tasa porcentual a decimal: r = 5% = 0,05 anual; tiempo t = 3 años.
2. Calcular el interés simple: I = 1.200 × 0,05 × 3 = 60 × 3 = $180
3. Calcular el monto total acumulado (M = C + I): M = 1.200 + 180 = $1.380
Resultado final: Interés generado: $180.
Monto total acumulado: $1.380.',2,5,'Nivel 5: Interés simple','6. Razones, Proporciones y Porcentajes','RAZ-P-09',''),
('058b6c01-c152-44b2-81ab-2316a62af3b4','matematicas',2,'Ecuación lineal con fracciones en ambos lados','Halla x en: (1/2)x - 1/4 = (3/4)x + 1/2.','Agrupamos términos con x a la derecha y constantes a la izquierda: -1/4 - 1/2 = (3/4)x - (1/2)x.
Simplificamos: -3/4 = (1/4)x -> x = -3.
Resultado final: x = -3.',1,4,'Nivel 4: Ecuación lineal con fracciones en ambos lados','1. Repaso y Profundización en ℤ y ℚ','U2-01-07',''),
('65291dc0-5767-4737-8969-c623ec8d22aa','matematicas',1,'Problema integrador (mezclas y porcentajes)','Una solución desinfectante de 500 mL contiene un 12% de principio activo. Se le agregan 100 mL de agua pura sin variar la cantidad de principio activo. ¿Qué porcentaje de principio activo tiene ahora la nueva mezcla?','1. Hallar la cantidad de principio activo inicial (12% de 500 mL): Principio activo = 500 × (12 / 100) = 60 mL
2. Calcular el volumen total de la nueva mezcla: Volumen total = 500 mL + 100 mL = 600 mL
3. Calcular el nuevo porcentaje respecto al total (600 mL): Porcentaje = (60 / 600) × 100% = (1 / 10) × 100% = 10%
Resultado final: La nueva mezcla contiene un 10% de principio activo.',2,6,'Nivel 6: Problema integrador (mezclas y porcentajes)','6. Razones, Proporciones y Porcentajes','RAZ-P-10',''),
('28becacb-db9c-4987-a733-ec26ffafd2ba','matematicas',1,'Posiciones relativas de dos rectas','Dos calles de un plano urbano no tienen puntos en común y conservan siempre la misma separación, mientras que una tercera calle las corta formando ángulos de 90° con ambas. Clasifica los pares de rectas.','Las dos primeras calles no se intersecan y mantienen distancia constante -> son rectas paralelas.
La tercera calle corta a cada una de las paralelas en un punto -> es secante respecto a cada una.
Como los ángulos de intersección miden 90°, la tercera calle es perpendicular a ambas rectas paralelas.
Resultado final: Las dos primeras son paralelas y la tercera es perpendicular a cada una de ellas.',3,1,'Nivel 1: Posiciones relativas de dos rectas','7. Nociones Fundamentales de Geometría','GEO-N-02',''),
('7c6543ac-9255-4052-a411-4e87c43f78c9','matematicas',1,'Clasificación de ángulos según su medida','Clasifica los ángulos de 35°, 90°, 128° y 180° según su abertura.','35° es menor que 90° -> ángulo agudo.
90° mide exactamente un cuarto de giro -> ángulo recto.
128° está entre 90° y 180° -> ángulo obtuso.
180° forma una línea recta -> ángulo llano.
Resultado final: 35° (agudo), 90° (recto), 128° (obtuso) y 180° (llano).',3,2,'Nivel 2: Clasificación de ángulos según su medida','7. Nociones Fundamentales de Geometría','GEO-N-03',''),
('42da90d8-318b-4490-aa8e-5074bbf12991','matematicas',1,'Ángulos complementarios','Calcula el complemento de un ángulo que mide 37° 25′.','Dos ángulos son complementarios cuando suman 90°. Expresamos 90° como 89° 60′.
Restamos los minutos: 60′ - 25′ = 35′.
Restamos los grados: 89° - 37° = 52°.
Resultado final: El ángulo complementario mide 52° 35′.',3,2,'Nivel 2: Ángulos complementarios','7. Nociones Fundamentales de Geometría','GEO-N-04',''),
('eab5382b-82f4-41ca-ab34-fb8bf561bb88','matematicas',1,'Ángulos suplementarios','Dos ángulos son suplementarios y uno mide 114° 40′. Halla la medida del otro ángulo.','Dos ángulos suplementarios suman 180°. Reescribimos 180° como 179° 60′.
Restamos los minutos: 60′ - 40′ = 20′.
Restamos los grados: 179° - 114° = 65°.
Resultado final: El ángulo suplementario mide 65° 20′.',3,3,'Nivel 3: Ángulos suplementarios','7. Nociones Fundamentales de Geometría','GEO-N-05',''),
('561ce4c1-980f-4a11-88e5-70b2600bd200','matematicas',1,'Ángulos opuestos por el vértice y adyacentes','Al cortarse dos rectas se forma un ángulo de 62°. Determina la medida de su opuesto por el vértice y de cada ángulo adyacente a él.','Los ángulos opuestos por el vértice son congruentes (iguales), por lo que el opuesto mide 62°.
Cada ángulo adyacente forma un par lineal (suplementario) con el de 62°: 180° - 62° = 118°.
Resultado final: Opuesto por el vértice = 62°; cada adyacente = 118°.',3,3,'Nivel 3: Ángulos opuestos por el vértice y adyacentes','7. Nociones Fundamentales de Geometría','GEO-N-06',''),
('5f10b29c-3c46-4b84-b023-ce18db99b3c2','matematicas',1,'Suma en el sistema sexagesimal','Efectúa la suma: (28° 45′ 35″) + (19° 32′ 40″).','Segundos: 35″ + 40″ = 75″ = 1′ + 15″ (escribimos 15″ y llevamos 1′).
Minutos: 45′ + 32′ + 1′ = 78′ = 1° + 18′ (escribimos 18′ y llevamos 1°).
Grados: 28° + 19° + 1° = 48°.
Resultado final: 48° 18′ 15″.',3,4,'Nivel 4: Suma en el sistema sexagesimal','7. Nociones Fundamentales de Geometría','GEO-N-07',''),
('f9e6e8c0-b271-4600-8152-fa533d95b66b','matematicas',1,'Resta en el sistema sexagesimal','Calcula: (74° 15′ 20″) - (36° 42′ 50″).','Como 20″ < 50″ pedimos 1′ a 15′ (queda 14′) y sumamos 60″: 80″ - 50″ = 30″.
Como 14′ < 42′ pedimos 1° a 74° (queda 73°) y sumamos 60′: 74′ - 42′ = 32′.
Grados: 73° - 36° = 37°.
Resultado final: 37° 32′ 30″.',3,4,'Nivel 4: Resta en el sistema sexagesimal','7. Nociones Fundamentales de Geometría','GEO-N-08',''),
('33ff7907-9c91-46df-900f-5973597d7a12','matematicas',1,'Multiplicación de un ángulo por un natural','Calcula el triple del ángulo 16° 24′ 18″.','Multiplicamos segundos por 3: 18″ × 3 = 54″.
Multiplicamos minutos por 3: 24′ × 3 = 72′ = 1° + 12′ (queda 12′ y llevamos 1°).
Multiplicamos grados por 3 y sumamos 1°: (16° × 3) + 1° = 48° + 1° = 49°.
Resultado final: 49° 12′ 54″.',3,5,'Nivel 5: Multiplicación de un ángulo por un natural','7. Nociones Fundamentales de Geometría','GEO-N-09',''),
('f0fe05d7-7547-41f6-9c8d-9c392ff85202','matematicas',1,'Ángulo interior de un polígono regular','Calcula la medida de cada ángulo interior de un pentágono regular (5 lados iguales).','1. Hallamos la suma de ángulos interiores con n = 5: S = 180° × (5 - 2) = 180° × 3 = 540°.
2. Como es regular, los 5 ángulos interiores son iguales: 540° ÷ 5 = 108°.
Resultado final: Cada ángulo interior del pentágono regular mide 108°.',3,2,'Nivel 2: Ángulo interior de un polígono regular','8. Polígonos, Triángulos y Circunferencia','POL-T-02',''),
('6f379170-1df4-4914-81e4-fb1764770342','matematicas',1,'Clasificación de triángulos por sus lados','Clasifica según sus lados los triángulos con medidas: a) 5 cm, 5 cm, 5 cm; b) 7 cm, 7 cm, 4 cm; c) 3 cm, 4 cm, 5 cm.','Tres lados iguales (5 cm) -> triángulo equilátero.
Dos lados iguales (7 cm) y uno desigual (4 cm) -> triángulo isósceles.
Tres lados de distinta longitud (3 cm, 4 cm, 5 cm) -> triángulo escaleno.
Resultado final: a) equilátero; b) isósceles; c) escaleno.',3,2,'Nivel 2: Clasificación de triángulos por sus lados','8. Polígonos, Triángulos y Circunferencia','POL-T-03',''),
('797ff44f-3c8f-4db8-968c-910b83d8d410','matematicas',1,'Clasificación de triángulos por sus ángulos','Clasifica según sus ángulos los triángulos cuyos ángulos internos miden: a) 60°, 70°, 50°; b) 90°, 55°, 35°; c) 115°, 40°, 25°.','Todos los ángulos son menores que 90° -> triángulo acutángulo.
Tiene un ángulo recto de 90° -> triángulo rectángulo.
Tiene un ángulo obtuso de 115° (> 90°) -> triángulo obtusángulo.
Resultado final: a) acutángulo; b) rectángulo; c) obtusángulo.',3,3,'Nivel 3: Clasificación de triángulos por sus ángulos','8. Polígonos, Triángulos y Circunferencia','POL-T-04',''),
('9ec060f8-e997-41b1-aa68-677e570322d5','matematicas',1,'Suma de ángulos interiores de un triángulo','En un triángulo, dos ángulos interiores miden 48° y 77°. Calcula la medida del tercer ángulo.','La suma de los tres ángulos interiores de cualquier triángulo es 180°.
Sumamos los ángulos conocidos: 48° + 77° = 125°.
Restamos de 180°: 180° - 125° = 55°.
Resultado final: El tercer ángulo mide 55°.',3,3,'Nivel 3: Suma de ángulos interiores de un triángulo','8. Polígonos, Triángulos y Circunferencia','POL-T-05',''),
('e21e2e51-66a3-45fc-bc32-61ff33ca5abe','matematicas',1,'Triángulo isósceles y propiedad de 180°','En un triángulo isósceles, el ángulo desigual (en el vértice) mide 40°. ¿Cuánto mide cada uno de los dos ángulos iguales en la base?','Restamos el ángulo del vértice a 180°: 180° - 40° = 140°.
Como los dos ángulos de la base son iguales, dividimos entre 2: 140° ÷ 2 = 70°.
Resultado final: Cada ángulo de la base mide 70°.',3,4,'Nivel 4: Triángulo isósceles y propiedad de 180°','8. Polígonos, Triángulos y Circunferencia','POL-T-06',''),
('6a4890cb-c02b-4479-9b45-7fdbf4f93ef2','matematicas',1,'Cuadriláteros y suma de ángulos internos','En un cuadrilátero, tres de sus ángulos interiores miden 95°, 85° y 110°. Calcula el cuarto ángulo interior.','La suma de los ángulos interiores de un cuadrilátero es 180° × (4 - 2) = 360°.
Sumamos los tres ángulos dados: 95° + 85° + 110° = 290°.
Restamos de 360°: 360° - 290° = 70°.
Resultado final: El cuarto ángulo interior mide 70°.',3,4,'Nivel 4: Cuadriláteros y suma de ángulos internos','8. Polígonos, Triángulos y Circunferencia','POL-T-07',''),
('01aa4494-6bfa-4006-83dc-4df14d0a96a5','matematicas',1,'Propiedades de paralelogramos','En un paralelogramo, un ángulo interior mide 68°. Halla la medida del ángulo opuesto y de un ángulo consecutivo.','En un paralelogramo, los ángulos opuestos son iguales -> el ángulo opuesto mide 68°.
Los ángulos consecutivos son suplementarios (suman 180°) -> 180° - 68° = 112°.
Resultado final: El ángulo opuesto mide 68° y el consecutivo mide 112°.',3,5,'Nivel 5: Propiedades de paralelogramos','8. Polígonos, Triángulos y Circunferencia','POL-T-08',''),
('5eab36d0-c8c9-4e22-9242-4d1650fafdc4','matematicas',1,'Elementos de la circunferencia y círculo','Una señal circular tiene un diámetro de 24 cm. Determina su radio y explica la diferencia entre cuerda y diámetro.','El radio es la mitad del diámetro: r = 24 ÷ 2 = 12 cm.
Una cuerda une dos puntos cualesquiera de la circunferencia; el diámetro es la cuerda de mayor longitud porque pasa por el centro.
Resultado final: El radio mide 12 cm; el diámetro es una cuerda que pasa por el centro (doble del radio).',3,5,'Nivel 5: Elementos de la circunferencia y círculo','8. Polígonos, Triángulos y Circunferencia','POL-T-09',''),
('ba5e3482-77e2-49c3-a198-4c5574be554a','matematicas',1,'Relación con π en una circunferencia','Si la longitud de una circunferencia es aproximadamente 62,8 cm usando π ≈ 3,14, calcula su diámetro y su radio.','La longitud de la circunferencia es L = π × d, de donde d = L ÷ π.
Calculamos el diámetro: d = 62,8 ÷ 3,14 = 20 cm.
Calculamos el radio: r = 20 ÷ 2 = 10 cm.
Resultado final: El diámetro mide 20 cm y el radio mide 10 cm.',3,6,'Nivel 6: Relación con π en una circunferencia','8. Polígonos, Triángulos y Circunferencia','POL-T-10',''),
('c6420c2c-c06d-432e-869f-56074b51e7af','fisica',3,'Resta de vectores en componentes','Si u = (7, 4) y v = (3, 1), halla u - v.','(7 - 3, 4 - 1) = (4, 3).
Resultado final: (4, 3).',1,5,'Nivel 5: Resta de vectores en componentes','2. Vectores en el Plano','F3-02-09',''),
('eb2ccc01-ec5c-4fa8-8918-a401512c0b2e','matematicas',1,'Conversiones de longitud en el SI','Convierte 3,45 km a metros y 185 cm a metros.','1 km = 1.000 m -> 3,45 × 1.000 = 3.450 m.
1 m = 100 cm -> 185 ÷ 100 = 1,85 m.
Resultado final: 3,45 km = 3.450 m; 185 cm = 1,85 m.',3,1,'Nivel 1: Conversiones de longitud en el SI','9. Sistema Métrico, Perímetro, Área y Volumen','MET-V-01',''),
('f83045c0-4b10-43f4-b3d1-e64e1cc40d32','matematicas',1,'Conversiones de masa y capacidad en el SI','Expresa 2,5 kg en gramos y 750 mL en litros.','1 kg = 1.000 g -> 2,5 × 1.000 = 2.500 g.
1 L = 1.000 mL -> 750 ÷ 1.000 = 0,75 L.
Resultado final: 2,5 kg = 2.500 g; 750 mL = 0,75 L.',3,1,'Nivel 1: Conversiones de masa y capacidad en el SI','9. Sistema Métrico, Perímetro, Área y Volumen','MET-V-02',''),
('c2ccc9e7-06bc-4e7a-8f78-24bdc063a61b','matematicas',2,'Dos binomios con un término común','Desarrolla: (x + 4)(x + 9).','Aplicamos (x + a)(x + b) = x² + (a + b)x + ab.
x² + (4 + 9)x + (4 × 9) = x² + 13x + 36.
Resultado final: x² + 13x + 36.',2,2,'Nivel 2: Dos binomios con un término común','6. Productos Notables (Introducción)','U2-06-04',''),
('2da2d1ab-a3bc-4c30-b4bf-48de0eb1264e','matematicas',1,'Conversiones de superficie y volumen','Convierte 4,2 m² a decímetros cuadrados (dm²) y 0,06 m³ a decímetros cúbicos (dm³).','En superficie, cada escalón vale 100: 1 m² = 100 dm² -> 4,2 × 100 = 420 dm².
En volumen, cada escalón vale 1.000: 1 m³ = 1.000 dm³ -> 0,06 × 1.000 = 60 dm³.
Resultado final: 4,2 m² = 420 dm²; 0,06 m³ = 60 dm³.',3,2,'Nivel 2: Conversiones de superficie y volumen','9. Sistema Métrico, Perímetro, Área y Volumen','MET-V-03',''),
('acf66532-2769-484e-8d99-f1ed00d9ef4f','matematicas',1,'Perímetro y área de un rectángulo','Una parcela rectangular mide 14 m de largo y 9 m de ancho. Calcula su perímetro y su área.','Perímetro: P = 2 × (largo + ancho) = 2 × (14 + 9) = 2 × 23 = 46 m.
Área: A = largo × ancho = 14 × 9 = 126 m².
Resultado final: Perímetro = 46 m; Área = 126 m².',3,2,'Nivel 2: Perímetro y área de un rectángulo','9. Sistema Métrico, Perímetro, Área y Volumen','MET-V-04',''),
('4d89f1d2-e134-4fc0-99be-fcb4cdab3c84','matematicas',1,'Área de un triángulo','Calcula el área de un triángulo de base 12 cm y altura 7 cm.','Aplicamos A = (base × altura) ÷ 2.
Multiplicamos base por altura: 12 × 7 = 84 cm².
Dividimos entre 2: 84 ÷ 2 = 42 cm².
Resultado final: El área del triángulo es 42 cm².',3,3,'Nivel 3: Área de un triángulo','9. Sistema Métrico, Perímetro, Área y Volumen','MET-V-05',''),
('c998f0fa-74ee-46dc-8019-30de7d7bcc96','matematicas',1,'Perímetro y área de un cuadrado','Un piso cuadrado tiene lado de 6,5 m. Determina su perímetro y su superficie.','Perímetro: P = 4 × lado = 4 × 6,5 = 26 m.
Área: A = lado² = 6,5 × 6,5 = 42,25 m².
Resultado final: Perímetro = 26 m; Área = 42,25 m².',3,3,'Nivel 3: Perímetro y área de un cuadrado','9. Sistema Métrico, Perímetro, Área y Volumen','MET-V-06',''),
('cf63882e-3557-492c-bdc1-b7fa3d2588b5','matematicas',1,'Área de un polígono regular','Calcula el área de un hexágono regular cuyo perímetro es 36 cm y su apotema mide 5,2 cm.','La fórmula del área de un polígono regular es A = (Perímetro × apotema) ÷ 2.
Producto: 36 × 5,2 = 187,2.
Dividimos entre 2: 187,2 ÷ 2 = 93,6 cm².
Resultado final: El área del hexágono regular es 93,6 cm².',3,4,'Nivel 4: Área de un polígono regular','9. Sistema Métrico, Perímetro, Área y Volumen','MET-V-07',''),
('6060508b-bc44-471c-ad78-d01990a38f6c','matematicas',1,'Longitud de circunferencia y área del círculo','Un mantel circular tiene radio r = 10 cm. Calcula su circunferencia y su área usando π ≈ 3,14.','Longitud de la circunferencia: L = 2 × π × r = 2 × 3,14 × 10 = 62,8 cm.
Área del círculo: A = π × r² = 3,14 × 10² = 3,14 × 100 = 314 cm².
Resultado final: Longitud = 62,8 cm; Área = 314 cm².',3,4,'Nivel 4: Longitud de circunferencia y área del círculo','9. Sistema Métrico, Perímetro, Área y Volumen','MET-V-08',''),
('16b8bd9c-b1ad-4924-b4b6-91f72c229f83','matematicas',1,'Volumen de un cubo y un paralelepípedo','Calcula el volumen de un cubo de arista 4 cm y el de un paralelepípedo de 5 cm × 3 cm × 2 cm.','Cubo: V = a³ = 4³ = 64 cm³.
Paralelepípedo: V = largo × ancho × alto = 5 × 3 × 2 = 30 cm³.
Resultado final: Volumen del cubo = 64 cm³; Volumen del paralelepípedo = 30 cm³.',3,5,'Nivel 5: Volumen de un cubo y un paralelepípedo','9. Sistema Métrico, Perímetro, Área y Volumen','MET-V-09',''),
('1ec990ed-0691-4e5f-aaa0-4a8a24a1f971','matematicas',1,'Volumen y capacidad de un cilindro','Un envase cilíndrico tiene radio de base r = 5 cm y altura h = 10 cm. Calcula su volumen en cm³ y su capacidad en litros (usa π ≈ 3,14; 1 L = 1.000 cm³).','Área de la base circular: Ab = π × r² = 3,14 × 5² = 3,14 × 25 = 78,5 cm².
Volumen: V = Ab × h = 78,5 × 10 = 785 cm³.
Capacidad en litros: 785 ÷ 1.000 = 0,785 L.
Resultado final: Volumen = 785 cm³; Capacidad = 0,785 L.',3,6,'Nivel 6: Volumen y capacidad de un cilindro','9. Sistema Métrico, Perímetro, Área y Volumen','MET-V-10',''),
('c79713e8-6588-48ea-925b-323654e05652','matematicas',1,'Población, muestra y tipos de variables','En un liceo de 400 estudiantes se encuesta a 50 alumnos sobre su deporte favorito y su estatura en cm. Identifica población, muestra y variables.','Población: los 400 estudiantes del liceo. Muestra: los 50 estudiantes encuestados.
Deporte favorito es una variable cualitativa nominal (categorías sin orden numérico).
Estatura en cm es una variable cuantitativa continua (admite valores decimales medidos).
Resultado final: Población = 400 estudiantes; Muestra = 50 alumnos; Deporte = cualitativa; Estatura = cuantitativa continua.',3,1,'Nivel 1: Población, muestra y tipos de variables','10. Introducción a la Estadística y Probabilidad','EST-P-01',''),
('ffc5722d-0d2b-47dc-8039-686c4ace847b','matematicas',1,'Tabla de frecuencias absolutas','En 20 hogares se registra el número de focos ahorradores: 2, 3, 2, 4, 3, 2, 1, 3, 4, 2, 3, 2, 1, 3, 4, 2, 3, 2, 3, 4. Construye el conteo de frecuencia absoluta (f).','Contamos apariciones de 1: aparece 2 veces (f = 2).
Contamos 2: aparece 7 veces (f = 7).
Contamos 3: aparece 7 veces (f = 7).
Contamos 4: aparece 4 veces (f = 4).
Verificamos el total: 2 + 7 + 7 + 4 = 20 datos.
Resultado final: f(1) = 2, f(2) = 7, f(3) = 7, f(4) = 4; total N = 20.',3,1,'Nivel 1: Tabla de frecuencias absolutas','10. Introducción a la Estadística y Probabilidad','EST-P-02',''),
('3faf0b7a-3aba-4741-9d9b-13ad70ba1cb3','matematicas',1,'Frecuencia relativa y porcentual','A partir de un total de N = 25 encuestados, 10 prefieren transporte público. Calcula su frecuencia relativa (h) y su frecuencia porcentual (%).','Frecuencia relativa: h = f ÷ N = 10 ÷ 25 = 0,40 (o 2/5).
Frecuencia porcentual: h × 100% = 0,40 × 100% = 40%.
Resultado final: Frecuencia relativa = 0,40; Frecuencia porcentual = 40%.',3,2,'Nivel 2: Frecuencia relativa y porcentual','10. Introducción a la Estadística y Probabilidad','EST-P-03',''),
('dc95c804-6616-4700-877b-562d8549823d','matematicas',2,'Binomios con término común y signos mixtos','Calcula: (x + 6)(x - 2).','Suma de no comunes: 6 + (-2) = 4; producto: 6 × (-2) = -12.
Resultado final: x² + 4x - 12.',2,3,'Nivel 3: Binomios con término común y signos mixtos','6. Productos Notables (Introducción)','U2-06-05',''),
('292f2a7a-3ffe-4e57-8d41-b55de09c886a','matematicas',1,'Ángulo central para gráfico circular','Si una categoría representa el 25% de los datos en un estudio, ¿cuántos grados le corresponden en un gráfico circular (diagrama de sectores)?','Una circunferencia completa equivale a 360°.
2. Multiplicamos la frecuencia relativa (0,25) por 360°: 0,25 × 360° = 90°.
Resultado final: Le corresponden 90° en el gráfico circular.',3,2,'Nivel 2: Ángulo central para gráfico circular','10. Introducción a la Estadística y Probabilidad','EST-P-04',''),
('abd4f1e7-7995-41f6-b83d-e1ac95af9eb2','matematicas',1,'Interpretación de gráfico de barras','Un gráfico de barras muestra libros leídos en un mes: Ana = 4, Luis = 6, Sofía = 5, Carlos = 9. ¿Cuántos libros leyeron en total y quién leyó más?','Sumamos las alturas de las barras: 4 + 6 + 5 + 9 = 24 libros.
Comparamos los valores: 9 es el mayor, correspondiente a Carlos.
Resultado final: En total leyeron 24 libros y quien leyó más fue Carlos (9 libros).',3,3,'Nivel 3: Interpretación de gráfico de barras','10. Introducción a la Estadística y Probabilidad','EST-P-05',''),
('3ffd46b3-113a-41c7-afc8-fe0b651ae463','matematicas',1,'Media aritmética (promedio)','Calcula la media aritmética de los siguientes puntajes: 12, 15, 18, 14 y 16.','Sumamos todos los datos: 12 + 15 + 18 + 14 + 16 = 75.
Dividimos entre la cantidad de datos (5): 75 ÷ 5 = 15.
Resultado final: La media aritmética es 15.',3,3,'Nivel 3: Media aritmética (promedio)','10. Introducción a la Estadística y Probabilidad','EST-P-06',''),
('a6302fc0-105c-47c2-a20e-1ecd15ab3082','matematicas',1,'Mediana de un conjunto impar de datos','Halla la mediana de las edades: 14, 12, 16, 13, 15.','Ordenamos los datos de menor a mayor: 12, 13, 14, 15, 16.
Como hay 5 datos (cantidad impar), la mediana es el valor central (tercera posición).
Resultado final: La mediana es 14.',3,4,'Nivel 4: Mediana de un conjunto impar de datos','10. Introducción a la Estadística y Probabilidad','EST-P-07',''),
('16d42312-8e29-4589-96c7-83f8da905f1c','matematicas',1,'Mediana de un conjunto par de datos','Calcula la mediana de los datos ordenados: 8, 11, 13, 15, 18, 20.','Hay 6 datos (cantidad par), por lo que tomamos los dos valores centrales (tercero y cuarto): 13 y 15.
Calculamos su promedio: (13 + 15) ÷ 2 = 28 ÷ 2 = 14.
Resultado final: La mediana es 14.',3,4,'Nivel 4: Mediana de un conjunto par de datos','10. Introducción a la Estadística y Probabilidad','EST-P-08','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('1cd0c9cc-ea70-4207-b4d5-6a5738d39004','matematicas',1,'Moda de un conjunto de datos','Determina la moda en el número de hermanos de un grupo: 1, 2, 0, 2, 3, 2, 1, 4, 2.','La moda es el dato que aparece con mayor frecuencia.
Contamos: 0 aparece 1 vez; 1 aparece 2 veces; 2 aparece 4 veces; 3 aparece 1 vez; 4 aparece 1 vez.
Resultado final: La moda es 2 hermanos.',3,5,'Nivel 5: Moda de un conjunto de datos','10. Introducción a la Estadística y Probabilidad','EST-P-09',''),
('c95c302a-9d16-4ec6-b0c6-ea747ec98f91','matematicas',1,'Experimento aleatorio y probabilidad simple','En una urna hay 3 bolas rojas, 5 bolas azules y 2 bolas verdes. Si se extrae una bola al azar, calcula la probabilidad de que sea azul y la de que no sea roja.','Total de casos posibles: 3 + 5 + 2 = 10 bolas.
Probabilidad de azul: P(azul) = 5 ÷ 10 = 1/2 = 0,5 (50%).
Casos favorables a no ser roja (azules o verdes): 5 + 2 = 7 -> P(no roja) = 7 ÷ 10 = 0,7 (70%).
Resultado final: P(azul) = 1/2 (0,5 o 50%); P(no roja) = 7/10 (0,7 o 70%).',3,6,'Nivel 6: Experimento aleatorio y probabilidad simple','10. Introducción a la Estadística y Probabilidad','EST-P-10',''),
('285e92b6-3f2b-4f76-afaf-4ad619dd83a6','matematicas',2,'Operaciones combinadas en ℤ','Calcula: -15 + [8 - (4 - 9) × 2] - (-6).','Paréntesis interno: 4 - 9 = -5. Multiplicamos por 2: (-5) × 2 = -10.
Corchete: 8 - (-10) = 8 + 10 = 18.
Operación final: -15 + 18 + 6 = 9.
Resultado final: 9.',1,1,'Nivel 1: Operaciones combinadas en ℤ','1. Repaso y Profundización en ℤ y ℚ','U2-01-01',''),
('345bc48f-a9be-48dd-8008-6c70d68973a8','matematicas',2,'Operaciones combinadas en ℚ','Resuelve: (3/4 + 1/2) ÷ (5/6 - 1/3).','Numerador: 3/4 + 2/4 = 5/4.
Denominador: 5/6 - 2/6 = 3/6 = 1/2.
División: (5/4) ÷ (1/2) = (5/4) × (2/1) = 10/4 = 5/2.
Resultado final: 5/2 (o 2,5).',1,1,'Nivel 1: Operaciones combinadas en ℚ','1. Repaso y Profundización en ℤ y ℚ','U2-01-02',''),
('38188c09-6b04-4a00-8180-d5f21546398d','matematicas',2,'Potenciación en ℚ con exponente negativo','Evalúa: (-2/3)⁻³.','Invertimos la base y cambiamos el signo del exponente: (-3/2)³.
Elevamos numerador y denominador al cubo: (-3)³ / 2³ = -27/8.
Resultado final: -27/8.',1,2,'Nivel 2: Potenciación en ℚ con exponente negativo','1. Repaso y Profundización en ℤ y ℚ','U2-01-03',''),
('2ce395da-7b9d-4917-92f4-3558f914f7c5','matematicas',2,'Propiedades de potencias de igual base','Simplifica como una sola potencia: ((3/5)⁴ × (3/5)⁻²) ÷ (3/5)².','Producto de igual base: sumamos exponentes 4 + (-2) = 2 -> (3/5)².
Cociente de igual base: restamos exponentes 2 - 2 = 0 -> (3/5)⁰ = 1.
Resultado final: (3/5)⁰ = 1.',1,2,'Nivel 2: Propiedades de potencias de igual base','1. Repaso y Profundización en ℤ y ℚ','U2-01-04',''),
('538018f6-1313-4e3b-b5dc-2176785490b3','matematicas',2,'Notación científica y operaciones','Calcula (4 × 10⁵) × (1,5 × 10⁻²) y expresa en notación científica.','Multiplicamos coeficientes: 4 × 1,5 = 6.
Sumamos exponentes de base 10: 10^(5 + (-2)) = 10³.
Resultado final: 6 × 10³ (6.000).',1,3,'Nivel 3: Notación científica y operaciones','1. Repaso y Profundización en ℤ y ℚ','U2-01-05',''),
('7c507ea8-4dab-457f-aa78-729698bfd411','matematicas',2,'Ecuación lineal en ℚ (paso directo)','Resuelve: (3/5)x + 2 = 5.','Restamos 2 a ambos miembros: (3/5)x = 3.
Multiplicamos por el inverso 5/3: x = 3 × (5/3) = 5.
Resultado final: x = 5.',1,3,'Nivel 3: Ecuación lineal en ℚ (paso directo)','1. Repaso y Profundización en ℤ y ℚ','U2-01-06',''),
('5f9992d1-9d6b-475b-8aa9-d88a58787439','matematicas',2,'Presupuesto familiar con fracciones','De un ingreso mensual de $600, se gasta 2/5 en alimentación y 1/4 en servicios. ¿Cuánto queda disponible?','Fracción gastada: 2/5 + 1/4 = 8/20 + 5/20 = 13/20.
Fracción restante: 7/20. Monto disponible: (7/20) × 600 = $210.
Resultado final: Quedan disponibles $210.',1,4,'Nivel 4: Presupuesto familiar con fracciones','1. Repaso y Profundización en ℤ y ℚ','U2-01-08',''),
('799c4a3c-bac0-4c0f-b449-12b38d542281','matematicas',2,'Escalas y proporciones aplicadas','En un plano a escala 1 : 200, un salón rectangular mide 4 cm por 6 cm. ¿Cuáles son sus medidas reales en metros?','Largo real: 6 cm × 200 = 1.200 cm = 12 m.
Ancho real: 4 cm × 200 = 800 cm = 8 m.
Resultado final: 12 m de largo por 8 m de ancho.',1,5,'Nivel 5: Escalas y proporciones aplicadas','1. Repaso y Profundización en ℤ y ℚ','U2-01-09',''),
('272c26bb-b3d7-4ce6-b649-e5f364e6f96d','matematicas',2,'Problema verbal de ecuación lineal','El triple de un número disminuido en 7 es igual a 20. ¿Cuál es el número?','Planteamos la ecuación: 3x - 7 = 20.
Sumamos 7: 3x = 27 -> dividimos entre 3: x = 9.
Resultado final: El número es 9.',1,6,'Nivel 6: Problema verbal de ecuación lineal','1. Repaso y Profundización en ℤ y ℚ','U2-01-10',''),
('4a7e5487-89c6-4e0f-9244-25ac3f05b767','matematicas',2,'Producto cartesiano de dos conjuntos','Dados A = {1, 2} y B = {a, b, c}, determina el número de pares ordenados de A × B y enuméralos.','Cardinalidad: n(A × B) = 2 × 3 = 6 pares ordenados.
Pares: (1, a), (1, b), (1, c), (2, a), (2, b), (2, c).
Resultado final: 6 pares: {(1, a), (1, b), (1, c), (2, a), (2, b), (2, c)}.',1,1,'Nivel 1: Producto cartesiano de dos conjuntos','2. Relaciones y Sistema Cartesiano','U2-02-01',''),
('26a77a3c-235c-48ef-8887-56bd5103bb50','matematicas',2,'Igualdad de pares ordenados','Si los pares ordenados (2x + 1, 7) y (9, y - 2) son iguales, calcula x e y.','Igualamos primeras componentes: 2x + 1 = 9 -> 2x = 8 -> x = 4.
Igualamos segundas componentes: 7 = y - 2 -> y = 9.
Resultado final: x = 4 e y = 9.',1,1,'Nivel 1: Igualdad de pares ordenados','2. Relaciones y Sistema Cartesiano','U2-02-02',''),
('563440e9-7b5e-4239-8535-a73cc7c873b1','matematicas',2,'Cuadrantes y ejes en el plano cartesiano','Indica en qué cuadrante o eje se ubican los puntos P(3, 5), Q(-4, 2), R(-2, -6), S(5, -1) y T(0, -4).','P(3, 5): (+, +) -> Cuadrante I; Q(-4, 2): (-, +) -> Cuadrante II.
R(-2, -6): (-, -) -> Cuadrante III; S(5, -1): (+, -) -> Cuadrante IV.
T(0, -4): abscisa 0 y ordenada -4 -> semieje y negativo.
Resultado final: P en I, Q en II, R en III, S en IV y T en el eje y negativo.',1,2,'Nivel 2: Cuadrantes y ejes en el plano cartesiano','2. Relaciones y Sistema Cartesiano','U2-02-03',''),
('8d2d19b6-885b-439a-b672-56c6c7bf97bc','matematicas',2,'Dominio y rango de una relación','Sea R = {(1, 2), (2, 4), (3, 6), (4, 8)}. Determina el dominio y el rango de R.','Dominio (primeras componentes): Dom(R) = {1, 2, 3, 4}.
Rango (segundas componentes): Ran(R) = {2, 4, 6, 8}.
Resultado final: Dom(R) = {1, 2, 3, 4} y Ran(R) = {2, 4, 6, 8}.',1,2,'Nivel 2: Dominio y rango de una relación','2. Relaciones y Sistema Cartesiano','U2-02-04',''),
('8b892ad8-cf69-44aa-8936-734aeb539f0f','matematicas',2,'Construcción de relación por regla','En A = {0, 1, 2, 3} define la relación R de pares (x, y) tales que y = 2x + 1.','Para x = 0 -> y = 1; para x = 1 -> y = 3.
Para x = 2 -> y = 5; para x = 3 -> y = 7.
Resultado final: R = {(0, 1), (1, 3), (2, 5), (3, 7)}.',1,3,'Nivel 3: Construcción de relación por regla','2. Relaciones y Sistema Cartesiano','U2-02-05',''),
('1e2ca886-ee0e-4c37-90c3-870d1af4356d','matematicas',2,'Punto medio de un segmento en el plano','Halla el punto medio entre A(2, 4) y B(6, 10) usando M = ((x1 + x2)/2, (y1 + y2)/2).','Abscisa media: (2 + 6) / 2 = 8 / 2 = 4.
Ordenada media: (4 + 10) / 2 = 14 / 2 = 7.
Resultado final: M(4, 7).',1,3,'Nivel 3: Punto medio de un segmento en el plano','2. Relaciones y Sistema Cartesiano','U2-02-06',''),
('1d5a1a6d-9c47-46a6-97a3-1c2a92cdfdfd','matematicas',2,'Simetría respecto al eje x y al eje y','Dado el punto A(3, -5), halla su simétrico respecto al eje x y respecto al eje y.','Simétrico respecto al eje x: cambia el signo de y -> A′(3, 5).
Simétrico respecto al eje y: cambia el signo de x -> A″(-3, -5).
Resultado final: Respecto al eje x: (3, 5); respecto al eje y: (-3, -5).',1,4,'Nivel 4: Simetría respecto al eje x y al eje y','2. Relaciones y Sistema Cartesiano','U2-02-07',''),
('7e1c45f9-62a3-4bc5-a7a6-b231dffddc1f','matematicas',2,'Relación de divisibilidad como relación binaria','En C = {2, 3, 4, 6} forma los pares (x, y) donde x es divisor de y (con x ≠ y).','2 divide a 4 y a 6 -> (2, 4), (2, 6).
3 divide a 6 -> (3, 6).
Resultado final: {(2, 4), (2, 6), (3, 6)}.',1,4,'Nivel 4: Relación de divisibilidad como relación binaria','2. Relaciones y Sistema Cartesiano','U2-02-08',''),
('a1b1eb25-74a5-4b2f-ad89-5a73e0c8e7ca','matematicas',2,'Ubicación de un rectángulo en el plano','Tres vértices de un rectángulo son (1, 1), (5, 1) y (5, 4). Determina el cuarto vértice.','Los lados son horizontales y verticales; el cuarto vértice comparte x = 1 con (1, 1) e y = 4 con (5, 4).
Resultado final: (1, 4).',1,5,'Nivel 5: Ubicación de un rectángulo en el plano','2. Relaciones y Sistema Cartesiano','U2-02-09',''),
('da93db8c-51a8-4b68-af5f-60ea946fb0cb','matematicas',2,'Referencia espacial en plano urbano','Una plaza está en (2, 3) y una escuela en (5, 7). ¿Cuántas cuadras se avanza al este y cuántas al norte?','Avance horizontal (este, eje x): 5 - 2 = 3 cuadras.
Avance vertical (norte, eje y): 7 - 3 = 4 cuadras.
Resultado final: 3 cuadras al este y 4 cuadras al norte.',1,6,'Nivel 6: Referencia espacial en plano urbano','2. Relaciones y Sistema Cartesiano','U2-02-10',''),
('af2a3c54-0561-4845-b54c-d6884913a22a','matematicas',2,'Evaluación de una función afín','Dada f(x) = 3x + 2, calcula f(-1), f(0) y f(4).','f(-1) = 3(-1) + 2 = -3 + 2 = -1.
f(0) = 3(0) + 2 = 2.
f(4) = 3(4) + 2 = 12 + 2 = 14.
Resultado final: f(-1) = -1, f(0) = 2 y f(4) = 14.',1,1,'Nivel 1: Evaluación de una función afín','3. Función Afín (Lineal)','U2-03-01',''),
('3431633d-7280-419b-a905-dbc1df38ce24','matematicas',2,'Pendiente y ordenada en el origen','Identifica la pendiente (m) y la ordenada en el origen (b) en f(x) = -2x + 5 e indica si es creciente o decreciente.','Comparando con f(x) = mx + b: m = -2 y b = 5.
Como m < 0, la función es decreciente.
Resultado final: m = -2, b = 5; función decreciente.',1,1,'Nivel 1: Pendiente y ordenada en el origen','3. Función Afín (Lineal)','U2-03-02',''),
('2f6b4f30-4eaf-4cb9-ad5e-c1c24762e727','matematicas',2,'Puntos de corte con los ejes','Halla los cortes con los ejes x e y de la recta y = 2x - 6.','Corte con eje y (x = 0): y = 2(0) - 6 = -6 -> punto (0, -6).
Corte con eje x (y = 0): 0 = 2x - 6 -> 2x = 6 -> x = 3 -> punto (3, 0).
Resultado final: Corte en y: (0, -6); corte en x: (3, 0).',1,2,'Nivel 2: Puntos de corte con los ejes','3. Función Afín (Lineal)','U2-03-03',''),
('dc5d3244-b340-435a-84b1-5969cb43e470','matematicas',2,'Cálculo de pendiente a partir de dos puntos','Calcula la pendiente de la recta que pasa por (1, 3) y (4, 9) mediante m = (y2 - y1)/(x2 - x1).','Sustituimos: m = (9 - 3) / (4 - 1) = 6 / 3 = 2.
Resultado final: m = 2.',1,2,'Nivel 2: Cálculo de pendiente a partir de dos puntos','3. Función Afín (Lineal)','U2-03-04',''),
('d301f86d-55bc-4d39-9522-1f2b8a73b5a8','matematicas',2,'Construcción de tabla de valores','Completa los valores de y para f(x) = -x + 4 cuando x toma los valores -2, 0, 2 y 4.','x = -2 -> y = 6; x = 0 -> y = 4.
x = 2 -> y = 2; x = 4 -> y = 0.
Resultado final: Pares (-2, 6), (0, 4), (2, 2) y (4, 0).',1,3,'Nivel 3: Construcción de tabla de valores','3. Función Afín (Lineal)','U2-03-05',''),
('24b07e5c-ea08-4d47-b20f-78d7fbce6736','matematicas',2,'Ecuación a partir de m y un punto','Halla la función afín y = mx + b con pendiente m = 3 que pasa por el punto (2, 8).','Sustituimos m = 3, x = 2 e y = 8: 8 = 3(2) + b -> 8 = 6 + b -> b = 2.
Resultado final: y = 3x + 2.',1,3,'Nivel 3: Ecuación a partir de m y un punto','3. Función Afín (Lineal)','U2-03-06',''),
('808c37c3-7aa1-46bf-8b4d-2e50a0095e90','matematicas',2,'Tarifa de servicio con cargo fijo','Un servicio de agua cobra un cargo fijo de $4 más $1,50 por metro cúbico consumido. Escribe la función de costo y calcula para 8 m³.','Función: C(x) = 1,5x + 4.
Para x = 8: C(8) = 1,5(8) + 4 = 12 + 4 = $16.
Resultado final: C(x) = 1,5x + 4; para 8 m³ paga $16.',1,4,'Nivel 4: Tarifa de servicio con cargo fijo','3. Función Afín (Lineal)','U2-03-07',''),
('5ffc8283-be69-4d0b-90e9-b4f0f8ca7272','matematicas',2,'Movimiento rectilíneo uniforme (MRU)','Un móvil parte de posición 10 m con velocidad constante de 5 m/s. Escribe d(t) y halla su posición a los 6 s.','Ecuación: d(t) = 5t + 10.
Para t = 6: d(6) = 5(6) + 10 = 40 m.
Resultado final: d(t) = 5t + 10; posición a los 6 s: 40 m.',1,4,'Nivel 4: Movimiento rectilíneo uniforme (MRU)','3. Función Afín (Lineal)','U2-03-08',''),
('cdbf617d-7e47-42ba-9ee6-3203074d79d4','matematicas',2,'Costos de producción','Producir cuadernos tiene costo fijo de $50 y costo variable de $2 por unidad. ¿Cuántos se producen si el costo total es $130?','Planteamos 2x + 50 = 130 -> 2x = 80 -> x = 40.
Resultado final: 40 cuadernos.',1,5,'Nivel 5: Costos de producción','3. Función Afín (Lineal)','U2-03-09',''),
('9487a675-0751-45c3-ac52-7cda5e4c8912','matematicas',2,'Comparación de crecimiento de dos funciones','Compara f(x) = 4x - 1 y g(x) = -2x + 11 para x = 2.','f(2) = 4(2) - 1 = 7; g(2) = -2(2) + 11 = 7.
En x = 2 coinciden en valor (7), pero f es creciente y g es decreciente.
Resultado final: Ambos valen 7 en x = 2; f crece y g decrece.',1,6,'Nivel 6: Comparación de crecimiento de dos funciones','3. Función Afín (Lineal)','U2-03-10',''),
('7d1f3fb7-8a49-42e8-b85a-2496e6768a1d','matematicas',2,'Traducción del lenguaje común al simbólico','Expresa en lenguaje algebraico: "la mitad de un número aumentado en el doble de otro número".','Sea x el primer número: su mitad es x/2.
Sea y el segundo número: su doble es 2y.
Resultado final: x/2 + 2y.',2,1,'Nivel 1: Traducción del lenguaje común al simbólico','4. Expresiones Algebraicas y Monomios','U2-04-01',''),
('e114a172-dabd-4d07-8c13-eb3f3eecb36d','matematicas',2,'Elementos y grado de un monomio','En el monomio -7x³y²z, identifica signo, coeficiente, parte literal, grados relativos y grado absoluto.','Signo: negativo (-); coeficiente: -7; parte literal: x³y²z.
Grados relativos: respecto a x es 3, a y es 2, a z es 1. Grado absoluto: 3 + 2 + 1 = 6.
Resultado final: Coeficiente -7; GR(x) = 3, GR(y) = 2, GR(z) = 1; GA = 6.',2,1,'Nivel 1: Elementos y grado de un monomio','4. Expresiones Algebraicas y Monomios','U2-04-02',''),
('6ca7d01e-bf69-4cde-a156-b34c96ba1e46','matematicas',2,'Identificación de términos semejantes','Selecciona los términos semejantes a 5a²b entre: -3ab², 8a²b, -a²b y 4a³b.','Deben tener exactamente las mismas variables con los mismos exponentes (a²b).
Cumplen 8a²b y -a²b.
Resultado final: 8a²b y -a²b.',2,2,'Nivel 2: Identificación de términos semejantes','4. Expresiones Algebraicas y Monomios','U2-04-03',''),
('27221ca6-6ec3-4db0-bfd0-823c0906690a','matematicas',2,'Reducción de términos semejantes','Reduce: 9x - 4y + 3x + 7y - 2x.','Agrupamos términos en x: (9 + 3 - 2)x = 10x.
Agrupamos términos en y: (-4 + 7)y = 3y.
Resultado final: 10x + 3y.',2,2,'Nivel 2: Reducción de términos semejantes','4. Expresiones Algebraicas y Monomios','U2-04-04',''),
('8dbe8e98-8d1c-420a-8b4a-369f98790011','matematicas',2,'Reducción con signos de agrupación','Simplifica: 5m - [2m - (3m - 4) + 1].','Eliminamos paréntesis: 2m - 3m + 4 + 1 = -m + 5.
Eliminamos corchete y restamos: 5m - (-m + 5) = 5m + m - 5 = 6m - 5.
Resultado final: 6m - 5.',2,3,'Nivel 3: Reducción con signos de agrupación','4. Expresiones Algebraicas y Monomios','U2-04-05',''),
('55521b2f-bf3c-4c3e-9330-30e9b09d041d','matematicas',2,'Valor numérico de una expresión algebraica','Calcula el valor numérico de 2a² - 3ab + b cuando a = 2 y b = -1.','2(2)² - 3(2)(-1) + (-1) = 2(4) + 6 - 1.
Operamos: 8 + 6 - 1 = 13.
Resultado final: 13.',2,3,'Nivel 3: Valor numérico de una expresión algebraica','4. Expresiones Algebraicas y Monomios','U2-04-06',''),
('51a13070-2b4f-46ae-8034-a8a3b909531a','matematicas',2,'Generalización de patrón numérico','Escribe la expresión general del n-ésimo término de la sucesión 5, 8, 11, 14, ... y halla el término 10.','Aumenta de 3 en 3: 3n + 2 (comprobamos: n = 1 da 5, n = 2 da 8).
Para n = 10: 3(10) + 2 = 32.
Resultado final: Expresión 3n + 2; décimo término = 32.',2,4,'Nivel 4: Generalización de patrón numérico','4. Expresiones Algebraicas y Monomios','U2-04-08',''),
('30420d33-dcc7-4146-abec-b822ee3646c1','matematicas',2,'Fórmula geométrica en lenguaje algebraico','Un rectángulo tiene base b y altura igual a la base más 3. Expresa su perímetro en función de b.','Altura: h = b + 3.
Perímetro: P = 2(b + b + 3) = 2(2b + 3) = 4b + 6.
Resultado final: P = 4b + 6.',2,5,'Nivel 5: Fórmula geométrica en lenguaje algebraico','4. Expresiones Algebraicas y Monomios','U2-04-09',''),
('0b627a7f-a96c-4b4e-ac76-83645591f972','matematicas',2,'Fórmula física sencilla','Si la distancia recorrida es d = v · t, halla d cuando v = 12 m/s y t = 4,5 s.','Sustituimos: d = 12 × 4,5 = 54 m.
Resultado final: d = 54 m.',2,6,'Nivel 6: Fórmula física sencilla','4. Expresiones Algebraicas y Monomios','U2-04-10',''),
('803cada9-8332-4b6f-baee-34ad6f7fe2fc','matematicas',2,'Clasificación, grado y orden de un polinomio','Dado P(x) = 2x - 5x³ + 4 + x², ordénalo en forma descendente, indica su grado y si está completo.','Ordenado descendente: P(x) = -5x³ + x² + 2x + 4.
Grado: 3; está completo (tiene términos de grado 3, 2, 1 y 0).
Resultado final: -5x³ + x² + 2x + 4; grado 3, completo.',2,1,'Nivel 1: Clasificación, grado y orden de un polinomio','5. Polinomios y Operaciones Básicas','U2-05-01',''),
('e67bafa8-39fe-4d99-b117-266242e7f6f5','matematicas',2,'Adición de polinomios','Suma P(x) = 3x² + 4x - 1 y Q(x) = 2x² - 6x + 5.','Agrupamos términos semejantes: (3 + 2)x² + (4 - 6)x + (-1 + 5).
Resultado final: 5x² - 2x + 4.',2,1,'Nivel 1: Adición de polinomios','5. Polinomios y Operaciones Básicas','U2-05-02',''),
('56ae72a2-9cd8-4f63-8b45-6e15259c0016','matematicas',2,'Sustracción de polinomios','Resta P(x) - Q(x) siendo P(x) = 6x² - 3x + 8 y Q(x) = 2x² + 5x - 3.','Cambiamos signos a Q(x): (6x² - 3x + 8) - 2x² - 5x + 3.
Reducimos: (6 - 2)x² + (-3 - 5)x + (8 + 3) = 4x² - 8x + 11.
Resultado final: 4x² - 8x + 11.',2,2,'Nivel 2: Sustracción de polinomios','5. Polinomios y Operaciones Básicas','U2-05-03',''),
('ce90ca57-c5a5-47f0-b189-ddb61f4ed38c','matematicas',2,'Multiplicación de monomios','Calcula: (-3x²y³) × (4x³y).','Multiplicamos coeficientes: -3 × 4 = -12.
Sumamos exponentes de igual base: x^(2+3) y^(3+1) = x⁵y⁴.
Resultado final: -12x⁵y⁴.',2,2,'Nivel 2: Multiplicación de monomios','5. Polinomios y Operaciones Básicas','U2-05-04',''),
('32a3d0be-5824-4b32-b926-0f5f04f05bfb','matematicas',2,'Multiplicación de un monomio por un polinomio','Efectúa: 2x(3x² - 5x + 1).','Aplicamos propiedad distributiva: 2x(3x²) + 2x(-5x) + 2x(1).
Resulta: 6x³ - 10x² + 2x.
Resultado final: 6x³ - 10x² + 2x.',2,3,'Nivel 3: Multiplicación de un monomio por un polinomio','5. Polinomios y Operaciones Básicas','U2-05-05',''),
('928cc10f-f0d3-44b2-b68d-8bbd92fabc25','matematicas',2,'Multiplicación de dos polinomios','Multiplica: (x + 3)(2x - 1).','x(2x - 1) + 3(2x - 1) = 2x² - x + 6x - 3.
Reducimos términos semejantes: 2x² + 5x - 3.
Resultado final: 2x² + 5x - 3.',2,3,'Nivel 3: Multiplicación de dos polinomios','5. Polinomios y Operaciones Básicas','U2-05-06',''),
('5d0d0103-c57b-4d4c-904f-5c7d9afce633','matematicas',2,'División de un polinomio entre un monomio','Divide: (12x⁴ - 8x³ + 4x²) ÷ (4x²).','Dividimos cada término entre 4x²: 12x⁴/4x² - 8x³/4x² + 4x²/4x².
Resultado final: 3x² - 2x + 1.',2,4,'Nivel 4: División de un polinomio entre un monomio','5. Polinomios y Operaciones Básicas','U2-05-07',''),
('a3ac366d-36db-4b3e-85ab-b7e003fc44c2','matematicas',2,'División entera entre polinomios','Halla cociente y residuo al dividir (x² + 5x + 6) entre (x + 2).','x² ÷ x = x; multiplicamos x(x + 2) = x² + 2x y restamos: queda 3x + 6.
3x ÷ x = 3; multiplicamos 3(x + 2) = 3x + 6 y restamos: residuo 0.
Resultado final: Cociente = x + 3; Residuo = 0.',2,4,'Nivel 4: División entera entre polinomios','5. Polinomios y Operaciones Básicas','U2-05-08',''),
('32a64492-1134-4784-a8ed-61779256a191','matematicas',2,'Área simbólica de un rectángulo','Un rectángulo tiene base (2x + 3) y altura (x + 1). Expresa su área como polinomio.','Área = (2x + 3)(x + 1) = 2x² + 2x + 3x + 3.
Resultado final: Área = 2x² + 5x + 3.',2,5,'Nivel 5: Área simbólica de un rectángulo','5. Polinomios y Operaciones Básicas','U2-05-09',''),
('8f304386-7846-4e6a-9602-7ed39d3e0c0f','matematicas',2,'Volumen simbólico de un prisma rectangular','Una caja rectangular tiene dimensiones x, (x + 2) y 3. Expresa su volumen.','V = 3x(x + 2) = 3x² + 6x.
Resultado final: V = 3x² + 6x.',2,6,'Nivel 6: Volumen simbólico de un prisma rectangular','5. Polinomios y Operaciones Básicas','U2-05-10','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('66f24b40-8a55-4838-b5d6-fc26e0f676ae','matematicas',2,'Cuadrado de una suma (a + b)²','Desarrolla: (x + 5)².','Aplicamos (a + b)² = a² + 2ab + b².
(x)² + 2(x)(5) + (5)² = x² + 10x + 25.
Resultado final: x² + 10x + 25.',2,1,'Nivel 1: Cuadrado de una suma (a + b)²','6. Productos Notables (Introducción)','U2-06-01',''),
('ed4f4b54-0343-4730-a5a0-7fd8f149e05a','matematicas',2,'Cuadrado de una diferencia (a - b)²','Desarrolla: (3y - 4)².','Aplicamos (a - b)² = a² - 2ab + b².
(3y)² - 2(3y)(4) + (4)² = 9y² - 24y + 16.
Resultado final: 9y² - 24y + 16.',2,1,'Nivel 1: Cuadrado de una diferencia (a - b)²','6. Productos Notables (Introducción)','U2-06-02',''),
('5b030efd-b3b0-4fa9-be31-b2fcc6884fa8','matematicas',2,'Producto de la suma por su diferencia','Calcula el producto: (2m + 7)(2m - 7).','Aplicamos (a + b)(a - b) = a² - b².
(2m)² - (7)² = 4m² - 49.
Resultado final: 4m² - 49.',2,2,'Nivel 2: Producto de la suma por su diferencia','6. Productos Notables (Introducción)','U2-06-03',''),
('a5483859-019e-4187-a380-7ca0d569d982','matematicas',2,'Interpretación geométrica de (x + 3)²','Un cuadrado de lado (x + 3) se divide en un cuadrado de lado x, dos rectángulos de 3 por x y un cuadrado de 3 por 3. Verifica su área total.','Suma de áreas parciales: x² + 3x + 3x + 9 = x² + 6x + 9.
Coincide con (x + 3)².
Resultado final: Área total = x² + 6x + 9.',2,4,'Nivel 4: Interpretación geométrica de (x + 3)²','6. Productos Notables (Introducción)','U2-06-08',''),
('6cd7484e-19d7-41e6-807f-5a382c4a3a3d','matematicas',2,'Cálculo mental con producto notable','Calcula 102 × 98 usando (100 + 2)(100 - 2).','100² - 2² = 10.000 - 4 = 9.996.
Resultado final: 9.996.',2,5,'Nivel 5: Cálculo mental con producto notable','6. Productos Notables (Introducción)','U2-06-09',''),
('9e92a60e-d40d-4868-8f8b-60df91b48d51','matematicas',2,'Simplificación combinando productos notables','Simplifica: (x + 2)² - (x - 2)².','(x² + 4x + 4) - (x² - 4x + 4) = x² + 4x + 4 - x² + 4x - 4.
Resultado final: 8x.',2,6,'Nivel 6: Simplificación combinando productos notables','6. Productos Notables (Introducción)','U2-06-10',''),
('46fe19fc-3aa8-42cb-ab4d-1edc69e03587','matematicas',2,'Componentes de un vector a partir de dos puntos','Halla las componentes del vector AB si A(1, 2) y B(5, 7) usando AB = (xB - xA, yB - yA).','Componente x: 5 - 1 = 4; componente y: 7 - 2 = 5.
Resultado final: AB = (4, 5).',3,1,'Nivel 1: Componentes de un vector a partir de dos puntos','7. Vectores en el Plano y Transformaciones','U2-07-01',''),
('1023e5ca-7715-402c-968e-46e21ed2d298','matematicas',2,'Módulo de un vector en el plano','Calcula el módulo de v = (3, 4) mediante |v| = √(x² + y²).','|v| = √(3² + 4²) = √(9 + 16) = √25 = 5.
Resultado final: |v| = 5.',3,1,'Nivel 1: Módulo de un vector en el plano','7. Vectores en el Plano y Transformaciones','U2-07-02',''),
('7acce0f1-a99a-4327-a4a3-de1d7ad75aff','matematicas',2,'Suma analítica de vectores','Dados u = (2, -3) y v = (5, 8), calcula u + v.','Sumamos componente a componente: (2 + 5, -3 + 8) = (7, 5).
Resultado final: u + v = (7, 5).',3,2,'Nivel 2: Suma analítica de vectores','7. Vectores en el Plano y Transformaciones','U2-07-03',''),
('a68cbc33-73bb-45c0-a2cf-a4932c02c488','matematicas',2,'Multiplicación por escalar y vector opuesto','Si u = (3, -1), halla 2u y -u.','2u = (2 × 3, 2 × (-1)) = (6, -2).
-u = (-3, 1) (mismo módulo y dirección, sentido opuesto).
Resultado final: 2u = (6, -2); -u = (-3, 1).',3,2,'Nivel 2: Multiplicación por escalar y vector opuesto','7. Vectores en el Plano y Transformaciones','U2-07-04',''),
('8ff876f1-8762-40f7-b58e-2f652a05d941','matematicas',2,'Vectores equipolentes','Verifica si el vector desde (0, 0) a (4, 3) es equipolente al vector desde (2, 1) a (6, 4).','Primer vector: (4 - 0, 3 - 0) = (4, 3).
Segundo vector: (6 - 2, 4 - 1) = (4, 3). Como tienen iguales componentes, son equipolentes.
Resultado final: Sí son equipolentes; ambos equivalen a (4, 3).',3,3,'Nivel 3: Vectores equipolentes','7. Vectores en el Plano y Transformaciones','U2-07-05',''),
('aecb43ef-a562-4c9f-acd1-b9f75e7ba070','matematicas',2,'Traslación de un punto en el plano','Traslada el punto P(2, -1) según el vector de traslación t = (4, 6).','P′ = (2 + 4, -1 + 6) = (6, 5).
Resultado final: P′(6, 5).',3,3,'Nivel 3: Traslación de un punto en el plano','7. Vectores en el Plano y Transformaciones','U2-07-06',''),
('bcf8ea7c-2d9c-45f0-9f63-d2dd8a07e681','matematicas',2,'Simetría central respecto al origen','Halla el simétrico central del punto M(-3, 5) respecto al origen O(0, 0).','La simetría central respecto al origen cambia el signo de ambas coordenadas: M′(3, -5).
Resultado final: M′(3, -5).',3,4,'Nivel 4: Simetría central respecto al origen','7. Vectores en el Plano y Transformaciones','U2-07-07',''),
('ef71b16b-3026-4a97-8748-a90dc72577f6','matematicas',2,'Simetría axial respecto a una recta','Halla la imagen de P(4, 2) por simetría axial respecto al eje y.','La distancia al eje y se conserva al otro lado: P′(-4, 2).
Resultado final: P′(-4, 2).',3,4,'Nivel 4: Simetría axial respecto a una recta','7. Vectores en el Plano y Transformaciones','U2-07-08',''),
('ba8a260a-907e-471a-a41f-f365bd1703b4','matematicas',2,'Rotación de 90° antihoraria alrededor del origen','Rota el punto A(3, 1) en 90° en sentido antihorario alrededor del origen ((x, y) -> (-y, x)).','Aplicamos (-y, x) con x = 3 e y = 1 -> A′(-1, 3).
Resultado final: A′(-1, 3).',3,5,'Nivel 5: Rotación de 90° antihoraria alrededor del origen','7. Vectores en el Plano y Transformaciones','U2-07-09',''),
('23327c27-8895-4bb0-9789-a37385b2f99e','matematicas',2,'Desplazamiento resultante en navegación','Un barco avanza 6 km al este (6, 0) y luego 8 km al norte (0, 8). Halla el desplazamiento total y su distancia en línea recta.','Vector resultante: (6 + 0, 0 + 8) = (6, 8).
Distancia: √(6² + 8²) = √(36 + 64) = √100 = 10 km.
Resultado final: Vector (6, 8); distancia en línea recta = 10 km.',3,6,'Nivel 6: Desplazamiento resultante en navegación','7. Vectores en el Plano y Transformaciones','U2-07-10',''),
('baff9bc0-042c-493e-b894-7c1211769fea','matematicas',2,'Criterio LLL de congruencia','Dos triángulos tienen lados de 5 cm, 7 cm y 9 cm. ¿Son congruentes y qué criterio lo justifica?','Sus tres lados correspondientes son iguales (5 = 5, 7 = 7, 9 = 9).
Resultado final: Sí son congruentes por el criterio LLL (Lado-Lado-Lado).',3,1,'Nivel 1: Criterio LLL de congruencia','8. Congruencia de Triángulos y Teorema de Pitágoras','U2-08-01',''),
('4dcc4dbd-5102-4259-bfd5-47cebe86ca2d','matematicas',2,'Criterio LAL de congruencia','En dos triángulos, dos lados miden 6 cm y 8 cm y el ángulo comprendido entre ambos mide 50°. Justifica su congruencia.','Tienen dos lados iguales y el ángulo formado entre ellos también igual (50°).
Resultado final: Son congruentes por el criterio LAL (Lado-Ángulo-Lado).',3,1,'Nivel 1: Criterio LAL de congruencia','8. Congruencia de Triángulos y Teorema de Pitágoras','U2-08-02',''),
('0e358a28-2fc2-48b7-884f-4dc8221a3ee0','matematicas',3,'Hallar hipotenusa con coseno','El cateto adyacente a 60° mide 7 cm. Halla la hipotenusa.','cos(60°) = 7 / h -> 1/2 = 7 / h -> h = 14 cm.
Resultado final: Hipotenusa = 14 cm.',3,3,'Nivel 3: Hallar hipotenusa con coseno','9. Introducción a la Trigonometría','U3-09-06',''),
('1eb1f2b1-b45c-418c-a669-0991da98102b','matematicas',2,'Criterio ALA de congruencia','Dos triángulos comparten un lado de 10 cm y los ángulos adyacentes a ese lado miden 40° y 75°. ¿Son congruentes?','Poseen un lado igual y los dos ángulos adyacentes iguales.
Resultado final: Sí son congruentes por el criterio ALA (Ángulo-Lado-Ángulo).',3,2,'Nivel 2: Criterio ALA de congruencia','8. Congruencia de Triángulos y Teorema de Pitágoras','U2-08-03',''),
('edbc1fe2-fab8-49c1-894c-6c7a74013b47','matematicas',2,'Líneas notables del triángulo','Distingue entre mediana y altura trazadas desde un vértice de un triángulo.','La mediana une un vértice con el punto medio del lado opuesto; las tres medianas se cortan en el baricentro.
La altura es el segmento perpendicular desde un vértice a la recta que contiene al lado opuesto; se cortan en el ortocentro.
Resultado final: Mediana va al punto medio; altura es perpendicular al lado opuesto.',3,2,'Nivel 2: Líneas notables del triángulo','8. Congruencia de Triángulos y Teorema de Pitágoras','U2-08-04',''),
('9d8dab8e-97ad-43c0-be1c-48984c062369','matematicas',2,'Puntos notables: incentro y circuncentro','Indica qué líneas notables se intersecan en el incentro y cuáles en el circuncentro.','Las tres bisectrices interiores se cortan en el incentro (centro de la circunferencia inscrita).
Las tres mediatrices de los lados se cortan en el circuncentro (centro de la circunferencia circunscrita).
Resultado final: Incentro = intersección de bisectrices; Circuncentro = intersección de mediatrices.',3,3,'Nivel 3: Puntos notables: incentro y circuncentro','8. Congruencia de Triángulos y Teorema de Pitágoras','U2-08-05',''),
('3777d5ba-6e79-4ec2-9a8d-2710cc256001','matematicas',2,'Teorema de Pitágoras - hallar hipotenusa','En un triángulo rectángulo, los catetos miden 6 cm y 8 cm. Calcula la hipotenusa (h² = a² + b²).','h² = 6² + 8² = 36 + 64 = 100.
Extraemos raíz cuadrada: h = √100 = 10 cm.
Resultado final: La hipotenusa mide 10 cm.',3,3,'Nivel 3: Teorema de Pitágoras - hallar hipotenusa','8. Congruencia de Triángulos y Teorema de Pitágoras','U2-08-06',''),
('c3c60617-aecc-4cb1-baf5-9cefedc05a20','matematicas',2,'Teorema de Pitágoras - hallar un cateto','La hipotenusa de un triángulo rectángulo mide 13 m y un cateto mide 5 m. Halla el otro cateto.','13² = 5² + b² -> 169 = 25 + b².
b² = 144 -> b = √144 = 12 m.
Resultado final: El otro cateto mide 12 m.',3,4,'Nivel 4: Teorema de Pitágoras - hallar un cateto','8. Congruencia de Triángulos y Teorema de Pitágoras','U2-08-07',''),
('fb7e5fc5-c661-4b1d-92a2-ce650ca2c946','matematicas',2,'Verificación de triángulo rectángulo','¿Forman un triángulo rectángulo los lados de longitudes 9 cm, 12 cm y 15 cm?','Comprobamos 9² + 12² vs 15²: 81 + 144 = 225, y 15² = 225.
Resultado final: Sí forman un triángulo rectángulo (225 = 225).',3,4,'Nivel 4: Verificación de triángulo rectángulo','8. Congruencia de Triángulos y Teorema de Pitágoras','U2-08-08',''),
('e39dccfc-ce6c-4a01-a785-16185b1f1578','matematicas',2,'Aplicación en escalera apoyada en muro','Una escalera de 5 m se apoya en un muro vertical; su base está a 3 m del muro. ¿A qué altura del suelo llega?','h² + 3² = 5² -> h² + 9 = 25 -> h² = 16 -> h = 4 m.
Resultado final: Llega a 4 m de altura.',3,5,'Nivel 5: Aplicación en escalera apoyada en muro','8. Congruencia de Triángulos y Teorema de Pitágoras','U2-08-09',''),
('08538829-6424-4b7b-bb0a-b830be54a6af','matematicas',2,'Diagonal de un rectángulo','Calcula la diagonal de un rectángulo de 8 cm de largo y 6 cm de ancho.','d² = 8² + 6² = 64 + 36 = 100 -> d = 10 cm.
Resultado final: La diagonal mide 10 cm.',3,6,'Nivel 6: Diagonal de un rectángulo','8. Congruencia de Triángulos y Teorema de Pitágoras','U2-08-10',''),
('244f785b-af38-415d-9b21-d8b32934de0e','matematicas',2,'Área lateral y volumen de un prisma recto','Un prisma recto de base cuadrada de lado 4 cm tiene altura 10 cm. Calcula área lateral y volumen.','Perímetro de base: 4 × 4 = 16 cm -> Área lateral: AL = 16 × 10 = 160 cm².
Área de base: Ab = 4² = 16 cm² -> Volumen: V = 16 × 10 = 160 cm³.
Resultado final: AL = 160 cm²; V = 160 cm³.',3,1,'Nivel 1: Área lateral y volumen de un prisma recto','9. Cuerpos Geométricos y Volumen','U2-09-01',''),
('8a30b961-9ef3-4548-9ae8-fe9e5864e698','matematicas',2,'Área total de un prisma rectangular','Calcula el área total de un prisma de dimensiones 5 cm, 3 cm y 2 cm (AT = 2(ab + ac + bc)).','ab = 15, ac = 10, bc = 6 -> suma = 31.
AT = 2 × 31 = 62 cm².
Resultado final: AT = 62 cm².',3,1,'Nivel 1: Área total de un prisma rectangular','9. Cuerpos Geométricos y Volumen','U2-09-02',''),
('3e54a3ca-5cde-4624-aa45-a1b7f039abd9','matematicas',2,'Volumen de una pirámide cuadrangular','Una pirámide de base cuadrada de lado 6 cm tiene altura 8 cm. Calcula su volumen (V = (Ab × h) / 3).','Ab = 6² = 36 cm².
V = (36 × 8) / 3 = 12 × 8 = 96 cm³.
Resultado final: V = 96 cm³.',3,2,'Nivel 2: Volumen de una pirámide cuadrangular','9. Cuerpos Geométricos y Volumen','U2-09-03',''),
('a0a4a588-2185-4cb5-b929-e80e82d70fb8','matematicas',2,'Área lateral de una pirámide regular','Una pirámide regular de base cuadrada de lado 6 cm tiene apotema lateral ap = 5 cm. Halla su área lateral (AL = (P × ap) / 2).','Perímetro de base P = 4 × 6 = 24 cm.
AL = (24 × 5) / 2 = 120 / 2 = 60 cm².
Resultado final: AL = 60 cm²',3,2,'Nivel 2: Área lateral de una pirámide regular','9. Cuerpos Geométricos y Volumen','U2-09-04',''),
('d4e057cb-b7a8-491c-ae5b-711a4c3535da','matematicas',2,'Área lateral y volumen de un cilindro','Un cilindro tiene radio r = 3 cm y altura h = 7 cm. Halla AL y V (usa π ≈ 3,14).','AL = 2πrh = 2 × 3,14 × 3 × 7 = 131,88 cm².
V = πr²h = 3,14 × 9 × 7 = 197,82 cm³.
Resultado final: AL = 131,88 cm²; V = 197,82 cm³.',3,3,'Nivel 3: Área lateral y volumen de un cilindro','9. Cuerpos Geométricos y Volumen','U2-09-05',''),
('e5c1f97a-77ea-492b-b044-b71e465e415c','matematicas',2,'Área total de un cilindro','Con r = 3 cm y h = 7 cm y π ≈ 3,14, calcula el área total del cilindro (AT = 2πr(r + h)).','AT = 2 × 3,14 × 3 × (3 + 7) = 18,84 × 10 = 188,4 cm².
Resultado final: AT = 188,4 cm².',3,3,'Nivel 3: Área total de un cilindro','9. Cuerpos Geométricos y Volumen','U2-09-06',''),
('f6640ef1-910b-4880-929b-a6f61c2be1f1','matematicas',2,'Área superficial y volumen de una esfera','Calcula el área superficial (A = 4πr²) y el volumen (V = (4/3)πr³) de una esfera de radio r = 3 cm (π ≈ 3,14).','A = 4 × 3,14 × 9 = 113,04 cm².
V = (4/3) × 3,14 × 27 = 4 × 3,14 × 9 = 113,04 cm³.
Resultado final: Área = 113,04 cm²; Volumen = 113,04 cm³.',3,4,'Nivel 4: Área superficial y volumen de una esfera','9. Cuerpos Geométricos y Volumen','U2-09-08',''),
('f55db89e-6fb0-4453-9626-64cc63bb473d','matematicas',2,'Capacidad en litros de un tanque prismático','Un tanque mide 2 m de largo, 1,5 m de ancho y 1 m de alto. Calcula su volumen en m³ y su capacidad en litros (1 m³ = 1.000 L).','V = 2 × 1,5 × 1 = 3 m³.
Capacidad: 3 × 1.000 = 3.000 L.
Resultado final: Volumen = 3 m³; Capacidad = 3.000 litros.',3,5,'Nivel 5: Capacidad en litros de un tanque prismático','9. Cuerpos Geométricos y Volumen','U2-09-09',''),
('be7fab29-e86c-4931-8539-6488ef1bcb57','matematicas',2,'Relación entre cilindro y cono de igual base y altura','Si un cilindro tiene volumen 180 cm³, ¿cuál es el volumen de un cono con la misma base y altura?','El volumen del cono es un tercio del volumen del cilindro de igual base y altura: 180 / 3 = 60 cm³.
Resultado final: 60 cm³.',3,6,'Nivel 6: Relación entre cilindro y cono de igual base y altura','9. Cuerpos Geométricos y Volumen','U2-09-10',''),
('29e342e1-25c6-42be-9a5e-54b0ee84025b','matematicas',2,'Marca de clase de un intervalo','Calcula la marca de clase (punto medio) del intervalo [20, 30).','xi = (20 + 30) / 2 = 50 / 2 = 25.
Resultado final: Marca de clase = 25.',3,1,'Nivel 1: Marca de clase de un intervalo','10. Estadística Descriptiva y Probabilidad','U2-10-01',''),
('d7b3a094-ef1c-4af0-87c4-efd006dace6a','matematicas',2,'Frecuencia acumulada','Las frecuencias absolutas de cuatro intervalos son 4, 9, 7 y 5. Halla las frecuencias acumuladas (F).','F1 = 4; F2 = 4 + 9 = 13.
F3 = 13 + 7 = 20; F4 = 20 + 5 = 25 (coincide con el total N = 25).
Resultado final: F = {4, 13, 20, 25}.',3,1,'Nivel 1: Frecuencia acumulada','10. Estadística Descriptiva y Probabilidad','U2-10-02',''),
('970518c2-ebd2-413a-9326-4cffeb2dff53','matematicas',2,'Media aritmética de datos agrupados','Tres intervalos tienen marcas de clase xi = 10, 20, 30 y frecuencias fi = 2, 5, 3 (N = 10). Calcula la media.','∑(xi · fi) = (10 × 2) + (20 × 5) + (30 × 3) = 20 + 100 + 90 = 210.
Media: 210 / 10 = 21.
Resultado final: Media aritmética = 21.',3,2,'Nivel 2: Media aritmética de datos agrupados','10. Estadística Descriptiva y Probabilidad','U2-10-03',''),
('2a68c5e0-fa15-432a-91aa-a4a76fcf3732','matematicas',2,'Intervalo modal','En una distribución con intervalos [0, 10) con f = 3, [10, 20) con f = 11 y [20, 30) con f = 6, identifica el intervalo modal.','El intervalo modal es el de mayor frecuencia absoluta (11).
Resultado final: Intervalo modal [10, 20).',3,2,'Nivel 2: Intervalo modal','10. Estadística Descriptiva y Probabilidad','U2-10-04',''),
('093aa496-e076-4fd7-ade1-dd1c06275715','matematicas',2,'Interpretación de histograma','En un histograma de tiempos de espera (en minutos), la barra de [5, 10) tiene altura 8 y la de [10, 15) tiene altura 12. ¿Cuántos usuarios esperaron entre 5 y menos de 15 minutos?','Sumamos las frecuencias de ambos intervalos consecutivos: 8 + 12 = 20 usuarios.
Resultado final: 20 usuarios.',3,3,'Nivel 3: Interpretación de histograma','10. Estadística Descriptiva y Probabilidad','U2-10-05',''),
('b1b5693d-e687-4a36-82d7-cd3f5c681516','matematicas',2,'Espacio muestral de un experimento','Describe el espacio muestral (Ω) al lanzar una moneda y un dado.','La moneda tiene 2 resultados (C, S) y el dado 6 (1, 2, 3, 4, 5, 6).
2 × 6 = 12 sucesos elementales.
Resultado final: 12 resultados posibles, de (C, 1) a (S, 6).',3,3,'Nivel 3: Espacio muestral de un experimento','10. Estadística Descriptiva y Probabilidad','U2-10-06',''),
('84a94f06-ed69-46a7-8696-b9dfc10f91a6','matematicas',2,'Regla de Laplace en lanzamiento de dado','Al lanzar un dado equilibrado, calcula la probabilidad de obtener un número par (P = favorables / posibles).','Casos favorables (2, 4, 6): 3; casos posibles: 6.
P(par) = 3/6 = 1/2 = 0,5 (50%).
Resultado final: 1/2 (0,5 o 50%).',3,4,'Nivel 4: Regla de Laplace en lanzamiento de dado','10. Estadística Descriptiva y Probabilidad','U2-10-07',''),
('6ec77dd0-aed1-4cf3-8a58-94a0795f39e8','matematicas',2,'Suceso seguro y suceso imposible','Al lanzar un dado numerado del 1 al 6, calcula P(menor que 7) y P(igual a 8).','Todos los resultados son menores que 7 -> P = 6/6 = 1 (suceso seguro).
Ningún resultado es 8 -> P = 0/6 = 0 (suceso imposible).
Resultado final: P(menor que 7) = 1; P(igual a 8) = 0.',3,4,'Nivel 4: Suceso seguro y suceso imposible','10. Estadística Descriptiva y Probabilidad','U2-10-08',''),
('be340365-f579-4f16-9cb2-65ff459e86ea','matematicas',2,'Probabilidad de suceso compuesto','En una bolsa hay 4 fichas azules, 3 rojas y 3 verdes. Al extraer una al azar, halla P(azul o verde).','Total de fichas: 4 + 3 + 3 = 10.
Favorables (azules o verdes): 4 + 3 = 7 -> P = 7/10 = 0,7 (70%).
Resultado final: 7/10 (0,7 o 70%).',3,5,'Nivel 5: Probabilidad de suceso compuesto','10. Estadística Descriptiva y Probabilidad','U2-10-09',''),
('3cf6ed8e-9b0b-4f87-84b5-96eeee5c93b1','matematicas',2,'Probabilidad complementaria','Si la probabilidad de que llueva hoy es 0,35, ¿cuál es la probabilidad de que no llueva?','La suma de la probabilidad de un suceso y su complemento es 1.
P(no llueva) = 1 - 0,35 = 0,65 (65%).
Resultado final: 0,65 (65%).',3,6,'Nivel 6: Probabilidad complementaria','10. Estadística Descriptiva y Probabilidad','U2-10-10',''),
('e19f6eb3-d440-4d24-ad7b-91bd64dc114a','matematicas',3,'Aproximación por defecto y por exceso','Aproxima π ≈ 3,14159 a las centésimas por defecto y por exceso.','Por defecto (menor o igual que π a dos decimales): 3,14.
Por exceso (mayor o igual que π a dos decimales): 3,15.
Resultado final: Por defecto: 3,14; por exceso: 3,15.',1,2,'Nivel 2: Aproximación por defecto y por exceso','1. Conjunto de los Números Reales (ℝ)','U3-01-04',''),
('99dad402-f862-4d01-8cba-35ebdde07cd8','matematicas',3,'Error absoluto y error relativo','Una longitud exacta es 20 m y se mide como 19,6 m. Calcula error absoluto (Ea = |Vexacto - Vaprox|) y error relativo (Er = Ea / Vexacto).','Error absoluto: Ea = |20 - 19,6| = 0,4 m.
Error relativo: Er = 0,4 / 20 = 0,02 (2%).
Resultado final: Error absoluto = 0,4 m; error relativo = 0,02 (2%).',1,3,'Nivel 3: Error absoluto y error relativo','1. Conjunto de los Números Reales (ℝ)','U3-01-05',''),
('3d4d51b9-9e51-4d46-a87e-a9e202c0e3ec','matematicas',3,'Intervalo abierto, cerrado y semiabierto','Escribe en notación de desigualdad y de intervalo: x mayores que -2 y menores o iguales que 5.','Desigualdad: -2 < x ≤ 5.
Semiabierto por la izquierda (abierto en -2, cerrado en 5): (-2, 5].
Resultado final: -2 < x ≤ 5; intervalo (-2, 5].',1,3,'Nivel 3: Intervalo abierto, cerrado y semiabierto','1. Conjunto de los Números Reales (ℝ)','U3-01-06',''),
('e6e3ab1e-9cc8-4096-aa62-ecdf8c423327','matematicas',3,'Intervalo infinito','Representa en notación de intervalo los números reales mayores o iguales que 3.','Desigualdad: x ≥ 3; el extremo 3 está incluido y crece sin límite superior.
Resultado final: [3, +∞).',1,4,'Nivel 4: Intervalo infinito','1. Conjunto de los Números Reales (ℝ)','U3-01-07','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('a2a76566-8a56-4177-b3f7-d46cc830a06c','matematicas',3,'Valor absoluto de números reales','Calcula |-9|, |4,2| y |3 - 8|.','|-9| = 9; |4,2| = 4,2.
|3 - 8| = |-5| = 5.
Resultado final: 9, 4,2 y 5.',1,4,'Nivel 4: Valor absoluto de números reales','1. Conjunto de los Números Reales (ℝ)','U3-01-08',''),
('eb7af744-4ec3-411e-b5a3-450393631d8e','matematicas',3,'Ecuación sencilla con valor absoluto','Resuelve |x - 4| = 6.','x - 4 = 6 -> x = 10.
x - 4 = -6 -> x = -2.
Resultado final: x = 10 o x = -2.',1,5,'Nivel 5: Ecuación sencilla con valor absoluto','1. Conjunto de los Números Reales (ℝ)','U3-01-09',''),
('005d482f-4a8f-419a-a041-1e180f2987e7','matematicas',3,'Tolerancia de ingeniería con valor absoluto','Una pieza de 50 mm tiene tolerancia de ±0,2 mm. Escribe la desigualdad de aceptación y el intervalo válido.','|L - 50| ≤ 0,2 -> -0,2 ≤ L - 50 ≤ 0,2.
Sumamos 50: 49,8 ≤ L ≤ 50,2.
Resultado final: 49,8 ≤ L ≤ 50,2 mm; intervalo [49,8; 50,2].',1,6,'Nivel 6: Tolerancia de ingeniería con valor absoluto','1. Conjunto de los Números Reales (ℝ)','U3-01-10',''),
('e2a9bfae-25cd-4708-a3eb-556416d95d8a','matematicas',3,'Raíz n-ésima y exponente fraccionario','Expresa ∛(x²) como potencia de exponente fraccionario y 8^(1/3) como radical.','ⁿ√(aᵐ) = a^(m/n) -> ∛(x²) = x^(2/3).
8^(1/3) = ∛8 = 2.
Resultado final: x^(2/3) y ∛8 = 2.',1,1,'Nivel 1: Raíz n-ésima y exponente fraccionario','2. Radicación en ℝ y Racionalización','U3-02-01',''),
('b1a0f28f-e618-4321-ab13-8efb5cf97325','matematicas',3,'Extracción de factores de un radical','Extrae todos los factores posibles de √(72x⁵).','Factorizamos 72 = 2³ × 3² = (2² × 3²) × 2 = 36 × 2; y x⁵ = x⁴ · x.
Extraemos raíces cuadradas exactas: √36 = 6 y √(x⁴) = x².
Resultado final: 6x²√(2x).',1,1,'Nivel 1: Extracción de factores de un radical','2. Radicación en ℝ y Racionalización','U3-02-02',''),
('ef93d39e-b727-48d9-b6e6-23ad6bed7152','matematicas',3,'Introducción de factores en un radical','Introduce el factor en 3 · ∛2.','Elevamos 3 al índice 3: 3³ = 27.
Multiplicamos dentro de la raíz: ∛(27 × 2) = ∛54.
Resultado final: ∛54.',1,2,'Nivel 2: Introducción de factores en un radical','2. Radicación en ℝ y Racionalización','U3-02-03',''),
('450b6dc4-c54c-4482-bb0c-6c488a660586','matematicas',3,'Adición y sustracción de radicales semejantes','Simplifica: 5√3 + √12 - 2√27.','√12 = √(4 × 3) = 2√3; √27 = √(9 × 3) = 3√3.
Operamos: 5√3 + 2√3 - 2(3√3) = 7√3 - 6√3 = √3.
Resultado final: √3.',1,2,'Nivel 2: Adición y sustracción de radicales semejantes','2. Radicación en ℝ y Racionalización','U3-02-04',''),
('e044d62e-2a27-4b64-bfa7-79e03cdae1b1','matematicas',3,'Multiplicación de radicales de igual índice','Calcula: (2√6) × (3√2).','Coeficientes: 2 × 3 = 6; radicandos: √(6 × 2) = √12 = 2√3.
Multiplicamos: 6 × 2√3 = 12√3.
Resultado final: 12√3.',1,3,'Nivel 3: Multiplicación de radicales de igual índice','2. Radicación en ℝ y Racionalización','U3-02-05',''),
('a801f3e7-98f2-49c7-b36d-55eadd1b64ce','matematicas',3,'División de radicales de igual índice','Resuelve: ∛40 ÷ ∛5.','Raíz de un cociente: ∛(40 ÷ 5) = ∛8 = 2.
Resultado final: 2.',1,3,'Nivel 3: División de radicales de igual índice','2. Radicación en ℝ y Racionalización','U3-02-06',''),
('ab410139-f7ca-441f-8804-4cacb35ecabb','matematicas',3,'Inecuación lineal con división por negativo','Resuelve: -3x + 4 ≤ 16.','Restamos 4: -3x ≤ 12.
Dividimos entre -3 e invertimos ≤ por ≥: x ≥ -4.
Resultado final: x ≥ -4; intervalo [-4, +∞).',1,2,'Nivel 2: Inecuación lineal con división por negativo','3. Ecuaciones e Inecuaciones Lineales en ℝ','U3-03-03',''),
('397146ae-2aef-4baf-afe2-3dac27d50e4d','matematicas',3,'Inecuación con paréntesis','Resuelve: 3(x - 2) < 2x + 1.','Desarrollamos: 3x - 6 < 2x + 1.
Restamos 2x y sumamos 6: x < 7.
Resultado final: x < 7; intervalo (-∞, 7).',1,2,'Nivel 2: Inecuación con paréntesis','3. Ecuaciones e Inecuaciones Lineales en ℝ','U3-03-04',''),
('89e07518-414e-499c-bdda-9f288ba1c720','matematicas',3,'Inecuación doble (compuesta)','Resuelve: -1 ≤ 2x + 3 ≤ 9.','Restamos 3 en los tres tramos: -4 ≤ 2x ≤ 6.
Dividimos entre 2: -2 ≤ x ≤ 3.
Resultado final: -2 ≤ x ≤ 3; intervalo [-2, 3].',1,3,'Nivel 3: Inecuación doble (compuesta)','3. Ecuaciones e Inecuaciones Lineales en ℝ','U3-03-05',''),
('167d748f-d9fd-47cd-bf89-ef6aab88c0d8','matematicas',3,'Inecuación con valor absoluto (menor que)','Resuelve |x| < 5.','Por definición, |x| < 5 equivale a -5 < x < 5.
Resultado final: -5 < x < 5; intervalo (-5, 5).',1,3,'Nivel 3: Inecuación con valor absoluto (menor que)','3. Ecuaciones e Inecuaciones Lineales en ℝ','U3-03-06',''),
('be2d6a49-f03a-46c2-86b9-fd07442d24f0','matematicas',3,'Inecuación con valor absoluto (mayor o igual que)','Resuelve |x| ≥ 3.','Equivale a x ≤ -3 o x ≥ 3.
Resultado final: (-∞, -3] ∪ [3, +∞).',1,4,'Nivel 4: Inecuación con valor absoluto (mayor o igual que)','3. Ecuaciones e Inecuaciones Lineales en ℝ','U3-03-07',''),
('a6fde81e-9721-4bb4-bcec-fce1b162810e','matematicas',3,'Restricción presupuestaria','Un estudiante dispone de $25; cada cuaderno cuesta $3 y tiene $4 de transporte. ¿Cuál es el máximo número entero de cuadernos que puede comprar?','Planteamos 3c + 4 ≤ 25 -> 3c ≤ 21 -> c ≤ 7.
Resultado final: Puede comprar como máximo 7 cuadernos.',1,4,'Nivel 4: Restricción presupuestaria','3. Ecuaciones e Inecuaciones Lineales en ℝ','U3-03-08',''),
('bf461693-ba9b-4808-acdc-fe62f75eefd2','matematicas',3,'Límite de velocidad','Un tramo vial exige velocidad v mayor que 40 km/h y no superior a 80 km/h. Expresa el rango válido.','40 < v ≤ 80: el límite inferior no se incluye y el superior sí.
Resultado final: (40, 80] km/h.',1,5,'Nivel 5: Límite de velocidad','3. Ecuaciones e Inecuaciones Lineales en ℝ','U3-03-09',''),
('b34c5c3d-c8f4-441f-a51c-d1e883417c0f','matematicas',3,'Ecuación lineal con fracciones y paréntesis','Resuelve: (x + 1) / 2 = 4.','Multiplicamos por 2: x + 1 = 8.
Restamos 1: x = 7.
Resultado final: x = 7.',1,6,'Nivel 6: Ecuación lineal con fracciones y paréntesis','3. Ecuaciones e Inecuaciones Lineales en ℝ','U3-03-10',''),
('584a7813-b054-41af-9c5e-f770a7dd9d5a','matematicas',3,'Cubo de un binomio','Desarrolla (x + 2)³ usando (a + b)³ = a³ + 3a²b + 3ab² + b³.','x³ + 3(x²)(2) + 3(x)(2²) + 2³ = x³ + 6x² + 12x + 8.
Resultado final: x³ + 6x² + 12x + 8.',2,1,'Nivel 1: Cubo de un binomio','4. Productos Notables y Factorización','U3-04-01',''),
('a5ebe8db-6d44-4c01-82b4-f87b36021b41','matematicas',3,'Factor común monomio','Factoriza: 12x³y² - 18x²y³.','Factor común numérico: M.C.D.(12, 18) = 6; literales: x²y².
Extraemos 6x²y²: 6x²y²(2x - 3y).
Resultado final: 6x²y²(2x - 3y).',2,1,'Nivel 1: Factor común monomio','4. Productos Notables y Factorización','U3-04-02',''),
('d0c95f9c-302f-44d3-990c-362198628e38','matematicas',3,'Agrupación de términos','Factoriza por agrupación: ax + ay + bx + by.','Agrupamos: a(x + y) + b(x + y).
Extraemos el factor común polinomio (x + y): (x + y)(a + b).
Resultado final: (x + y)(a + b).',2,2,'Nivel 2: Agrupación de términos','4. Productos Notables y Factorización','U3-04-03',''),
('9cffa93b-1c5d-4cd3-a373-0fa2053dd82b','matematicas',3,'Diferencia de cuadrados','Factoriza: 25x² - 49.','25x² = (5x)² y 49 = 7²; aplicamos a² - b² = (a + b)(a - b).
Resultado final: (5x + 7)(5x - 7).',2,2,'Nivel 2: Diferencia de cuadrados','4. Productos Notables y Factorización','U3-04-04',''),
('72d348c1-c3c9-47f0-a5fb-e018ae9d2bd0','matematicas',3,'Suma y diferencia de cubos perfectos','Factoriza: x³ - 8 e y³ + 27.','x³ - 2³ = (x - 2)(x² + 2x + 4).
y³ + 3³ = (y + 3)(y² - 3y + 9).
Resultado final: (x - 2)(x² + 2x + 4) y (y + 3)(y² - 3y + 9).',2,3,'Nivel 3: Suma y diferencia de cubos perfectos','4. Productos Notables y Factorización','U3-04-05',''),
('d56117f6-1f40-4dcd-998b-55fa4666ab72','matematicas',3,'Trinomio cuadrado perfecto (TCP)','Factoriza: x² + 10x + 25.','Raíces extremas: √(x²) = x y √25 = 5; doble producto: 2(x)(5) = 10x.
Resultado final: (x + 5)².',2,3,'Nivel 3: Trinomio cuadrado perfecto (TCP)','4. Productos Notables y Factorización','U3-04-06',''),
('b2515b80-e94b-4272-a40f-2aa3722d0320','matematicas',3,'Trinomio de la forma x² + bx + c','Factoriza: x² + 7x + 12.','Buscamos dos números que sumen 7 y multipliquen 12: 3 y 4.
Resultado final: (x + 3)(x + 4).',2,4,'Nivel 4: Trinomio de la forma x² + bx + c','4. Productos Notables y Factorización','U3-04-07',''),
('e9ab2c07-5a66-4761-8a2f-464d35ea51b5','matematicas',3,'Trinomio de la forma ax² + bx + c','Factoriza: 2x² + 7x + 3.','Descomponemos 7x = 6x + x (pues 6 × 1 = 2 × 3 = 6): 2x² + 6x + x + 3.
Agrupamos: 2x(x + 3) + 1(x + 3) = (x + 3)(2x + 1).
Resultado final: (x + 3)(2x + 1).',2,4,'Nivel 4: Trinomio de la forma ax² + bx + c','4. Productos Notables y Factorización','U3-04-08',''),
('ab320d7e-f2aa-4379-bd71-db8384d3609e','matematicas',4,'Función exponencial natural (base e)','Simplifica: e⁴ · e⁻² / e¹.','Sumamos y restamos exponentes de base e: 4 + (-2) - 1 = 1.
Resultado final: e¹ = e.',1,4,'Nivel 4: Función exponencial natural (base e)','2. Función Exponencial','U4-02-07',''),
('0274fc4d-2753-43e1-bbee-db6ccc19c01e','matematicas',3,'Regla de Ruffini para raíz entera','Divide P(x) = x³ - 2x² - 5x + 6 entre (x - 3) aplicando Ruffini.','Usamos raíz r = 3 con coeficientes [1, -2, -5, 6]: bajamos 1; 1 × 3 = 3 -> -2 + 3 = 1; 1 × 3 = 3 -> -5 + 3 = -2; -2 × 3 = -6 -> 6 - 6 = 0.
Cociente: x² + x - 2; residuo: 0.
Resultado final: Cociente = x² + x - 2; residuo = 0.',2,6,'Nivel 6: Regla de Ruffini para raíz entera','4. Productos Notables y Factorización','U3-04-10',''),
('a907147f-e6fa-48fa-8c38-47b817a37c48','matematicas',3,'Simplificación de fracción algebraica','Simplifica: (x² - 9) / (x² + 6x + 9).','Numerador: x² - 9 = (x + 3)(x - 3); denominador: (x + 3)².
Cancelamos un factor (x + 3).
Resultado final: (x - 3) / (x + 3) (para x ≠ -3).',2,1,'Nivel 1: Simplificación de fracción algebraica','5. Fracciones Algebraicas','U3-05-01',''),
('89bab83f-9c37-4b6e-91d4-11bbbc775eef','matematicas',3,'Mínimo común múltiplo de polinomios','Halla el m.c.m. de (x² - 1) y (x + 1)².','x² - 1 = (x - 1)(x + 1); el segundo es (x + 1)².
Tomamos factores comunes y no comunes con mayor exponente: (x - 1)(x + 1)².
Resultado final: (x - 1)(x + 1)².',2,1,'Nivel 1: Mínimo común múltiplo de polinomios','5. Fracciones Algebraicas','U3-05-02',''),
('bcf7105a-ca64-4f07-a88f-66315f719d96','matematicas',3,'Adición con igual denominador','Suma: (2x + 1) / (x + 4) + (3x - 5) / (x + 4).','Sumamos numeradores manteniendo (x + 4): (5x - 4) / (x + 4).
Resultado final: (5x - 4) / (x + 4).',2,2,'Nivel 2: Adición con igual denominador','5. Fracciones Algebraicas','U3-05-03',''),
('34ce9f79-8cf0-4c78-b8bc-13473a8fa834','matematicas',3,'Sustracción con distinto denominador','Calcula: 3 / (x - 2) - 1 / (x + 2).','Denominador común: (x - 2)(x + 2).
Numerador: 3(x + 2) - 1(x - 2) = 3x + 6 - x + 2 = 2x + 8.
Resultado final: (2x + 8) / ((x - 2)(x + 2)).',2,2,'Nivel 2: Sustracción con distinto denominador','5. Fracciones Algebraicas','U3-05-04',''),
('612d9c9e-8f75-4f30-b223-bcf7bad7048c','matematicas',3,'Multiplicación de fracciones algebraicas','Multiplica: ((x² - 4) / (x + 1)) × ((x + 1) / (x - 2)).','Factorizamos x² - 4 = (x + 2)(x - 2) y cancelamos (x + 1) y (x - 2).
Resultado final: x + 2.',2,3,'Nivel 3: Multiplicación de fracciones algebraicas','5. Fracciones Algebraicas','U3-05-05',''),
('d24f2f32-bbf8-492d-88fb-9ca39f9940b4','matematicas',3,'División de fracciones algebraicas','Divide: (3x / (x + 1)) ÷ (6x² / (x² - 1)).','Multiplicamos por la inversa: (3x / (x + 1)) × ((x - 1)(x + 1) / (6x²)).
Cancelamos (x + 1) y simplificamos 3x / 6x² = 1 / (2x).
Resultado final: (x - 1) / (2x).',2,3,'Nivel 3: División de fracciones algebraicas','5. Fracciones Algebraicas','U3-05-06',''),
('520db342-a683-445c-a0ad-b0371db3d6ac','matematicas',3,'Operación combinada de suma y resta','Simplifica: 1/x + 2/(x²).','Denominador común: x² -> (x + 2) / x².
Resultado final: (x + 2) / x²',2,4,'Nivel 4: Operación combinada de suma y resta','5. Fracciones Algebraicas','U3-05-07',''),
('23ac959b-0b23-4455-afa3-7830e8fdf151','matematicas',3,'Simplificación con factor común','Simplifica: (4x² - 4x) / (2x - 2).','Numerador: 4x(x - 1); denominador: 2(x - 1).
Cancelamos (x - 1) y dividimos 4x / 2 = 2x.
Resultado final: 2x (para x ≠ 1).',2,4,'Nivel 4: Simplificación con factor común','5. Fracciones Algebraicas','U3-05-08',''),
('2f68c4f7-f353-4672-ae15-356b0bbbe46d','matematicas',3,'Trabajo conjunto (referente práctico)','Una tubería llena un tanque en x horas y otra en 2x horas. ¿Qué fracción del tanque llenan juntas en 1 hora?','Aportes por hora: 1/x + 1/(2x) = 2/(2x) + 1/(2x) = 3/(2x).
Resultado final: 3/(2x) del tanque por hora.',2,5,'Nivel 5: Trabajo conjunto (referente práctico)','5. Fracciones Algebraicas','U3-05-09',''),
('1967f1f0-3233-4a80-8c14-0b7d87a26e68','matematicas',3,'Proporcionalidad inversa con fracción algebraica','Si el tiempo de viaje es t = 120 / v (en horas, con v en km/h), calcula t para v = 60 km/h.','Sustituimos v = 60: t = 120 / 60 = 2 horas.
Resultado final: t = 2 horas.',2,6,'Nivel 6: Proporcionalidad inversa con fracción algebraica','5. Fracciones Algebraicas','U3-05-10',''),
('d27d52e6-f4ce-4606-b1a2-0a386df5e019','matematicas',3,'Método de sustitución','Resuelve: x + y = 10 e y = x + 2.','Sustituimos y en la primera: x + (x + 2) = 10 -> 2x = 8 -> x = 4.
Hallamos y: y = 4 + 2 = 6.
Resultado final: x = 4, y = 6.',2,1,'Nivel 1: Método de sustitución','6. Sistemas de Ecuaciones Lineales (2×2)','U3-06-01',''),
('a1c1c0cb-7d9c-4a43-aa66-5a81b58ed021','matematicas',3,'Método de igualación','Resuelve: y = 2x + 1 e y = 5x - 5.','Igualamos expresiones de y: 2x + 1 = 5x - 5 -> 6 = 3x -> x = 2.
Sustituimos x = 2: y = 2(2) + 1 = 5.
Resultado final: x = 2, y = 5.',2,1,'Nivel 1: Método de igualación','6. Sistemas de Ecuaciones Lineales (2×2)','U3-06-02',''),
('906488eb-9213-4f9b-9517-ce1376f72aa5','matematicas',3,'Método de reducción (eliminación)','Resuelve: 2x + 3y = 12 y 2x - y = 4.','Restamos la segunda ecuación a la primera: (2x + 3y) - (2x - y) = 12 - 4 -> 4y = 8 -> y = 2.
Sustituimos y = 2 en 2x - 2 = 4 -> 2x = 6 -> x = 3.
Resultado final: x = 3, y = 2.',2,2,'Nivel 2: Método de reducción (eliminación)','6. Sistemas de Ecuaciones Lineales (2×2)','U3-06-03',''),
('313f2f95-11bb-458c-aafc-ffefb6079961','matematicas',3,'Reducción ajustando coeficientes','Resuelve: x + 2y = 8 y 3x + y = 9.','Multiplicamos la segunda por 2: 6x + 2y = 18; restamos x + 2y = 8 -> 5x = 10 -> x = 2.
Hallamos y: 2 + 2y = 8 -> 2y = 6 -> y = 3.
Resultado final: x = 2, y = 3.',2,2,'Nivel 2: Reducción ajustando coeficientes','6. Sistemas de Ecuaciones Lineales (2×2)','U3-06-04',''),
('aef14e2c-c8f0-46ae-9ae6-6fea279a221e','matematicas',3,'Clasificación: sistema compatible determinado','Analiza el sistema x + y = 5 y x - y = 1.','Las pendientes son -1 y 1 (distintas), por lo que las rectas se cortan en un único punto: (3, 2).
Resultado final: Compatible determinado; solución única (3, 2).',2,3,'Nivel 3: Clasificación: sistema compatible determinado','6. Sistemas de Ecuaciones Lineales (2×2)','U3-06-05',''),
('a9271e7c-70ef-4382-b83b-c5f09b9a4447','matematicas',3,'Clasificación: sistema incompatible','Analiza el sistema x + y = 3 y x + y = 7.','Ambas tienen pendiente -1 pero distinta ordenada al origen (3 ≠ 7): rectas paralelas sin puntos en común.
Resultado final: Incompatible (sin solución).',2,3,'Nivel 3: Clasificación: sistema incompatible','6. Sistemas de Ecuaciones Lineales (2×2)','U3-06-06',''),
('8a19ded8-2ad0-4a46-9a6f-b3c34cd03152','matematicas',3,'Clasificación: sistema compatible indeterminado','Analiza 2x + 4y = 10 y x + 2y = 5.','La primera ecuación es el doble de la segunda; representan la misma recta.
Resultado final: Compatible indeterminado (infinitas soluciones).',2,4,'Nivel 4: Clasificación: sistema compatible indeterminado','6. Sistemas de Ecuaciones Lineales (2×2)','U3-06-07',''),
('f88994f2-98aa-4ff6-a95e-05a3cc49e4ca','matematicas',3,'Problema de costos','Dos lápices y tres cuadernos cuestan $11; dos lápices y un cuaderno cuestan $5. Halla el precio de cada artículo.','2L + 3C = 11 y 2L + C = 5; restamos: 2C = 6 -> C = $3.
Sustituimos C = 3: 2L + 3 = 5 -> 2L = 2 -> L = $1.
Resultado final: Lápiz = $1; cuaderno = $3.',2,4,'Nivel 4: Problema de costos','6. Sistemas de Ecuaciones Lineales (2×2)','U3-06-08',''),
('6564e6d1-efce-4329-84ed-96c5f2e4837b','matematicas',3,'Problema de edades','La suma de dos edades es 36 y su diferencia es 8. Calcula ambas edades.','x + y = 36 y x - y = 8; sumamos: 2x = 44 -> x = 22.
Restamos: 2y = 28 -> y = 14.
Resultado final: 22 años y 14 años.',2,5,'Nivel 5: Problema de edades','6. Sistemas de Ecuaciones Lineales (2×2)','U3-06-09',''),
('501f352e-675c-41ad-ab7b-5a219f40efe2','matematicas',3,'Punto de equilibrio económico','Costo total C = 2x + 20 e ingreso I = 6x. Halla x en el punto de equilibrio (C = I).','2x + 20 = 6x -> 20 = 4x -> x = 5 unidades.
Resultado final: Punto de equilibrio en x = 5 unidades (ingreso/costo = $30).',2,6,'Nivel 6: Punto de equilibrio económico','6. Sistemas de Ecuaciones Lineales (2×2)','U3-06-10',''),
('a930e390-87d9-4f05-8977-a456a23aa06c','matematicas',3,'Ecuación cuadrática incompleta pura','Resuelve: x² - 25 = 0.','x² = 25 -> extraemos raíz cuadrada: x = ±5.
Resultado final: x₁ = 5 y x₂ = -5.',3,1,'Nivel 1: Ecuación cuadrática incompleta pura','7. Ecuación y Función de Segundo Grado','U3-07-01',''),
('2dbf6bed-da82-41be-a7de-071692a52dab','matematicas',3,'Ecuación cuadrática incompleta mixta','Resuelve: x² - 6x = 0.','Factor común x: x(x - 6) = 0.
Igualamos cada factor a 0: x = 0 o x - 6 = 0 -> x = 6.
Resultado final: x₁ = 0 y x₂ = 6.',3,1,'Nivel 1: Ecuación cuadrática incompleta mixta','7. Ecuación y Función de Segundo Grado','U3-07-02',''),
('7ae74d22-f38e-405c-95f0-92e03a741f36','matematicas',3,'Resolución por factorización','Resuelve: x² + 5x + 6 = 0.','Factorizamos: (x + 2)(x + 3) = 0.
Raíces: x + 2 = 0 -> x = -2; x + 3 = 0 -> x = -3.
Resultado final: x₁ = -2 y x₂ = -3.',3,2,'Nivel 2: Resolución por factorización','7. Ecuación y Función de Segundo Grado','U3-07-03','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('1f802159-1ac7-4c24-9b94-1ece0d6914b1','matematicas',3,'Fórmula general (resolvente cuadrática)','Resuelve 2x² + 5x - 3 = 0 con x = (-b ± √(b² - 4ac)) / (2a).','a = 2, b = 5, c = -3 -> Δ = 25 - 4(2)(-3) = 25 + 24 = 49.
x = (-5 ± 7) / 4 -> x₁ = 2/4 = 1/2; x₂ = -12/4 = -3.
Resultado final: x₁ = 1/2 y x₂ = -3.',3,2,'Nivel 2: Fórmula general (resolvente cuadrática)','7. Ecuación y Función de Segundo Grado','U3-07-04',''),
('a410c001-a1c3-41c6-aef7-3ad24fa37765','matematicas',3,'Análisis del discriminante','Determina la naturaleza de las raíces de x² - 4x + 4 = 0 y de x² + 2x + 5 = 0.','En x² - 4x + 4 = 0: Δ = 16 - 16 = 0 -> una raíz real doble (x = 2).
En x² + 2x + 5 = 0: Δ = 4 - 20 = -16 < 0 -> sin raíces reales.
Resultado final: Primera: raíz doble real (2); Segunda: sin raíces reales.',3,3,'Nivel 3: Análisis del discriminante','7. Ecuación y Función de Segundo Grado','U3-07-05',''),
('6da2a6c9-1976-40da-9be6-bac124c9364d','matematicas',3,'Concavidad y corte con el eje y de una parábola','En f(x) = -x² + 4x - 3 indica concavidad y corte con el eje y.','Como a = -1 < 0, la parábola abre hacia abajo (cóncava hacia abajo).
Para x = 0: f(0) = -3 -> corte en (0, -3).
Resultado final: Abre hacia abajo; corte en y en (0, -3).',3,3,'Nivel 3: Concavidad y corte con el eje y de una parábola','7. Ecuación y Función de Segundo Grado','U3-07-06',''),
('75048278-042f-49e0-b06a-6147526836ee','matematicas',3,'Vértice y eje de simetría','Halla el vértice y el eje de simetría de f(x) = x² - 6x + 5 (xv = -b / (2a)).','xv = -(-6) / (2 × 1) = 6 / 2 = 3 -> eje de simetría: x = 3.
yv = f(3) = 3² - 6(3) + 5 = 9 - 18 + 5 = -4.
Resultado final: Vértice V(3, -4); eje de simetría x = 3.',3,4,'Nivel 4: Vértice y eje de simetría','7. Ecuación y Función de Segundo Grado','U3-07-07',''),
('bdfa12d2-c52f-4e77-a31d-ea7616aedfbd','matematicas',3,'Cortes con el eje x de una parábola','Halla los cortes con el eje x de f(x) = x² - 5x + 4.','Igualamos a 0: (x - 1)(x - 4) = 0 -> x = 1 y x = 4.
Resultado final: Cortes en (1, 0) y (4, 0).',3,4,'Nivel 4: Cortes con el eje x de una parábola','7. Ecuación y Función de Segundo Grado','U3-07-08',''),
('1dfc5e76-74b0-4967-943e-1554be6feb92','matematicas',3,'Trayectoria parabólica','La altura de un objeto es h(t) = -5t² + 20t. ¿En qué instante t > 0 vuelve a altura 0?','-5t² + 20t = 0 -> 5t(-t + 4) = 0.
Soluciones: t = 0 (lanzamiento) y t = 4 s (regreso al suelo).
Resultado final: Vuelve a altura 0 a los 4 segundos.',3,5,'Nivel 5: Trayectoria parabólica','7. Ecuación y Función de Segundo Grado','U3-07-09',''),
('713da484-ad30-42b2-90c0-99b669164bed','matematicas',3,'Optimización de área','Un rectángulo de perímetro 20 m tiene ancho x y largo (10 - x). Expresa su área A(x) y halla x de área máxima.','A(x) = x(10 - x) = -x² + 10x.
Vértice en x = -10 / (2 × (-1)) = 5 m (área máxima 25 m²).
Resultado final: A(x) = -x² + 10x; máximo en x = 5 m.',3,6,'Nivel 6: Optimización de área','7. Ecuación y Función de Segundo Grado','U3-07-10',''),
('2847d8dd-062a-4530-aaa6-c5cb59a508ef','matematicas',3,'Teorema de Tales','Dos rectas secantes son cortadas por paralelas: en una recta los segmentos miden 4 cm y 6 cm; en la otra, el primero mide 6 cm. Halla x.','Por Tales: 4/6 = 6/x -> 4x = 36 -> x = 9 cm.
Resultado final: x = 9 cm.',3,1,'Nivel 1: Teorema de Tales','8. Proporcionalidad Geométrica y Semejanza','U3-08-01',''),
('74644637-f1bd-4f14-b4c8-b7314c57d46b','matematicas',3,'Criterio AA de semejanza','Dos triángulos tienen respectivamente dos ángulos de 45° y 70°. ¿Son semejantes?','Tienen dos pares de ángulos iguales (y el tercero también mide 65°).
Resultado final: Sí son semejantes por el criterio AA.',3,1,'Nivel 1: Criterio AA de semejanza','8. Proporcionalidad Geométrica y Semejanza','U3-08-02',''),
('96dcae37-6098-45dd-a9bd-df24c1c4910b','matematicas',3,'Razón de semejanza y perímetros','Dos triángulos semejantes tienen razón de semejanza k = 3. Si el perímetro del menor es 14 cm, halla el del mayor.','La razón entre perímetros es igual a k: Pmayor = 3 × 14 = 42 cm.
Resultado final: Perímetro del mayor = 42 cm.',3,2,'Nivel 2: Razón de semejanza y perímetros','8. Proporcionalidad Geométrica y Semejanza','U3-08-03',''),
('38dd95d2-2901-4f56-8d90-b605bb088e3e','matematicas',3,'Razón entre áreas de figuras semejantes','Si dos figuras semejantes tienen razón de semejanza k = 2 y el área de la menor es 15 cm², halla el área de la mayor.','La razón entre áreas es k² = 2² = 4.
Amayor = 4 × 15 = 60 cm².
Resultado final: Área de la mayor = 60 cm²',3,2,'Nivel 2: Razón entre áreas de figuras semejantes','8. Proporcionalidad Geométrica y Semejanza','U3-08-04',''),
('07ee2b54-6733-4865-b0af-c7aad32a95d8','matematicas',3,'Criterio LLL de semejanza','Un triángulo tiene lados 3, 4, 5 y otro tiene lados 6, 8, 10. Verifica si son semejantes.','Razones: 6/3 = 2, 8/4 = 2, 10/5 = 2 (constante k = 2).
Resultado final: Sí son semejantes por LLL (k = 2).',3,3,'Nivel 3: Criterio LLL de semejanza','8. Proporcionalidad Geométrica y Semejanza','U3-08-05',''),
('310bfd44-0cec-451c-8d21-28c55cbadbc6','matematicas',3,'Criterio LAL de semejanza','Dos triángulos tienen lados de 4 y 6 en el primero, y de 8 y 12 en el segundo, con ángulo comprendido de 55° en ambos.','Lados proporcionales (8/4 = 12/6 = 2) y ángulo incluido igual (55°).
Resultado final: Semejantes por LAL.',3,3,'Nivel 3: Criterio LAL de semejanza','8. Proporcionalidad Geométrica y Semejanza','U3-08-06',''),
('a29c7983-49f2-4330-a3e2-4d1cd138424d','matematicas',3,'Teorema de Euclides de la altura','En un triángulo rectángulo, la altura sobre la hipotenusa divide a esta en segmentos de 4 cm y 9 cm. Halla la altura h (h² = m · n).','h² = 4 × 9 = 36 -> h = √36 = 6 cm.
Resultado final: h = 6 cm.',3,4,'Nivel 4: Teorema de Euclides de la altura','8. Proporcionalidad Geométrica y Semejanza','U3-08-07',''),
('e7540842-2c51-4877-b5e5-9d6f6248dd43','matematicas',3,'Teorema de Euclides del cateto','La hipotenusa mide 10 cm y la proyección de un cateto sobre ella mide 4 cm. Halla ese cateto (c² = m · a).','c² = 4 × 10 = 40 -> c = √40 = 2√10 cm.
Resultado final: c = 2√10 cm.',3,4,'Nivel 4: Teorema de Euclides del cateto','8. Proporcionalidad Geométrica y Semejanza','U3-08-08',''),
('f9d40dbb-03de-4723-a0c1-3449605c3cfd','matematicas',3,'Altura por sombras','Un poste proyecta sombra de 6 m mientras una vara de 1,5 m proyecta sombra de 2 m. Halla la altura del poste.','Por semejanza: H / 6 = 1,5 / 2 -> H = 6 × 0,75 = 4,5 m.
Resultado final: Altura del poste = 4,5 m.',3,5,'Nivel 5: Altura por sombras','8. Proporcionalidad Geométrica y Semejanza','U3-08-09',''),
('da5f5151-ce78-4bc9-ac72-ab67034d416c','matematicas',3,'Plano arquitectónico a escala','En un plano a escala 1 : 100 un muro mide 7,5 cm. ¿Cuánto mide en la realidad?','7,5 cm × 100 = 750 cm = 7,5 m.
Resultado final: 7,5 m.',3,6,'Nivel 6: Plano arquitectónico a escala','8. Proporcionalidad Geométrica y Semejanza','U3-08-10',''),
('2de6e4bc-0c79-42c4-926e-6d1b05336b54','matematicas',3,'Seno, coseno y tangente en un triángulo rectángulo','En un triángulo rectángulo, el cateto opuesto a α mide 3, el cateto adyacente 4 y la hipotenusa 5. Halla sen(α), cos(α) y tan(α).','sen(α) = opuesto / hipotenusa = 3/5 = 0,6.
cos(α) = adyacente / hipotenusa = 4/5 = 0,8.
tan(α) = opuesto / adyacente = 3/4 = 0,75.
Resultado final: sen(α) = 3/5, cos(α) = 4/5, tan(α) = 3/4.',3,1,'Nivel 1: Seno, coseno y tangente en un triángulo rectángulo','9. Introducción a la Trigonometría','U3-09-01',''),
('160d5249-50f3-46f9-a853-bb4316e99841','matematicas',3,'Valores notables para 30°','Calcula el valor exacto de sen(30°) + cos(30°) y tan(30°).','sen(30°) = 1/2, cos(30°) = √3/2 -> suma: (1 + √3) / 2.
tan(30°) = 1/√3 = √3/3.
Resultado final: (1 + √3)/2 y tan(30°) = √3/3.',3,1,'Nivel 1: Valores notables para 30°','9. Introducción a la Trigonometría','U3-09-02',''),
('7b29a549-3043-4a98-a6f5-b00da1dd0533','matematicas',3,'Valores notables para 45°','Evalúa 2 · sen(45°) · cos(45°) + tan(45°).','sen(45°) = √2/2, cos(45°) = √2/2, tan(45°) = 1.
2(√2/2)(√2/2) + 1 = 2(2/4) + 1 = 1 + 1 = 2.
Resultado final: 2.',3,2,'Nivel 2: Valores notables para 45°','9. Introducción a la Trigonometría','U3-09-03',''),
('2cd1962d-90d1-4a02-942b-36f32f20c6b7','matematicas',3,'Valores notables para 60°','Calcula sen(60°), cos(60°) y tan(60°).','sen(60°) = √3/2, cos(60°) = 1/2, tan(60°) = √3.
Resultado final: √3/2, 1/2 y √3.',3,2,'Nivel 2: Valores notables para 60°','9. Introducción a la Trigonometría','U3-09-04',''),
('43f44739-4f4f-4253-af64-a85d5f4b561f','matematicas',3,'Hallar un cateto con seno','En un triángulo rectángulo con hipotenusa 10 y ángulo agudo de 30°, halla el cateto opuesto.','sen(30°) = opuesto / 10 -> 1/2 = opuesto / 10 -> opuesto = 5.
Resultado final: Cateto opuesto = 5.',3,3,'Nivel 3: Hallar un cateto con seno','9. Introducción a la Trigonometría','U3-09-05',''),
('13e45412-a2fb-4a03-a4b3-d108f52081f1','matematicas',3,'Rampa y tangente','Una rampa tiene inclinación de 30° y base horizontal de 12 m. Calcula su altura vertical (tan(30°) = √3/3 ≈ 0,577).','tan(30°) = h / 12 -> h = 12 × (√3/3) = 4√3 m ≈ 6,93 m.
Resultado final: h = 4√3 m (≈ 6,93 m).',3,4,'Nivel 4: Rampa y tangente','9. Introducción a la Trigonometría','U3-09-07',''),
('2592a5f3-a729-455a-b608-4631028d0516','matematicas',3,'Ángulo de elevación','Desde un punto a 20 m de la base de una torre de 20 m de altura, se observa su cima. Halla el ángulo de elevación.','tan(θ) = 20 / 20 = 1 -> θ = 45°.
Resultado final: Ángulo de elevación = 45°',3,4,'Nivel 4: Ángulo de elevación','9. Introducción a la Trigonometría','U3-09-08',''),
('1f7f4af6-1654-4a8d-b2c4-794ff86be774','matematicas',3,'Ángulo de depresión','Desde un mirador a 30 m de altura se observa un bote con ángulo de depresión de 30°. Halla la distancia horizontal (tan(30°) = √3/3).','tan(30°) = 30 / d -> d = 30 / (√3/3) = 30√3 m ≈ 51,96 m.
Resultado final: d = 30√3 m (≈ 51,96 m).',3,5,'Nivel 5: Ángulo de depresión','9. Introducción a la Trigonometría','U3-09-09',''),
('8792a61c-b03d-496e-b7b2-70e4dbe12d73','matematicas',3,'Longitud de escalera','Una escalera forma un ángulo de 60° con el suelo y alcanza una altura de 6√3 m. Halla la longitud de la escalera.','sen(60°) = (6√3) / L -> (√3/2) = (6√3) / L -> L = 12 m.
Resultado final: Longitud = 12 m.',3,6,'Nivel 6: Longitud de escalera','9. Introducción a la Trigonometría','U3-09-10',''),
('c206846b-891c-4fee-9481-53f2ccc2b422','matematicas',3,'Rango de un conjunto de datos','Calcula el rango de los datos: 12, 19, 8, 25, 15, 10.','Rango = Valor máximo - Valor mínimo = 25 - 8 = 17.
Resultado final: Rango = 17.',3,1,'Nivel 1: Rango de un conjunto de datos','10. Estadística y Probabilidad Compuesta','U3-10-01',''),
('bdae965b-438c-47bc-ac27-1900926c51ab','matematicas',3,'Varianza y desviación estándar (datos no agrupados)','Calcula la varianza poblacional (σ² = Σ(xi - μ)² / N) y desviación estándar de: 4, 6, 8, 10.','Media μ = (4 + 6 + 8 + 10) / 4 = 7.
Desviaciones al cuadrado: (-3)² + (-1)² + 1² + 3² = 9 + 1 + 1 + 9 = 20.
Varianza σ² = 20 / 4 = 5; desviación estándar σ = √5 ≈ 2,24.
Resultado final: Varianza = 5; desviación estándar = √5 (≈ 2,24).',3,1,'Nivel 1: Varianza y desviación estándar (datos no agrupados)','10. Estadística y Probabilidad Compuesta','U3-10-02',''),
('0c32bdb8-b526-4d18-98de-679af47285fd','matematicas',3,'Desviación estándar nula','Si cinco mediciones son todas 12, ¿cuál es su rango, varianza y desviación estándar?','Todos los datos son iguales a la media (12), sin dispersión.
Resultado final: Rango = 0, varianza = 0 y desviación estándar = 0.',3,2,'Nivel 2: Desviación estándar nula','10. Estadística y Probabilidad Compuesta','U3-10-03',''),
('22118947-a705-45aa-8dd7-4fa8a630ff36','matematicas',3,'Variabilidad en calificaciones','Un grupo A tiene media 15 y desviación 1; un grupo B tiene media 15 y desviación 4. ¿Cuál es más homogéneo?','Menor desviación estándar implica menor dispersión alrededor de la media.
Resultado final: El grupo A es más homogéneo.',3,2,'Nivel 2: Variabilidad en calificaciones','10. Estadística y Probabilidad Compuesta','U3-10-04',''),
('3f5d13a1-1a67-4942-b8d4-4846f656f832','matematicas',3,'Principio fundamental del conteo','¿De cuántas maneras se puede combinar 4 camisas y 3 pantalones?','Multiplicamos las opciones de cada etapa: 4 × 3 = 12 combinaciones.
Resultado final: 12 maneras.',3,3,'Nivel 3: Principio fundamental del conteo','10. Estadística y Probabilidad Compuesta','U3-10-05',''),
('95701fe2-1c7a-43ce-96b6-13231f81c9df','matematicas',3,'Diagrama de árbol y eventos sucesivos','Se lanzan dos monedas equilibradas. ¿Cuántos resultados posibles hay y cuál es la probabilidad de obtener dos caras?','Resultados posibles: 2 × 2 = 4 ((C,C), (C,S), (S,C), (S,S)).
Probabilidad de (C,C): 1/4 = 0,25 (25%).
Resultado final: 4 resultados; P(dos caras) = 1/4 (0,25).',3,3,'Nivel 3: Diagrama de árbol y eventos sucesivos','10. Estadística y Probabilidad Compuesta','U3-10-06',''),
('cad2db34-e8ec-42ef-9e34-6b29ec5e36aa','matematicas',3,'Eventos independientes (producto de probabilidades)','Se lanza un dado y una moneda. Calcula la probabilidad de obtener un 6 en el dado y sello en la moneda.','P(6) = 1/6 y P(sello) = 1/2.
Por independencia: (1/6) × (1/2) = 1/12.
Resultado final: 1/12.',3,4,'Nivel 4: Eventos independientes (producto de probabilidades)','10. Estadística y Probabilidad Compuesta','U3-10-07',''),
('116ddd2d-aaa0-4ffe-a274-409d90dee891','matematicas',3,'Extracción sin reposición','Una caja tiene 3 bolas rojas y 2 azules. Se extraen dos bolas una tras otra sin reposición. Halla P(ambas rojas).','Primera roja: 3/5; segunda roja (quedan 2 rojas de 4): 2/4 = 1/2.
Probabilidad conjunta: (3/5) × (1/2) = 3/10 (0,3).
Resultado final: 3/10 (0,3).',3,4,'Nivel 4: Extracción sin reposición','10. Estadística y Probabilidad Compuesta','U3-10-08',''),
('aa8aff3a-75cb-40d9-be92-26c7b5ec18d2','matematicas',3,'Conteo de códigos de tres dígitos','¿Cuántos códigos de 3 cifras se pueden formar con los dígitos {1, 2, 3, 4} si se permiten repeticiones?','4 opciones para la 1.ª cifra × 4 para la 2.ª × 4 para la 3.ª = 4³ = 64.
Resultado final: 64 códigos.',3,5,'Nivel 5: Conteo de códigos de tres dígitos','10. Estadística y Probabilidad Compuesta','U3-10-09',''),
('212b006e-e76c-4909-9cb3-fb1109bb9a2f','matematicas',3,'Conteo sin repetición','Con los mismos dígitos {1, 2, 3, 4}, ¿cuántos códigos de 3 cifras distintas se pueden formar?','4 opciones para el 1.er lugar × 3 para el 2.º × 2 para el 3.º = 24.
Resultado final: 24 códigos.',3,6,'Nivel 6: Conteo sin repetición','10. Estadística y Probabilidad Compuesta','U3-10-10',''),
('1ebdeb2c-c446-482a-9c1d-b16e1568b4ee','matematicas',4,'Dominio de una función racional','Determina el dominio real de f(x) = 5 / (x - 3).','El denominador no puede anularse: x - 3 ≠ 0 -> x ≠ 3.
Resultado final: Dom(f) = ℝ - {3} = (-∞, 3) ∪ (3, +∞).',1,1,'Nivel 1: Dominio de una función racional','1. Estudio General de Funciones Reales','U4-01-01',''),
('c19d3d3a-f7d7-4f4d-ac32-50b89827fd80','matematicas',4,'Dominio de una función radical con raíz par','Halla el dominio de g(x) = √(2x - 8).','El radicando debe ser mayor o igual que cero: 2x - 8 ≥ 0.
2x ≥ 8 -> x ≥ 4.
Resultado final: Dom(g) = [4, +∞).',1,1,'Nivel 1: Dominio de una función radical con raíz par','1. Estudio General de Funciones Reales','U4-01-02',''),
('3f59cd11-3bdb-45db-9206-5122550ba7b3','matematicas',4,'Ceros o raíces de una función','Calcula los ceros de f(x) = 3x - 12 y de h(x) = x² - 9.','3x - 12 = 0 -> 3x = 12 -> x = 4.
x² - 9 = 0 -> (x - 3)(x + 3) = 0 -> x = 3 o x = -3.
Resultado final: Cero de f: x = 4; ceros de h: x = -3 y x = 3.',1,2,'Nivel 2: Ceros o raíces de una función','1. Estudio General de Funciones Reales','U4-01-03',''),
('0c4639d6-e968-4fa1-8987-b1c4577d6f04','matematicas',4,'Inyectividad en ℝ','Verifica si f(x) = 2x + 1 es inyectiva en ℝ.','Si f(x₁) = f(x₂): 2x₁ + 1 = 2x₂ + 1 -> 2x₁ = 2x₂ -> x₁ = x₂.
Resultado final: Sí es inyectiva en ℝ.',1,2,'Nivel 2: Inyectividad en ℝ','1. Estudio General de Funciones Reales','U4-01-04',''),
('b02dd91b-dec5-468f-b1a0-3b3a80c38943','matematicas',4,'Función biyectiva e inversa','Halla la función inversa f⁻¹(x) de f(x) = 3x - 6.','Escribimos y = 3x - 6; despejamos x: y + 6 = 3x -> x = (y + 6) / 3.
Intercambiamos variables para expresar f⁻¹(x).
Resultado final: f⁻¹(x) = (x + 6) / 3.',1,3,'Nivel 3: Función biyectiva e inversa','1. Estudio General de Funciones Reales','U4-01-05',''),
('48e29a9b-aec3-4b21-94d9-b86595b54737','matematicas',4,'Composición de funciones','Si f(x) = x + 3 y g(x) = 2x, calcula (f ∘ g)(4) y (g ∘ f)(4).','(f ∘ g)(4) = f(g(4)) = f(8) = 8 + 3 = 11.
(g ∘ f)(4) = g(f(4)) = g(7) = 2(7) = 14.
Resultado final: (f ∘ g)(4) = 11; (g ∘ f)(4) = 14.',1,3,'Nivel 3: Composición de funciones','1. Estudio General de Funciones Reales','U4-01-06',''),
('7f8f3421-5989-4210-9825-7b0fd1ec4288','matematicas',4,'Distancia entre dos puntos en el plano','Calcula la distancia entre A(1, 2) y B(4, 6) mediante d = √((x₂ - x₁)² + (y₂ - y₁)²).','d = √((4 - 1)² + (6 - 2)²) = √(3² + 4²) = √(9 + 16) = √25 = 5.
Resultado final: d(A, B) = 5.',1,4,'Nivel 4: Distancia entre dos puntos en el plano','1. Estudio General de Funciones Reales','U4-01-07',''),
('36248173-5d82-443e-8ac5-fb0e87923d21','matematicas',4,'Punto medio de un segmento','Halla el punto medio entre P(-2, 5) y Q(6, -1).','M = ((-2 + 6)/2, (5 + (-1))/2) = (4/2, 4/2) = (2, 2).
Resultado final: M(2, 2).',1,4,'Nivel 4: Punto medio de un segmento','1. Estudio General de Funciones Reales','U4-01-08',''),
('e7f59ca9-df67-4f8e-b527-35948cfdb72f','matematicas',4,'Rango de una función cuadrática básica','Determina el rango de f(x) = x² + 2 para x ∈ ℝ.','Como x² ≥ 0 para todo x ∈ ℝ, se cumple x² + 2 ≥ 2.
Resultado final: Ran(f) = [2, +∞).',1,5,'Nivel 5: Rango de una función cuadrática básica','1. Estudio General de Funciones Reales','U4-01-09',''),
('56ef01dc-01e2-44f0-a21f-c315f93a24ee','matematicas',4,'Modelado lineal en ciencias naturales','La temperatura T(h) (en °C) decrece 6 °C por cada km de altitud h desde 24 °C al nivel del mar. Escribe T(h) y halla T(3).','Modelo: T(h) = 24 - 6h.
Para h = 3 km: T(3) = 24 - 6(3) = 24 - 18 = 6 °C.
Resultado final: T(h) = 24 - 6h; a 3 km la temperatura es 6 °C.',1,6,'Nivel 6: Modelado lineal en ciencias naturales','1. Estudio General de Funciones Reales','U4-01-10',''),
('42cf7630-ea0a-4844-90c5-4233a03f780a','matematicas',4,'Evaluación de función exponencial','Dada f(x) = 2ˣ, calcula f(3), f(0) y f(-2).','f(3) = 2³ = 8; f(0) = 2⁰ = 1.
f(-2) = 2⁻² = 1 / 2² = 1/4.
Resultado final: f(3) = 8, f(0) = 1 y f(-2) = 1/4.',1,1,'Nivel 1: Evaluación de función exponencial','2. Función Exponencial','U4-02-01',''),
('08337f7d-3b88-44d4-85c6-6356486067d3','matematicas',4,'Crecimiento y decrecimiento exponencial','Clasifica como creciente o decreciente: f(x) = 5ˣ y g(x) = (1/3)ˣ.','En f(x) = 5ˣ, la base a = 5 > 1 -> función estrictamente creciente.
En g(x) = (1/3)ˣ, la base 0 < 1/3 < 1 -> función estrictamente decreciente.
Resultado final: f(x) es creciente; g(x) es decreciente.',1,1,'Nivel 1: Crecimiento y decrecimiento exponencial','2. Función Exponencial','U4-02-02',''),
('3e9e1168-b034-4c2a-a003-21d5a80da411','matematicas',4,'Dominio, rango y asíntota horizontal','Indica dominio, rango y asíntota horizontal de f(x) = 3ˣ - 4.','Dominio: ℝ; como 3ˣ > 0, se tiene 3ˣ - 4 > -4 -> rango: (-4, +∞).
Cuando x -> -∞, 3ˣ -> 0, por lo que y -> -4 (asíntota horizontal y = -4).
Resultado final: Dom = ℝ; Ran = (-4, +∞); asíntota y = -4.',1,2,'Nivel 2: Dominio, rango y asíntota horizontal','2. Función Exponencial','U4-02-03',''),
('12c70f89-9976-4601-9f1e-3e630d218415','matematicas',4,'Ecuación exponencial por igualación de bases','Resuelve: 2ˣ⁺¹ = 8.','Expresamos 8 = 2³: 2ˣ⁺¹ = 2³.
Igualamos exponentes: x + 1 = 3 -> x = 2.
Resultado final: x = 2.',1,2,'Nivel 2: Ecuación exponencial por igualación de bases','2. Función Exponencial','U4-02-04','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('32c48557-e600-4a7d-a830-6279d49ea1d4','matematicas',4,'Ecuación exponencial con fracción','Resuelve: (1/2)ˣ = 8.','(1/2)ˣ = 2⁻ˣ y 8 = 2³ -> 2⁻ˣ = 2³.
-x = 3 -> x = -3.
Resultado final: x = -3.',1,3,'Nivel 3: Ecuación exponencial con fracción','2. Función Exponencial','U4-02-05',''),
('f067beba-d5e1-4148-a1b8-eb1bcc2fafbf','matematicas',4,'Ecuación exponencial con potencias compuestas','Resuelve: 9ˣ = 27ˣ⁻¹.','Escribimos todo en base 3: (3²)ˣ = (3³)ˣ⁻¹ -> 3²ˣ = 3³ˣ⁻³.
Igualamos exponentes: 2x = 3x - 3 -> x = 3.
Resultado final: x = 3.',1,3,'Nivel 3: Ecuación exponencial con potencias compuestas','2. Función Exponencial','U4-02-06',''),
('0a9f7ccd-99a9-44f6-98e1-dc88fdb475f0','matematicas',4,'Crecimiento poblacional o bacteriano','Un cultivo de 100 bacterias se duplica cada hora: P(t) = 100 · 2ᵗ. ¿Cuántas hay tras 4 horas?','Sustituimos t = 4: P(4) = 100 · 2⁴ = 100 × 16 = 1.600 bacterias.
Resultado final: 1.600 bacterias.',1,4,'Nivel 4: Crecimiento poblacional o bacteriano','2. Función Exponencial','U4-02-08',''),
('372d2b57-1626-4743-90b6-61c54bd49aff','matematicas',4,'Interés compuesto discreto','Un capital de $500 crece al 10% anual durante 2 años: M = 500 · (1 + 0,10)². Halla el monto final.','M = 500 · (1,1)² = 500 · 1,21 = $605.
Resultado final: Monto final = $605.',1,5,'Nivel 5: Interés compuesto discreto','2. Función Exponencial','U4-02-09',''),
('53ef5374-1ac5-4ed6-835b-881c4212d415','matematicas',4,'Desintegración radiactiva','Una muestra de 80 g se reduce a la mitad cada período: m(n) = 80 · (1/2)ⁿ. Halla la masa tras 3 períodos.','m(3) = 80 · (1/2)³ = 80 / 8 = 10 g.
Resultado final: 10 g.',1,6,'Nivel 6: Desintegración radiactiva','2. Función Exponencial','U4-02-10',''),
('bf7dfc93-0c1c-44a6-8cdf-7663a8f4c81e','matematicas',4,'Definición de logaritmo','Calcula log₂(8), log₃(1/9) y log₅(1).','2³ = 8 -> log₂(8) = 3; 3⁻² = 1/9 -> log₃(1/9) = -2.
5⁰ = 1 -> log₅(1) = 0.
Resultado final: 3, -2 y 0 respectivamente.',1,1,'Nivel 1: Definición de logaritmo','3. Función Logarítmica','U4-03-01',''),
('dbb6780b-61d1-4811-9b97-49b28d6b21bb','matematicas',4,'Forma logarítmica y exponencial','Expresa 10³ = 1.000 en forma logarítmica y log₄(x) = 2 en forma exponencial.','10³ = 1.000 <-> log₁₀(1.000) = 3 (o log(1.000) = 3).
log₄(x) = 2 <-> 4² = x -> x = 16.
Resultado final: log(1.000) = 3; x = 16.',1,1,'Nivel 1: Forma logarítmica y exponencial','3. Función Logarítmica','U4-03-02',''),
('8f2f216d-908d-4a93-a4c0-ca067cb23723','matematicas',4,'Propiedades de producto y cociente','Expresa como un solo logaritmo: log₂(6) + log₂(4) - log₂(3).','log₂((6 × 4) / 3) = log₂(24 / 3) = log₂(8) = 3.
Resultado final: log₂(8) = 3.',1,2,'Nivel 2: Propiedades de producto y cociente','3. Función Logarítmica','U4-03-03',''),
('3b4afe17-f408-453a-9c0c-bd3debcae53c','matematicas',4,'Logaritmo de una potencia y raíz','Simplifica usando propiedades: log₃(9⁴) y log₂(∛8).','log₃(9⁴) = 4 · log₃(9) = 4 · 2 = 8.
log₂(8¹/³) = (1/3) · log₂(8) = (1/3) · 3 = 1.
Resultado final: 8 y 1 respectivamente.',1,2,'Nivel 2: Logaritmo de una potencia y raíz','3. Función Logarítmica','U4-03-04',''),
('5400eb79-be7d-44fc-a091-7b33cbe94515','matematicas',4,'Cambio de base','Calcula log₈(4) mediante cambio a base 2: log_b(a) = log₂(a) / log₂(b).','log₈(4) = log₂(4) / log₂(8) = 2 / 3.
Resultado final: 2/3.',1,3,'Nivel 3: Cambio de base','3. Función Logarítmica','U4-03-05',''),
('39865411-4ef4-4320-ab1e-7585d3f579f8','matematicas',4,'Dominio de una función logarítmica','Halla el dominio de f(x) = ln(x - 5).','El argumento de un logaritmo debe ser estrictamente positivo: x - 5 > 0 -> x > 5.
Resultado final: Dom(f) = (5, +∞).',1,3,'Nivel 3: Dominio de una función logarítmica','3. Función Logarítmica','U4-03-06',''),
('50b6590f-2f63-4432-81b3-da3fc3c52a3f','matematicas',4,'Ecuación logarítmica sencilla','Resuelve: log₃(2x - 1) = 2.','2x - 1 = 3² = 9 -> 2x = 10 -> x = 5.
Verificamos argumento: 2(5) - 1 = 9 > 0 (válido).
Resultado final: x = 5.',1,4,'Nivel 4: Ecuación logarítmica sencilla','3. Función Logarítmica','U4-03-07',''),
('51e54055-3076-47d9-a315-124c5c7441c8','matematicas',4,'Ecuación logarítmica con suma de logaritmos','Resuelve para x > 0: log(x) + log(2) = log(10).','log(2x) = log(10) -> 2x = 10 -> x = 5.
Resultado final: x = 5.',1,4,'Nivel 4: Ecuación logarítmica con suma de logaritmos','3. Función Logarítmica','U4-03-08',''),
('4bd16731-f47b-453b-a5cf-8587c1a0f6f1','matematicas',4,'Ecuación exponencial resuelta con logaritmos','Resuelve 10ˣ = 250 en términos de logaritmo decimal.','Aplicamos logaritmo decimal a ambos lados: x · log(10) = log(250).
Como log(10) = 1: x = log(250).
Resultado final: x = log(250) (≈ 2,398).',1,5,'Nivel 5: Ecuación exponencial resuelta con logaritmos','3. Función Logarítmica','U4-03-09',''),
('027ce042-f454-4418-ae17-0d23a34d2394','matematicas',4,'Escala de pH en química','Si pH = -log₁₀[H⁺] y una disolución tiene [H⁺] = 10⁻⁴ mol/L, calcula su pH.','pH = -log₁₀(10⁻⁴) = -(-4) = 4.
Resultado final: pH = 4.',1,6,'Nivel 6: Escala de pH en química','3. Función Logarítmica','U4-03-10',''),
('99b65768-63d3-4ab0-8073-f5fed10cf6dd','matematicas',4,'Conversión de grados a radianes','Convierte 120° a radianes usando rad = grados × (π / 180°).','120° × (π / 180°) = (120 / 180)π = 2π/3 rad.
Resultado final: 2π/3 rad.',2,1,'Nivel 1: Conversión de grados a radianes','4. Razones y Circunferencia Trigonométrica','U4-04-01',''),
('9b18958a-e98a-4ba0-a3f5-d108b62d7402','matematicas',4,'Conversión de radianes a grados','Convierte 3π/4 rad a grados sexagesimales.','(3π/4) × (180° / π) = 3 × 45° = 135°.
Resultado final: 135°',2,1,'Nivel 1: Conversión de radianes a grados','4. Razones y Circunferencia Trigonométrica','U4-04-02',''),
('ead6dc6d-4852-4b75-8928-6b3c4f7c1f5d','matematicas',4,'Longitud de arco en circunferencia','Calcula la longitud de arco s = r · θ para radio r = 6 cm y ángulo central θ = π/3 rad.','s = 6 × (π/3) = 2π cm (≈ 6,28 cm).
Resultado final: s = 2π cm (≈ 6,28 cm).',2,2,'Nivel 2: Longitud de arco en circunferencia','4. Razones y Circunferencia Trigonométrica','U4-04-03',''),
('787cebcc-bf5d-4014-b4a1-e01677267c53','matematicas',4,'Razones trigonométricas recíprocas','Si sen(α) = 3/5 y cos(α) = 4/5, halla csc(α), sec(α) y cot(α).','csc(α) = 1 / sen(α) = 5/3; sec(α) = 1 / cos(α) = 5/4.
cot(α) = cos(α) / sen(α) = (4/5) / (3/5) = 4/3.
Resultado final: csc(α) = 5/3, sec(α) = 5/4, cot(α) = 4/3.',2,2,'Nivel 2: Razones trigonométricas recíprocas','4. Razones y Circunferencia Trigonométrica','U4-04-04',''),
('cdc0cca9-3b3b-42c3-8548-e523dba7d5e9','matematicas',4,'Signos en la circunferencia unitaria por cuadrante','Indica los signos de sen(θ), cos(θ) y tan(θ) en el segundo cuadrante (90° < θ < 180°).','En el II cuadrante, y > 0 y x < 0: sen(θ) > 0 (+), cos(θ) < 0 (-).
tan(θ) = sen(θ) / cos(θ) < 0 (-).
Resultado final: sen(θ) > 0 (+), cos(θ) < 0 (-), tan(θ) < 0 (-).',2,3,'Nivel 3: Signos en la circunferencia unitaria por cuadrante','4. Razones y Circunferencia Trigonométrica','U4-04-05',''),
('a12b421d-499e-418e-8abb-a1cf41aae8b1','matematicas',4,'Suma de n términos de una P.G.','Calcula la suma de los 5 primeros términos de la P.G. con a₁ = 2 y r = 3 (Sₙ = a₁(rⁿ - 1) / (r - 1)).','S₅ = 2 × (3⁵ - 1) / (3 - 1) = 2 × (243 - 1) / 2 = 242.
Resultado final: S₅ = 242.',3,3,'Nivel 3: Suma de n términos de una P.G.','7. Sucesiones y Progresiones','U4-07-06',''),
('e1464593-6537-407b-8410-0e48f9a1cfb4','matematicas',4,'Reducción al primer cuadrante','Reduce sen(150°) y cos(300°) a razones de ángulos agudos del primer cuadrante.','sen(150°) = sen(180° - 30°) = +sen(30°) = 1/2.
cos(300°) = cos(360° - 60°) = +cos(60°) = 1/2.
Resultado final: sen(150°) = 1/2; cos(300°) = 1/2.',2,3,'Nivel 3: Reducción al primer cuadrante','4. Razones y Circunferencia Trigonométrica','U4-04-06',''),
('ae69d8fe-c5fc-4f7d-b3f5-3a88bcbe4d5c','matematicas',4,'Valor exacto en ángulo notable','Evalúa cos(π/3) + tan(π/4).','cos(60°) = 1/2 y tan(45°) = 1.
1/2 + 1 = 3/2.
Resultado final: 3/2.',2,4,'Nivel 4: Valor exacto en ángulo notable','4. Razones y Circunferencia Trigonométrica','U4-04-07',''),
('0b4fc4d2-8b81-4847-bf32-a93fc3427477','matematicas',4,'Amplitud y período de función seno','En y = 4 · sen(2x), indica amplitud y período (T = 2π / |B|).','Amplitud: |4| = 4.
Período: T = 2π / 2 = π.
Resultado final: Amplitud = 4; Período = π.',2,4,'Nivel 4: Amplitud y período de función seno','4. Razones y Circunferencia Trigonométrica','U4-04-08',''),
('066f3fec-465d-4e26-a55e-d865164729a9','matematicas',4,'Dominio y rango de seno y coseno','Indica dominio y rango de f(x) = sen(x) en ℝ.','Está definida para todo x ∈ ℝ y sus valores oscilan entre -1 y 1.
Resultado final: Dom = ℝ; Ran = [-1, 1].',2,5,'Nivel 5: Dominio y rango de seno y coseno','4. Razones y Circunferencia Trigonométrica','U4-04-09',''),
('73f420f3-d72a-41a3-9b81-dffacbae862b','matematicas',4,'Período de la función tangente','Halla el período de g(x) = tan(3x) usando T = π / |B|.','Con B = 3: T = π / 3.
Resultado final: Período = π/3.',2,6,'Nivel 6: Período de la función tangente','4. Razones y Circunferencia Trigonométrica','U4-04-10',''),
('09d25bb8-78a9-40d5-bcae-98af09b9ee1e','matematicas',4,'Identidad pitagórica para hallar coseno','Si sen(θ) = 3/5 y θ está en el I cuadrante, calcula cos(θ) usando sen²(θ) + cos²(θ) = 1.','(3/5)² + cos²(θ) = 1 -> 9/25 + cos²(θ) = 1 -> cos²(θ) = 16/25.
En el I cuadrante cos(θ) > 0 -> cos(θ) = 4/5.
Resultado final: cos(θ) = 4/5.',2,1,'Nivel 1: Identidad pitagórica para hallar coseno','5. Identidades y Ecuaciones Trigonométricas','U4-05-01',''),
('8722b0d4-3bf6-4cc0-a62e-7f2b1f9d6572','matematicas',4,'Identidad por cociente','Verifica que tan(x) · cos(x) = sen(x).','Sustituimos tan(x) = sen(x) / cos(x): (sen(x) / cos(x)) · cos(x) = sen(x).
Resultado final: Identidad verificada: sen(x) = sen(x).',2,1,'Nivel 1: Identidad por cociente','5. Identidades y Ecuaciones Trigonométricas','U4-05-02',''),
('b8f04c6a-3514-4612-8884-26593186fafe','matematicas',4,'Simplificación con identidad fundamental','Simplifica: (1 - cos²(x)) / sen(x).','Por identidad pitagórica, 1 - cos²(x) = sen²(x).
Dividimos: sen²(x) / sen(x) = sen(x).
Resultado final: sen(x).',2,2,'Nivel 2: Simplificación con identidad fundamental','5. Identidades y Ecuaciones Trigonométricas','U4-05-03',''),
('6544df1e-7e12-4790-805c-24d73c6a3072','matematicas',4,'Identidad con secante y tangente','Simplifica: sec²(x) - tan²(x).','Sabemos que 1 + tan²(x) = sec²(x), por lo que sec²(x) - tan²(x) = 1.
Resultado final: 1.',2,2,'Nivel 2: Identidad con secante y tangente','5. Identidades y Ecuaciones Trigonométricas','U4-05-04',''),
('0da4f7a8-eb12-4482-9e10-e081b98ab3b2','matematicas',4,'Suma de ángulos para seno','Calcula sen(75°) escribiendo 75° = 45° + 30° y usando sen(A + B) = sen(A)cos(B) + cos(A)sen(B).','sen(45°)cos(30°) + cos(45°)sen(30°) = (√2/2)(√3/2) + (√2/2)(1/2) = (√6 + √2) / 4.
Resultado final: (√6 + √2) / 4.',2,3,'Nivel 3: Suma de ángulos para seno','5. Identidades y Ecuaciones Trigonométricas','U4-05-05',''),
('e0d7b8ed-debd-4448-9c0a-e02022514565','matematicas',4,'Diferencia de ángulos para coseno','Calcula cos(15°) escribiendo 15° = 45° - 30° y usando cos(A - B) = cos(A)cos(B) + sen(A)sen(B).','(√2/2)(√3/2) + (√2/2)(1/2) = (√6 + √2) / 4.
Resultado final: (√6 + √2) / 4.',2,3,'Nivel 3: Diferencia de ángulos para coseno','5. Identidades y Ecuaciones Trigonométricas','U4-05-06',''),
('76841ee2-78c7-465b-aeec-e4410b8c9e96','matematicas',4,'Seno del ángulo doble','Si sen(x) = 3/5 y cos(x) = 4/5, halla sen(2x) = 2 · sen(x) · cos(x).','sen(2x) = 2 × (3/5) × (4/5) = 24/25.
Resultado final: sen(2x) = 24/25.',2,4,'Nivel 4: Seno del ángulo doble','5. Identidades y Ecuaciones Trigonométricas','U4-05-07',''),
('89b469d9-e422-4793-b7d9-485d8f06b5a4','matematicas',4,'Coseno del ángulo doble','Con cos(x) = 4/5, calcula cos(2x) usando cos(2x) = 2cos²(x) - 1.','cos(2x) = 2(16/25) - 1 = 32/25 - 25/25 = 7/25.
Resultado final: cos(2x) = 7/25.',2,4,'Nivel 4: Coseno del ángulo doble','5. Identidades y Ecuaciones Trigonométricas','U4-05-08',''),
('c68f7544-fb91-422c-9ed6-ac6648a23765','matematicas',4,'Ecuación trigonométrica básica en [0, 2π)','Resuelve en [0, 2π): sen(x) = 1/2.','El seno es positivo (1/2) en el I y II cuadrantes: x₁ = π/6 y x₂ = 5π/6.
Resultado final: x = π/6 y x = 5π/6.',2,5,'Nivel 5: Ecuación trigonométrica básica en [0, 2π)','5. Identidades y Ecuaciones Trigonométricas','U4-05-09',''),
('630217aa-7966-49da-846a-9acf9b78381d','matematicas',4,'Ecuación trigonométrica lineal en [0, 2π)','Resuelve en [0, 2π): 2cos(x) - 1 = 0.','cos(x) = 1/2 -> ángulos en I y IV cuadrantes: x₁ = π/3 y x₂ = 5π/3.
Resultado final: x = π/3 y x = 5π/3.',2,6,'Nivel 6: Ecuación trigonométrica lineal en [0, 2π)','5. Identidades y Ecuaciones Trigonométricas','U4-05-10',''),
('4669b536-e9a0-477d-9598-183503235550','matematicas',4,'Teorema del Seno: hallar un lado','En un triángulo ABC, A = 30°, B = 45° y el lado a (opuesto a A) mide 10 cm. Halla el lado b (a / sen(A) = b / sen(B)).','10 / sen(30°) = b / sen(45°) -> 10 / (1/2) = b / (√2/2).
20 = b / (√2/2) -> b = 20 × (√2/2) = 10√2 cm.
Resultado final: b = 10√2 cm (≈ 14,14 cm).',2,1,'Nivel 1: Teorema del Seno: hallar un lado','6. Resolución de Triángulos Oblicuángulos','U4-06-01',''),
('fdd7bc6c-ef4e-4419-a68f-f2b773588d68','matematicas',4,'Teorema del Seno: hallar un ángulo','En un triángulo, a = 8 cm, b = 4 cm y A = 60°. Halla sen(B).','8 / sen(60°) = 4 / sen(B) -> sen(B) = 4 · sen(60°) / 8 = (√3/2) / 2 = √3/4.
Resultado final: sen(B) = √3/4 (≈ 0,433).',2,1,'Nivel 1: Teorema del Seno: hallar un ángulo','6. Resolución de Triángulos Oblicuángulos','U4-06-02',''),
('e99de178-aaae-469b-a6cb-81155cdefaa6','matematicas',4,'Teorema del Coseno: hallar un lado','En un triángulo, b = 5 cm, c = 8 cm y el ángulo A = 60°. Calcula a (a² = b² + c² - 2bc · cos(A)).','a² = 25 + 64 - 2(5)(8) · cos(60°) = 89 - 80(1/2) = 89 - 40 = 49.
a = √49 = 7 cm.
Resultado final: a = 7 cm.',2,2,'Nivel 2: Teorema del Coseno: hallar un lado','6. Resolución de Triángulos Oblicuángulos','U4-06-03',''),
('cc787486-d80e-4a77-ae50-df41d91f68a9','matematicas',4,'Teorema del Coseno: hallar el coseno de un ángulo','Un triángulo tiene lados a = 5, b = 6 y c = 7. Halla cos(C) (c² = a² + b² - 2ab · cos(C)).','49 = 25 + 36 - 2(5)(6) · cos(C) -> 49 = 61 - 60 · cos(C).
60 · cos(C) = 12 -> cos(C) = 12/60 = 1/5.
Resultado final: cos(C) = 1/5 (0,2).',2,2,'Nivel 2: Teorema del Coseno: hallar el coseno de un ángulo','6. Resolución de Triángulos Oblicuángulos','U4-06-04',''),
('e582a7d9-9a8a-45b2-bc04-afdf1f071696','matematicas',4,'Área trigonométrica de un triángulo','Calcula el área de un triángulo con lados a = 6 cm, b = 10 cm y ángulo C = 30° (Área = (1/2)ab · sen(C)).','Área = 0,5 × 6 × 10 × sen(30°) = 30 × (1/2) = 15 cm².
Resultado final: Área = 15 cm²',2,3,'Nivel 3: Área trigonométrica de un triángulo','6. Resolución de Triángulos Oblicuángulos','U4-06-05',''),
('c5c93bbe-3787-4863-943a-80ef3dc285f1','matematicas',4,'Fórmula de Herón','Halla el área de un triángulo de lados 7 cm, 8 cm y 9 cm mediante s = (a + b + c) / 2 y Área = √(s(s - a)(s - b)(s - c)).','Semiperímetro s = (7 + 8 + 9) / 2 = 12.
Área = √(12 × 5 × 4 × 3) = √720 = 12√5 cm² (≈ 26,83 cm²).
Resultado final: Área = 12√5 cm² (≈ 26,83 cm²).',2,3,'Nivel 3: Fórmula de Herón','6. Resolución de Triángulos Oblicuángulos','U4-06-06',''),
('0ff7caac-ba88-40eb-9dd8-ad2f3099e4b9','matematicas',4,'Caso ambiguo en Teorema del Seno','Explica por qué al conocer dos lados y un ángulo opuesto a uno de ellos (SSA) pueden surgir dos soluciones para un ángulo.','Como sen(θ) = sen(180° - θ), un valor válido de sen(B) puede corresponder tanto a un ángulo agudo B como a su suplementario obtuso 180° - B si la suma de ángulos no supera 180°.
Resultado final: Por la simetría sen(θ) = sen(180° - θ) cuando el triángulo es factible.',2,4,'Nivel 4: Caso ambiguo en Teorema del Seno','6. Resolución de Triángulos Oblicuángulos','U4-06-07',''),
('64f4eb3b-cc3b-41fd-9fcf-433706acfd94','matematicas',4,'Suma de ángulos en triángulo oblicuángulo','En un triángulo, A = 52° y B = 73°. Calcula C.','C = 180° - (52° + 73°) = 180° - 125° = 55°.
Resultado final: C = 55°',2,4,'Nivel 4: Suma de ángulos en triángulo oblicuángulo','6. Resolución de Triángulos Oblicuángulos','U4-06-08',''),
('f7bfe0ad-95ec-44e5-a386-789c3f20fdd6','matematicas',4,'Triangulación topográfica','Dos observadores separados 100 m miran un punto con ángulos de 45° y 60° respecto a la base (tercer ángulo 75°). Plantea el cálculo del lado opuesto a 45°.','Por Ley del Seno: d / sen(45°) = 100 / sen(75°) -> d = 100 · sen(45°) / sen(75°).
Resultado final: d = 100 · sen(45°) / sen(75°) m (≈ 73,21 m).',2,5,'Nivel 5: Triangulación topográfica','6. Resolución de Triángulos Oblicuángulos','U4-06-09',''),
('4ef1bbc9-dfbc-42c1-963c-b7928724dc06','matematicas',4,'Lados que forman un triángulo','Verifica si segmentos de 4 cm, 5 cm y 10 cm pueden formar un triángulo.','Por desigualdad triangular, la suma de dos lados debe superar al tercero: 4 + 5 = 9 < 10.
Resultado final: No forman triángulo (4 + 5 < 10).',2,6,'Nivel 6: Lados que forman un triángulo','6. Resolución de Triángulos Oblicuángulos','U4-06-10',''),
('6e8ec8df-6e24-4a8c-b23f-067fe9aec0a2','matematicas',4,'Término general de una sucesión','Dada aₙ = 2n² - 1, calcula los cuatro primeros términos (n = 1, 2, 3, 4).','a₁ = 2(1) - 1 = 1; a₂ = 2(4) - 1 = 7.
a₃ = 2(9) - 1 = 17; a₄ = 2(16) - 1 = 31.
Resultado final: {1, 7, 17, 31}.',3,1,'Nivel 1: Término general de una sucesión','7. Sucesiones y Progresiones','U4-07-01',''),
('0b931fe7-1872-491b-975c-e2d282ee7624','matematicas',4,'Término n-ésimo de una progresión aritmética (P.A.)','En una P.A. con a₁ = 5 y diferencia d = 3, halla a₁₂ (aₙ = a₁ + (n - 1)d).','a₁₂ = 5 + (12 - 1) × 3 = 5 + 33 = 38.
Resultado final: a₁₂ = 38.',3,1,'Nivel 1: Término n-ésimo de una progresión aritmética (P.A.)','7. Sucesiones y Progresiones','U4-07-02',''),
('d87f8361-d308-4a6f-ac87-f4b79767d664','matematicas',4,'Suma de n términos de una P.A.','Calcula la suma de los primeros 10 términos de la P.A.: 2, 6, 10, ... (Sₙ = n(a₁ + aₙ) / 2).','a₁ = 2, d = 4 -> a₁₀ = 2 + 9 × 4 = 38.
S₁₀ = 10 × (2 + 38) / 2 = 10 × 20 = 200.
Resultado final: S₁₀ = 200.',3,2,'Nivel 2: Suma de n términos de una P.A.','7. Sucesiones y Progresiones','U4-07-03',''),
('c5efb5f8-69c7-4b44-b858-f6c50508981d','matematicas',4,'Interpolación de medios aritméticos','Interpola 2 medios aritméticos entre 4 y 16.','Hay n = 4 términos totales (a₁ = 4, a₄ = 16): 16 = 4 + 3d -> 3d = 12 -> d = 4.
Resultado final: Medios interpolados: 8 y 12 (P.A.: 4, 8, 12, 16).',3,2,'Nivel 2: Interpolación de medios aritméticos','7. Sucesiones y Progresiones','U4-07-04','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('a0f0624d-2a87-4f99-8967-5bf9042ad631','matematicas',4,'Término n-ésimo de una progresión geométrica (P.G.)','En una P.G. con a₁ = 3 y razón r = 2, calcula a₆ (aₙ = a₁ · rⁿ⁻¹).','a₆ = 3 × 2⁶⁻¹ = 3 × 2⁵ = 3 × 32 = 96.
Resultado final: a₆ = 96.',3,3,'Nivel 3: Término n-ésimo de una progresión geométrica (P.G.)','7. Sucesiones y Progresiones','U4-07-05',''),
('83cc1951-1740-40b9-bd6c-cbf5212717bb','matematicas',4,'Interpolación de medios geométricos','Interpola 1 medio geométrico positivo entre 4 y 36.','36 = 4 · r² -> r² = 9 -> r = 3.
Medio: 4 × 3 = 12.
Resultado final: 12 (P.G.: 4, 12, 36).',3,4,'Nivel 4: Interpolación de medios geométricos','7. Sucesiones y Progresiones','U4-07-07',''),
('506c47b2-72da-4a31-bfbd-0b8bc0e00405','matematicas',4,'Plan de ahorro en P.A.','Una persona ahorra $10 el primer mes y cada mes ahorra $5 más que el anterior. ¿Cuánto ahorra en el mes 8 y en total en 8 meses?','a₈ = 10 + 7 × 5 = $45.
S₈ = 8 × (10 + 45) / 2 = 4 × 55 = $220.
Resultado final: Mes 8: $45; total en 8 meses: $220.',3,4,'Nivel 4: Plan de ahorro en P.A.','7. Sucesiones y Progresiones','U4-07-08',''),
('c42766a6-c14e-43f8-b445-548966cee96b','matematicas',4,'Depreciación o reducción geométrica','Un valor inicial de $1.000 se multiplica por 0,5 cada año. ¿Cuál es su valor al tercer año (n = 3)?','a₃ = 1.000 × (0,5)³ = 1.000 × 0,125 = $125.
Resultado final: $125.',3,5,'Nivel 5: Depreciación o reducción geométrica','7. Sucesiones y Progresiones','U4-07-09',''),
('cc6fe99d-4501-475c-82a5-2668888a3253','matematicas',4,'Identificación de tipo de progresión','Determina si 3, 6, 12, 24 es P.A. o P.G. y halla su parámetro característico.','Cocientes sucesivos: 6/3 = 2, 12/6 = 2, 24/12 = 2 (razón constante r = 2).
Resultado final: Es P.G. con razón r = 2.',3,6,'Nivel 6: Identificación de tipo de progresión','7. Sucesiones y Progresiones','U4-07-10',''),
('437c3313-0af0-4fbd-9f77-8a0a93c79ab8','matematicas',4,'Potencias sucesivas de la unidad imaginaria i','Calcula i², i³, i⁴ y i¹⁸ (sabiendo que i² = -1 y el ciclo repite cada 4).','i² = -1; i³ = -i; i⁴ = 1.
18 ÷ 4 da residuo 2 -> i¹⁸ = i² = -1.
Resultado final: i² = -1, i³ = -i, i⁴ = 1, i¹⁸ = -1.',3,1,'Nivel 1: Potencias sucesivas de la unidad imaginaria i','8. Conjunto de los Números Complejos (ℂ)','U4-08-01',''),
('652a4c51-6ceb-4987-b7f3-8e53079980e7','matematicas',4,'Parte real, imaginaria, opuesto y conjugado','Dado z = 3 - 4i, indica Re(z), Im(z), su opuesto (-z) y su conjugado (z̄).','Re(z) = 3; Im(z) = -4.
Opuesto: -z = -3 + 4i; conjugado: z̄ = 3 + 4i.
Resultado final: Re = 3, Im = -4; -z = -3 + 4i; z̄ = 3 + 4i.',3,1,'Nivel 1: Parte real, imaginaria, opuesto y conjugado','8. Conjunto de los Números Complejos (ℂ)','U4-08-02',''),
('515d9a57-51ed-4896-a562-0dcfdf71b2dc','matematicas',4,'Adición y sustracción en forma binómica','Dados z₁ = 4 + 2i y z₂ = 1 - 5i, calcula z₁ + z₂ y z₁ - z₂.','z₁ + z₂ = (4 + 1) + (2 - 5)i = 5 - 3i.
z₁ - z₂ = (4 - 1) + (2 - (-5))i = 3 + 7i.
Resultado final: z₁ + z₂ = 5 - 3i; z₁ - z₂ = 3 + 7i.',3,2,'Nivel 2: Adición y sustracción en forma binómica','8. Conjunto de los Números Complejos (ℂ)','U4-08-03',''),
('b54674dd-89d2-48dc-87e6-4254c30ad01e','matematicas',4,'Multiplicación de números complejos','Multiplica: (2 + 3i)(1 - 2i).','2(1) + 2(-2i) + 3i(1) + 3i(-2i) = 2 - 4i + 3i - 6i².
Como i² = -1: 2 - i - 6(-1) = 8 - i.
Resultado final: 8 - i.',3,2,'Nivel 2: Multiplicación de números complejos','8. Conjunto de los Números Complejos (ℂ)','U4-08-04',''),
('b6c44cb1-5ed3-4095-8207-c4adac7a9ef8','matematicas',4,'División de números complejos','Calcula: (3 + i) / (1 - i) multiplicando arriba y abajo por el conjugado del denominador (1 + i).','Numerador: (3 + i)(1 + i) = 3 + 3i + i + i² = 2 + 4i.
Denominador: (1 - i)(1 + i) = 1 - i² = 2 -> (2 + 4i) / 2 = 1 + 2i.
Resultado final: 1 + 2i.',3,3,'Nivel 3: División de números complejos','8. Conjunto de los Números Complejos (ℂ)','U4-08-05',''),
('00f13454-4c2a-4d48-80c0-572c5fc2fc7e','matematicas',4,'Módulo de un número complejo','Calcula el módulo |z| de z = 3 + 4i (|a + bi| = √(a² + b²)).','|3 + 4i| = √(3² + 4²) = √(9 + 16) = √25 = 5.
Resultado final: |z| = 5.',3,3,'Nivel 3: Módulo de un número complejo','8. Conjunto de los Números Complejos (ℂ)','U4-08-06',''),
('45c71eea-abcd-46a1-982b-38522c0e0db2','matematicas',4,'Argumento principal de un número complejo','Halla el argumento principal θ de z = 1 + i en el plano complejo.','Está en el I cuadrante con a = 1, b = 1: tan(θ) = 1/1 = 1 -> θ = 45° (o π/4 rad).
Resultado final: θ = 45° (π/4 rad).',3,4,'Nivel 4: Argumento principal de un número complejo','8. Conjunto de los Números Complejos (ℂ)','U4-08-07',''),
('dd8002a1-3a32-4fce-bc16-5add36cc00fe','matematicas',4,'Forma polar a binómica','Convierte a forma binómica z con módulo r = 2 y argumento θ = 60° (z = r(cos(θ) + i · sen(θ))).','z = 2(cos(60°) + i · sen(60°)) = 2(1/2 + i(√3/2)) = 1 + i√3.
Resultado final: 1 + i√3.',3,4,'Nivel 4: Forma polar a binómica','8. Conjunto de los Números Complejos (ℂ)','U4-08-08',''),
('5ae6fcd4-e34f-4b27-8010-9886743c8df0','matematicas',4,'Producto de un complejo por su conjugado','Calcula z · z̄ para z = 5 + 2i.','(5 + 2i)(5 - 2i) = 5² - (2i)² = 25 - 4(-1) = 29 (igual a |z|²).
Resultado final: 29.',3,5,'Nivel 5: Producto de un complejo por su conjugado','8. Conjunto de los Números Complejos (ℂ)','U4-08-09',''),
('07fffc6a-e503-41e4-882a-62db7cb8bc40','matematicas',4,'Raíz cuadrada de un número negativo','Expresa √(-16) en términos de la unidad imaginaria i.','√(-16) = √(16 · (-1)) = √16 · √(-1) = 4i.
Resultado final: 4i.',3,6,'Nivel 6: Raíz cuadrada de un número negativo','8. Conjunto de los Números Complejos (ℂ)','U4-08-10',''),
('256f632f-5473-4551-b98f-822541bd8871','matematicas',4,'Módulo y dirección de un vector','Dado v = (0, -5), indica su módulo, dirección y sentido.','Módulo: |v| = √(0² + (-5)²) = 5.
Dirección vertical (eje y), sentido hacia abajo (negativo).
Resultado final: Módulo 5; dirección vertical; sentido hacia abajo.',3,1,'Nivel 1: Módulo y dirección de un vector','9. Vectores en el Plano (ℝ²)','U4-09-01',''),
('af7e8333-a078-4ccc-8d0f-47b7f81d6efd','matematicas',4,'Vector unitario (versor)','Verifica si u = (3/5, 4/5) es un vector unitario (|u| = 1).','|u| = √((3/5)² + (4/5)²) = √(9/25 + 16/25) = √(25/25) = 1.
Resultado final: Sí es unitario (|u| = 1).',3,1,'Nivel 1: Vector unitario (versor)','9. Vectores en el Plano (ℝ²)','U4-09-02',''),
('57cb740a-6470-42e3-827f-569fbedcfca3','matematicas',4,'Combinación lineal de vectores','Dados u = (2, 1) y v = (-1, 3), calcula 3u - 2v.','3u = (6, 3); 2v = (-2, 6).
3u - 2v = (6 - (-2), 3 - 6) = (8, -3).
Resultado final: (8, -3).',3,2,'Nivel 2: Combinación lineal de vectores','9. Vectores en el Plano (ℝ²)','U4-09-03',''),
('5aeb56ed-247c-4839-9523-db3a1de6fcbc','matematicas',4,'Producto escalar (producto punto)','Calcula u · v para u = (4, -2) y v = (3, 5) (u · v = x₁x₂ + y₁y₂).','u · v = (4)(3) + (-2)(5) = 12 - 10 = 2.
Resultado final: u · v = 2.',3,2,'Nivel 2: Producto escalar (producto punto)','9. Vectores en el Plano (ℝ²)','U4-09-04',''),
('d268309f-c7b6-4e7a-835e-54aadec25faa','matematicas',4,'Condición de perpendicularidad (ortogonalidad)','Verifica si u = (2, 3) y v = (-6, 4) son perpendiculares.','Calculamos el producto escalar: (2)(-6) + (3)(4) = -12 + 12 = 0.
Resultado final: Sí son perpendiculares (producto escalar igual a 0).',3,3,'Nivel 3: Condición de perpendicularidad (ortogonalidad)','9. Vectores en el Plano (ℝ²)','U4-09-05',''),
('10b4fe0f-c953-4a5e-b49b-5726f31acad7','matematicas',4,'Ángulo entre dos vectores','Halla cos(θ) entre u = (1, 0) y v = (1, √3) usando cos(θ) = (u · v) / (|u| |v|).','u · v = 1(1) + 0(√3) = 1; |u| = 1; |v| = √(1 + 3) = 2.
cos(θ) = 1 / (1 × 2) = 1/2 -> θ = 60°.
Resultado final: cos(θ) = 1/2; ángulo θ = 60°',3,3,'Nivel 3: Ángulo entre dos vectores','9. Vectores en el Plano (ℝ²)','U4-09-06',''),
('00f148e1-ba6e-4813-afb1-d47f04b2b936','matematicas',4,'Vector nulo','Si A = (3, -2), ¿cuál es el vector nulo 0 y cuál es el vector AA?','El vector nulo es (0, 0); el vector de un punto a sí mismo es AA = (3 - 3, -2 - (-2)) = (0, 0).
Resultado final: Vector nulo = (0, 0); AA = (0, 0).',3,4,'Nivel 4: Vector nulo','9. Vectores en el Plano (ℝ²)','U4-09-07',''),
('e277bcb0-0aef-4798-83dd-b662960a2df5','matematicas',4,'Composición de fuerzas en mecánica','Dos fuerzas actúan en un punto: F₁ = (5, 0) N y F₂ = (0, 12) N. Halla la fuerza resultante y su magnitud.','Resultante: F = F₁ + F₂ = (5, 12) N.
Magnitud: |F| = √(5² + 12²) = √(25 + 144) = √169 = 13 N.
Resultado final: F = (5, 12) N; magnitud = 13 N.',3,4,'Nivel 4: Composición de fuerzas en mecánica','9. Vectores en el Plano (ℝ²)','U4-09-08',''),
('8d7d871a-38e6-412e-b0a8-a5e3fd40d12a','matematicas',4,'Velocidad relativa','Un bote avanza a vb = (8, 0) km/h y la corriente es vc = (0, 6) km/h. Calcula la velocidad resultante y su rapidez.','Velocidad resultante: v = (8, 6) km/h.
Rapidez: |v| = √(8² + 6²) = 10 km/h.
Resultado final: Vector (8, 6) km/h; rapidez = 10 km/h.',3,5,'Nivel 5: Velocidad relativa','9. Vectores en el Plano (ℝ²)','U4-09-09',''),
('095b3c56-c931-43d7-8deb-5fd230c820ab','matematicas',4,'Determinación de parámetro para ortogonalidad','Halla k para que (k, 4) y (2, -3) sean perpendiculares.','(k)(2) + (4)(-3) = 0 -> 2k - 12 = 0 -> 2k = 12 -> k = 6.
Resultado final: k = 6.',3,6,'Nivel 6: Determinación de parámetro para ortogonalidad','9. Vectores en el Plano (ℝ²)','U4-09-10',''),
('af0a89b6-945d-41fd-b956-89c2bf466428','matematicas',5,'Teorema del Factor','Verifica si (x - 3) es factor de P(x) = x³ - 6x² + 11x - 6.','Evaluamos P(3): 3³ - 6(3)² + 11(3) - 6 = 27 - 54 + 33 - 6 = 0.
Como el resto es 0, (x - 3) es factor.
Resultado final: Sí es factor (P(3) = 0).',1,2,'Nivel 2: Teorema del Factor','1. Polinomios y Ecuaciones Algebraicas','U5-01-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/af0a89b6-945d-41fd-b956-89c2bf466428.jpeg?v=1797372060934'),
('455cc124-14a6-46c7-8ceb-8b141db26e5b','matematicas',5,'Raíces complejas conjugadas','Resuelve en ℂ: x² + 4 = 0.','x² = -4 -> x = ±√(-4) = ±2i.
Resultado final: x₁ = 2i y x₂ = -2i.',1,3,'Nivel 3: Raíces complejas conjugadas','1. Polinomios y Ecuaciones Algebraicas','U5-01-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/455cc124-14a6-46c7-8ceb-8b141db26e5b.jpeg?v=1797372184824'),
('b9e979b9-fa9e-4a6b-ad10-c71c315819a3','fisica',3,'Desplazamiento en dos tramos','Un caminante avanza 6 m al este y luego 8 m al norte. Halla desplazamiento neto y distancia recorrida.','Distancia recorrida: 6 + 8 = 14 m.
Desplazamiento neto: √(6² + 8²) = 10 m (noreste).
Resultado final: Desplazamiento = 10 m; distancia = 14 m.',1,6,'Nivel 6: Desplazamiento en dos tramos','2. Vectores en el Plano','F3-02-10',''),
('1bbada44-f1f0-4996-88b7-0657b9aecc60','matematicas',5,'Ecuación polinómica factorizable','Resuelve en ℝ: x³ - 4x = 0.','Factorizamos: x(x² - 4) = x(x - 2)(x + 2) = 0.
Resultado final: x = -2, x = 0 y x = 2.',1,3,'Nivel 3: Ecuación polinómica factorizable','1. Polinomios y Ecuaciones Algebraicas','U5-01-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/1bbada44-f1f0-4996-88b7-0657b9aecc60.jpeg?v=1797372247263'),
('2315ad63-f60c-459d-967f-77fee2ff4b70','matematicas',5,'Orden y elementos de una matriz','Dada A de 2 filas y 3 columnas con a₁₂ = 5 y a₂₃ = -1, indica su orden y las posiciones indicadas.','Orden: 2 × 3.
a₁₂ está en fila 1, columna 2; a₂₃ en fila 2, columna 3.
Resultado final: Orden 2 × 3; a₁₂ = 5, a₂₃ = -1.',1,1,'Nivel 1: Orden y elementos de una matriz','2. Matrices y Operaciones Matriciales','U5-02-01',''),
('9c6fde40-2dad-49e7-aa84-4e59b1de8377','matematicas',5,'Matriz transpuesta y simétrica','Halla la transpuesta Aᵀ de A = [[1, 4], [2, -3], [0, 5]].','Intercambiamos filas por columnas (orden pasa de 3 × 2 a 2 × 3).
Resultado final: Aᵀ = [[1, 2, 0], [4, -3, 5]].',1,1,'Nivel 1: Matriz transpuesta y simétrica','2. Matrices y Operaciones Matriciales','U5-02-02',''),
('72f10b98-cb64-4f0d-8783-cc4ce4bd729e','matematicas',5,'Matriz identidad y diagonal','Escribe la matriz identidad I₃ de orden 3.','Matriz cuadrada 3 × 3 con unos en la diagonal principal y ceros fuera de ella.
Resultado final: I₃ = [[1, 0, 0], [0, 1, 0], [0, 0, 1]].',1,2,'Nivel 2: Matriz identidad y diagonal','2. Matrices y Operaciones Matriciales','U5-02-03',''),
('0223fd1f-abf7-425b-bca1-3f27ad68523e','matematicas',5,'Adición y sustracción de matrices','Calcula A + B si A = [[2, -1], [3, 4]] y B = [[1, 5], [-2, 2]].','Sumamos entrada por entrada: [[2 + 1, -1 + 5], [3 - 2, 4 + 2]].
Resultado final: [[3, 4], [1, 6]].',1,2,'Nivel 2: Adición y sustracción de matrices','2. Matrices y Operaciones Matriciales','U5-02-04',''),
('5624bea7-3196-48c9-92fa-d3df1de55815','matematicas',5,'Producto de un escalar por una matriz','Calcula 3A si A = [[2, -4], [0, 5]].','Multiplicamos cada elemento por 3: [[6, -12], [0, 15]].
Resultado final: [[6, -12], [0, 15]].',1,3,'Nivel 3: Producto de un escalar por una matriz','2. Matrices y Operaciones Matriciales','U5-02-05',''),
('a742d593-c45a-4483-b80d-299fd4626c60','matematicas',5,'Multiplicación de matrices','Calcula A · B para A = [[1, 2], [0, 3]] y B = [[2, 1], [4, 0]].','Fila 1 × Col 1: 1(2) + 2(4) = 10; Fila 1 × Col 2: 1(1) + 2(0) = 1.
Fila 2 × Col 1: 0(2) + 3(4) = 12; Fila 2 × Col 2: 0(1) + 3(0) = 0.
Resultado final: A · B = [[10, 1], [12, 0]].',1,3,'Nivel 3: Multiplicación de matrices','2. Matrices y Operaciones Matriciales','U5-02-06',''),
('6ff6bccd-fb63-4b57-ac67-b8ef852dfac0','matematicas',5,'Igualdad de matrices','Si [[x + 1, 3], [2, y - 4]] = [[5, 3], [2, 1]], halla x e y.','x + 1 = 5 -> x = 4.
y - 4 = 1 -> y = 5.
Resultado final: x = 4 e y = 5.',1,4,'Nivel 4: Igualdad de matrices','2. Matrices y Operaciones Matriciales','U5-02-07',''),
('3207ba03-741f-4346-9f3d-5235380b8a6a','matematicas',5,'Inversa de matriz 2 × 2','Halla A⁻¹ para A = [[2, 1], [3, 2]] (det = ad - bc; [[d, -b], [-c, a]] / det).','det(A) = (2)(2) - (1)(3) = 4 - 3 = 1.
Intercambiamos diagonal principal y cambiamos signo a secundaria: [[2, -1], [-3, 2]].
Resultado final: A⁻¹ = [[2, -1], [-3, 2]].',1,4,'Nivel 4: Inversa de matriz 2 × 2','2. Matrices y Operaciones Matriciales','U5-02-08',''),
('444e7693-0a5c-4a11-aaee-ff3a3434a7e4','matematicas',5,'Gauss-Jordan en matriz aumentada 2 × 2','Resuelve el sistema x + y = 5 y x - y = 1 por Gauss-Jordan.','Matriz [[1, 1 | 5], [1, -1 | 1]]; restamos F₁ a F₂: [[1, 1 | 5], [0, -2 | -4]].
Dividimos F₂ entre -2: y = 2; luego x = 5 - 2 = 3.
Resultado final: x = 3, y = 2.',1,5,'Nivel 5: Gauss-Jordan en matriz aumentada 2 × 2','2. Matrices y Operaciones Matriciales','U5-02-09',''),
('b99458a8-edc1-4bff-bf20-90ebca3bab72','matematicas',5,'Tabla de producción matricial','Dos plantas producen [20, 30] y [15, 25] unidades de productos X e Y. Halla la producción total por producto.','Sumamos filas: [20 + 15, 30 + 25] = [35, 55].
Resultado final: 35 de X y 55 de Y.',1,6,'Nivel 6: Tabla de producción matricial','2. Matrices y Operaciones Matriciales','U5-02-10',''),
('ddeb823b-d5af-4efa-86e2-d14607980b7f','matematicas',5,'Modelo polinómico de volumen','De una lámina de 10 cm por 10 cm se cortan esquinas cuadradas de lado x para formar una caja sin tapa. Expresa su volumen.','Base: (10 - 2x)²; altura: x -> V(x) = x(10 - 2x)² = 4x³ - 40x² + 100x.
Resultado final: V(x) = 4x³ - 40x² + 100x cm³ (0 < x < 5).',1,5,'Nivel 5: Modelo polinómico de volumen','1. Polinomios y Ecuaciones Algebraicas','U5-01-09','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/ddeb823b-d5af-4efa-86e2-d14607980b7f.jpeg?v=1797372420821'),
('bb4e2163-63a9-4d97-93a2-a223553229fb','matematicas',5,'Determinante de orden 2','Calcula det([[4, 2], [3, 5]]) mediante ad - bc.','(4)(5) - (2)(3) = 20 - 6 = 14.
Resultado final: 14.',1,1,'Nivel 1: Determinante de orden 2','3. Determinantes y Sistemas Lineales (n × n)','U5-03-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/bb4e2163-63a9-4d97-93a2-a223553229fb.jpeg?v=1798477316355'),
('7153ec4f-d06d-46db-9269-5a19ce13fef1','matematicas',5,'Balanceo lineal de cantidades','Dado x + y = 12 y 2x + 2y = 24, indica si el sistema tiene solución única.','La segunda ecuación es múltiplo de la primera (det = 0): hay infinitas soluciones.
Resultado final: No tiene solución única (sistema compatible indeterminado).',1,6,'Nivel 6: Balanceo lineal de cantidades','3. Determinantes y Sistemas Lineales (n × n)','U5-03-10',''),
('5b39bacd-b6a8-49ba-8bc4-41eb7a87d432','matematicas',5,'Pendiente y ángulo de inclinación','Una recta tiene pendiente m = 1. Halla su ángulo de inclinación θ (tan(θ) = m).','tan(θ) = 1 -> θ = 45°.
Resultado final: θ = 45°',2,1,'Nivel 1: Pendiente y ángulo de inclinación','4. La Línea Recta en el Plano','U5-04-01',''),
('8a66650b-cf09-4dcc-b36a-f3016ddfdb1c','matematicas',5,'Ecuación punto-pendiente','Halla la ecuación de la recta con m = 3 que pasa por (2, -1) (y - y₁ = m(x - x₁)).','y - (-1) = 3(x - 2) -> y + 1 = 3x - 6 -> y = 3x - 7.
Resultado final: y = 3x - 7.',2,1,'Nivel 1: Ecuación punto-pendiente','4. La Línea Recta en el Plano','U5-04-02',''),
('222466cb-c9be-480c-86b3-7f196d7f350c','matematicas',5,'Ecuación general de la recta','Expresa y = -(2/3)x + 4 en forma general Ax + By + C = 0.','Multiplicamos por 3: 3y = -2x + 12 -> 2x + 3y - 12 = 0.
Resultado final: 2x + 3y - 12 = 0.',2,2,'Nivel 2: Ecuación general de la recta','4. La Línea Recta en el Plano','U5-04-03',''),
('5d33ec94-b39b-4234-8941-ab421892c705','matematicas',5,'Ecuación simétrica de la recta','Halla la ecuación simétrica (x/a + y/b = 1) de la recta con cortes en x en a = 4 y en y en b = -2.','Sustituimos a = 4 y b = -2 directamente en la forma simétrica.
Resultado final: x/4 + y/(-2) = 1 (o x/4 - y/2 = 1).',2,2,'Nivel 2: Ecuación simétrica de la recta','4. La Línea Recta en el Plano','U5-04-04',''),
('e5027ef1-6725-4a46-bf47-7c79b09757d3','matematicas',5,'Condición de paralelismo','Determina si y = 4x + 1 y 8x - 2y + 6 = 0 son paralelas.','Despejamos la segunda: 2y = 8x + 6 -> y = 4x + 3; ambas tienen m = 4.
Resultado final: Sí son paralelas (m₁ = m₂ = 4).',2,3,'Nivel 3: Condición de paralelismo','4. La Línea Recta en el Plano','U5-04-05',''),
('a287e905-0259-47f0-8d31-da13c930b880','matematicas',5,'Condición de perpendicularidad','Halla la pendiente de una recta perpendicular a y = 2x + 5 (m₁ · m₂ = -1).','2 · m₂ = -1 -> m₂ = -1/2.
Resultado final: m₂ = -1/2.',2,3,'Nivel 3: Condición de perpendicularidad','4. La Línea Recta en el Plano','U5-04-06',''),
('6c59aca3-ddd3-4c43-8ce1-e003ab15f4f1','matematicas',5,'Distancia de un punto a una recta','Calcula la distancia del origen (0, 0) a 3x + 4y - 10 = 0 (d = |Ax₀ + By₀ + C| / √(A² + B²)).','Numerador: |3(0) + 4(0) - 10| = 10; denominador: √(9 + 16) = 5.
d = 10 / 5 = 2.
Resultado final: d = 2.',2,4,'Nivel 4: Distancia de un punto a una recta','4. La Línea Recta en el Plano','U5-04-07',''),
('7de05346-beae-4c86-8108-47f57d50295d','matematicas',5,'Propiedad de intercambio de filas','Si det(A) = -7, ¿cuál es el determinante al intercambiar dos filas de A?','Intercambiar dos filas cambia el signo del determinante: -(-7) = 7.
Resultado final: 7.',1,2,'Nivel 2: Propiedad de intercambio de filas','3. Determinantes y Sistemas Lineales (n × n)','U5-03-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/7de05346-beae-4c86-8108-47f57d50295d.jpeg?v=1798477546775')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('0b31600e-c093-47e5-bd0a-ea9c7c429249','matematicas',5,'Sistema 3 × 3 sencillo por eliminación','Resuelve: x = 2, x + y = 5, x + y + z = 9.','De x + y = 5 con x = 2 -> y = 3.
De x + y + z = 9 -> 5 + z = 9 -> z = 4.
Resultado final: x = 2, y = 3, z = 4.',1,3,'Nivel 3: Sistema 3 × 3 sencillo por eliminación','3. Determinantes y Sistemas Lineales (n × n)','U5-03-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/0b31600e-c093-47e5-bd0a-ea9c7c429249.jpeg?v=1798477675860'),
('b2265565-179b-4dd7-ad10-0be96867a7fe','matematicas',5,'Eliminación gaussiana en sistema 3 × 3','En [[1, 1, 1 | 6], [0, 1, 1 | 4], [0, 0, 1 | 2]], halla z, y y x.','z = 2; y + 2 = 4 -> y = 2.
x + 2 + 2 = 6 -> x = 2.
Resultado final: x = 2, y = 2, z = 2.',1,4,'Nivel 4: Eliminación gaussiana en sistema 3 × 3','3. Determinantes y Sistemas Lineales (n × n)','U5-03-07','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/b2265565-179b-4dd7-ad10-0be96867a7fe.jpeg?v=1798477740371'),
('ed86f1cb-fc05-44ce-a2c2-ae96dece65ac','matematicas',5,'Determinante de múltiplo escalar','Si A es de orden 2 y det(A) = 3, halla det(2A) (det(kA) = kⁿ · det(A)).','det(2A) = 2² × 3 = 4 × 3 = 12.
Resultado final: det(2A) = 12.',1,5,'Nivel 5: Determinante de múltiplo escalar','3. Determinantes y Sistemas Lineales (n × n)','U5-03-09','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/ed86f1cb-fc05-44ce-a2c2-ae96dece65ac.jpeg?v=1798477877596'),
('716b066c-b22a-48fb-9582-d5667ef4fbf7','matematicas',5,'Circunferencia: ecuación canónica','Escribe la ecuación de la circunferencia con centro C(2, -3) y radio r = 4 ((x - h)² + (y - k)² = r²).','(x - 2)² + (y + 3)² = 16.
Resultado final: (x - 2)² + (y + 3)² = 16.',2,1,'Nivel 1: Circunferencia: ecuación canónica','5. Secciones Cónicas','U5-05-01',''),
('9b443d3b-03b6-453a-89de-c7b0ebe95240','matematicas',5,'Centro y radio desde ecuación canónica','Halla centro y radio de (x + 1)² + (y - 5)² = 9.','h = -1, k = 5 -> C(-1, 5); r = √9 = 3.
Resultado final: Centro C(-1, 5); radio r = 3.',2,1,'Nivel 1: Centro y radio desde ecuación canónica','5. Secciones Cónicas','U5-05-02',''),
('509800b0-9d5b-48d5-90dd-b37cfe05f5fc','matematicas',5,'Circunferencia centrada en el origen','Escribe la ecuación de una circunferencia centrada en (0, 0) de radio 5.','x² + y² = 5² = 25.
Resultado final: x² + y² = 25.',2,2,'Nivel 2: Circunferencia centrada en el origen','5. Secciones Cónicas','U5-05-03',''),
('63c7b5ef-8ece-4231-a9fc-e5b4bd3e5ceb','matematicas',5,'Parábola con vértice en el origen','Dada x² = 8y (4p = 8), halla p, foco y directriz.','4p = 8 -> p = 2; abre hacia arriba con vértice (0, 0).
Foco: F(0, 2); directriz: y = -2.
Resultado final: p = 2; foco (0, 2); directriz y = -2.',2,2,'Nivel 2: Parábola con vértice en el origen','5. Secciones Cónicas','U5-05-04',''),
('11aad0a7-2ca5-48f1-8526-556fdc31b355','matematicas',5,'Lado recto de una parábola','Calcula la longitud del lado recto (LR = |4p|) de y² = 12x.','4p = 12 -> LR = 12.
Resultado final: Lado recto = 12.',2,3,'Nivel 3: Lado recto de una parábola','5. Secciones Cónicas','U5-05-05',''),
('0e9c6f1a-c837-48ae-90bb-fc6fc843d620','matematicas',5,'Parábola con vértice trasladado','Identifica el vértice de (x - 3)² = 4(y + 2).','De (x - h)² = 4p(y - k) con h = 3 y k = -2.
Resultado final: Vértice V(3, -2).',2,3,'Nivel 3: Parábola con vértice trasladado','5. Secciones Cónicas','U5-05-06',''),
('8b6b3fd3-3e65-409e-820c-8bc29f21ac74','matematicas',5,'Elipse canónica centrada en el origen','Dada x²/25 + y²/9 = 1, halla semieje mayor a y semieje menor b.','a² = 25 -> a = 5; b² = 9 -> b = 3 (eje mayor horizontal).
Resultado final: a = 5 y b = 3.',2,4,'Nivel 4: Elipse canónica centrada en el origen','5. Secciones Cónicas','U5-05-07',''),
('cd3c808b-4101-4edb-a5b3-6f11cef3d5bd','matematicas',5,'Distancia focal y excentricidad de una elipse','Con a = 5 y b = 3 en una elipse, halla c (c² = a² - b²) y la excentricidad e = c/a.','c² = 25 - 9 = 16 -> c = 4.
e = 4 / 5 = 0,8.
Resultado final: c = 4; excentricidad e = 0,8.',2,4,'Nivel 4: Distancia focal y excentricidad de una elipse','5. Secciones Cónicas','U5-05-08',''),
('597236ac-f4f8-4005-8612-60d574e03065','matematicas',5,'Relación c² = a² + b² en hipérbola','Si en una hipérbola a = 3 y b = 4, calcula la distancia del centro a cada foco c.','c² = 3² + 4² = 9 + 16 = 25 -> c = 5.
Resultado final: c = 5.',2,6,'Nivel 6: Relación c² = a² + b² en hipérbola','5. Secciones Cónicas','U5-05-10',''),
('95361df8-fb24-48e9-8e5c-fc03a091c402','matematicas',5,'Distancia entre dos puntos en ℝ³','Calcula la distancia entre A(1, 0, 2) y B(3, 2, 2) (d = √((x₂ - x₁)² + (y₂ - y₁)² + (z₂ - z₁)²)).','d = √((3 - 1)² + (2 - 0)² + (2 - 2)²) = √(4 + 4 + 0) = √8 = 2√2.
Resultado final: d = 2√2 (≈ 2,83).',2,1,'Nivel 1: Distancia entre dos puntos en ℝ³','6. Vectores en el Espacio (ℝ³)','U5-06-01',''),
('b391edea-a919-43fa-be72-dc8c8c9fd262','matematicas',5,'Componentes y módulo de un vector en ℝ³','Halla el módulo de v = (2, -3, 6).','|v| = √(2² + (-3)² + 6²) = √(4 + 9 + 36) = √49 = 7.
Resultado final: |v| = 7.',2,1,'Nivel 1: Componentes y módulo de un vector en ℝ³','6. Vectores en el Espacio (ℝ³)','U5-06-02',''),
('2b1a1077-4d72-4ef2-beec-32f7bb71f5cd','matematicas',5,'Suma y resta de vectores en ℝ³','Dados u = (1, 4, -2) y v = (3, -1, 5), calcula u + v.','(1 + 3, 4 + (-1), -2 + 5) = (4, 3, 3).
Resultado final: u + v = (4, 3, 3).',2,2,'Nivel 2: Suma y resta de vectores en ℝ³','6. Vectores en el Espacio (ℝ³)','U5-06-03',''),
('5c7cc2f0-36d7-41a9-bf0b-a347806198e4','matematicas',5,'Producto escalar en ℝ³','Calcula u · v para u = (2, 1, -1) y v = (3, 4, 2).','(2)(3) + (1)(4) + (-1)(2) = 6 + 4 - 2 = 8.
Resultado final: u · v = 8.',2,2,'Nivel 2: Producto escalar en ℝ³','6. Vectores en el Espacio (ℝ³)','U5-06-04',''),
('57554d6c-74a6-4773-8922-6f42a0ed5238','matematicas',5,'Ortogonalidad en el espacio','Verifica si u = (1, 2, 3) y v = (4, 1, -2) son perpendiculares.','1(4) + 2(1) + 3(-2) = 4 + 2 - 6 = 0.
Resultado final: Sí son perpendiculares (u · v = 0).',2,3,'Nivel 3: Ortogonalidad en el espacio','6. Vectores en el Espacio (ℝ³)','U5-06-05',''),
('64044472-14ea-4de7-85b6-66378d6fba3e','matematicas',5,'Cosenos directores','Para v = (0, 0, 5) (módulo 5), halla cos(α), cos(β) y cos(γ) (x/|v|, y/|v|, z/|v|).','cos(α) = 0/5 = 0; cos(β) = 0/5 = 0; cos(γ) = 5/5 = 1.
Resultado final: cos(α) = 0, cos(β) = 0, cos(γ) = 1.',2,3,'Nivel 3: Cosenos directores','6. Vectores en el Espacio (ℝ³)','U5-06-06',''),
('c03067d0-9802-42f3-801d-082430a9a9b7','matematicas',5,'Distancia entre dos rectas paralelas','Calcula la distancia entre L₁: 3x + 4y - 5 = 0 y L₂: 3x + 4y + 5 = 0 (d = |C₂ - C₁| / √(A² + B²)).','d = |5 - (-5)| / 5 = 10 / 5 = 2.
Resultado final: d = 2.',2,5,'Nivel 5: Distancia entre dos rectas paralelas','4. La Línea Recta en el Plano','U5-04-09','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/c03067d0-9802-42f3-801d-082430a9a9b7.jpeg?v=1797372646807'),
('183ee126-2010-43b9-afe2-0fca251e53a6','matematicas',5,'Producto vectorial (cruz) básico','Calcula i × j en la base canónica de ℝ³.','Por regla de la mano derecha en base canónica dextrógira, i × j = k.
Resultado final: i × j = k = (0, 0, 1).',2,4,'Nivel 4: Producto vectorial (cruz) básico','6. Vectores en el Espacio (ℝ³)','U5-06-07',''),
('d5cfb6a8-2357-4fd7-95ca-fa0f6af45340','matematicas',5,'Producto cruz de dos vectores','Halla u × v para u = (1, 0, 0) y v = (0, 2, 0).','(1, 0, 0) × (0, 2, 0) = 2(i × j) = 2k = (0, 0, 2).
Resultado final: (0, 0, 2).',2,4,'Nivel 4: Producto cruz de dos vectores','6. Vectores en el Espacio (ℝ³)','U5-06-08',''),
('c6873cb7-902e-44b3-829a-07e51ae35fbc','matematicas',5,'Octantes en ℝ³','¿En qué región espacial se ubican los puntos con x > 0, y > 0 y z > 0?','Todas las coordenadas son positivas -> primer octante.
Resultado final: Primer octante.',2,5,'Nivel 5: Octantes en ℝ³','6. Vectores en el Espacio (ℝ³)','U5-06-09',''),
('d0450336-2ec1-4066-8175-bfd41e698f25','matematicas',5,'Multiplicación por escalar en ℝ³','Calcula -2 · (1, -3, 4).','(-2 × 1, -2 × (-3), -2 × 4) = (-2, 6, -8).
Resultado final: (-2, 6, -8).',2,6,'Nivel 6: Multiplicación por escalar en ℝ³','6. Vectores en el Espacio (ℝ³)','U5-06-10',''),
('ca671be7-d198-40a9-9dd0-817b6b1dcf23','matematicas',5,'Factorial de un número','Calcula 5! y 6! / 4!.','5! = 5 × 4 × 3 × 2 × 1 = 120.
6! / 4! = (6 × 5 × 4!) / 4! = 6 × 5 = 30.
Resultado final: 5! = 120; 6! / 4! = 30.',3,1,'Nivel 1: Factorial de un número','7. Teoría Combinatoria y Binomio de Newton','U5-07-01',''),
('1faf28b8-b2cc-4d4a-9666-308565fe1642','matematicas',5,'Permutaciones sin repetición','¿De cuántas maneras se pueden ordenar 4 libros distintos en un estante (Pₙ = n!)?','P₄ = 4! = 24 maneras.
Resultado final: 24 maneras.',3,1,'Nivel 1: Permutaciones sin repetición','7. Teoría Combinatoria y Binomio de Newton','U5-07-02',''),
('c5c75c5b-bee8-4dd9-8e51-67a340a9cc92','matematicas',5,'Variaciones sin repetición','Calcula V(5, 2) = 5! / (5 - 2)! (ordenar 2 elementos de 5).','V(5, 2) = 5! / 3! = 5 × 4 = 20.
Resultado final: 20.',3,2,'Nivel 2: Variaciones sin repetición','7. Teoría Combinatoria y Binomio de Newton','U5-07-03',''),
('f3029a1a-0111-446c-9d13-3518cddb73e6','matematicas',5,'Variaciones con repetición','¿Cuántas claves de 3 símbolos se forman con 2 símbolos {A, B} repitiéndolos (VR = nᵏ)?','2³ = 8 claves.
Resultado final: 8 claves.',3,2,'Nivel 2: Variaciones con repetición','7. Teoría Combinatoria y Binomio de Newton','U5-07-04',''),
('59550ee5-0ccf-4ccf-9797-4db9768aee5f','matematicas',5,'Combinaciones sin repetición','Calcula C(6, 2) = 6! / (2! · 4!) (elegir 2 integrantes de 6 sin importar el orden).','C(6, 2) = (6 × 5) / (2 × 1) = 30 / 2 = 15.
Resultado final: 15.',3,3,'Nivel 3: Combinaciones sin repetición','7. Teoría Combinatoria y Binomio de Newton','U5-07-05',''),
('9613d3d9-dbb3-4110-93d2-a853c946ab61','matematicas',5,'Propiedad de simetría de números combinatorios','Comprueba que C(7, 5) = C(7, 2).','Elegir 5 de 7 equivale a dejar fuera 2 de 7: (7 × 6) / 2 = 21.
Resultado final: Ambos valen 21.',3,3,'Nivel 3: Propiedad de simetría de números combinatorios','7. Teoría Combinatoria y Binomio de Newton','U5-07-06',''),
('a41f983b-0743-4c8f-9748-75832c34ca19','matematicas',5,'Triángulo de Pascal (fila 4)','Escribe los coeficientes binomiales de (a + b)⁴ desde el Triángulo de Pascal.','Fila n = 4: 1, 4, 6, 4, 1.
Resultado final: 1, 4, 6, 4, 1.',3,4,'Nivel 4: Triángulo de Pascal (fila 4)','7. Teoría Combinatoria y Binomio de Newton','U5-07-07',''),
('5f6bec02-4d06-44a1-8cfb-dc59296c3eac','matematicas',5,'Desarrollo completo del Binomio de Newton','Desarrolla (x + 2)³ usando coeficientes binomiales.','C(3,0)x³ + C(3,1)x²(2) + C(3,2)x(2²) + C(3,3)(2³) = x³ + 6x² + 12x + 8.
Resultado final: x³ + 6x² + 12x + 8.',3,4,'Nivel 4: Desarrollo completo del Binomio de Newton','7. Teoría Combinatoria y Binomio de Newton','U5-07-08',''),
('a214c592-5b9e-42cf-997c-b017485f11a5','matematicas',5,'Principio aditivo del conteo','Si puedes ir de A a B por 3 rutas terrestres o por 2 rutas fluviales, ¿cuántas opciones tienes?','Son alternativas excluyentes: 3 + 2 = 5 opciones.
Resultado final: 5 opciones.',3,5,'Nivel 5: Principio aditivo del conteo','7. Teoría Combinatoria y Binomio de Newton','U5-07-09',''),
('e7249e0d-9caf-42d7-aeec-0b4cbf26ad45','matematicas',5,'Término general del binomio','Halla el coeficiente de x² en el desarrollo de (x + 1)⁴.','Corresponde a C(4, 2) = (4 × 3) / 2 = 6.
Resultado final: El coeficiente es 6.',3,6,'Nivel 6: Término general del binomio','7. Teoría Combinatoria y Binomio de Newton','U5-07-10',''),
('d9fe298f-64b4-4e9f-a32f-a0282976a392','matematicas',5,'Límite directo de función polinómica','Calcula lim(x -> 3) (2x² - 4x + 1).','Sustituimos x = 3: 2(9) - 4(3) + 1 = 18 - 12 + 1 = 7.
Resultado final: 7.',3,1,'Nivel 1: Límite directo de función polinómica','8. Límites y Continuidad de Funciones','U5-08-01',''),
('053d03f5-4494-4cf7-87ce-3efbcc7f6bcd','matematicas',5,'Límites laterales y existencia del límite','Si lim(x -> 2⁻) f(x) = 5 y lim(x -> 2⁺) f(x) = 5, ¿existe lim(x -> 2) f(x)?','Ambos límites laterales existen y son iguales a 5.
Resultado final: Sí existe y vale 5.',3,1,'Nivel 1: Límites laterales y existencia del límite','8. Límites y Continuidad de Funciones','U5-08-02',''),
('e0efe859-e61e-4342-bd83-287d9f9ccf72','matematicas',5,'Indeterminación 0/0 por factorización','Calcula lim(x -> 2) (x² - 4) / (x - 2).','Al sustituir x = 2 resulta 0/0. Factorizamos numerador: ((x - 2)(x + 2)) / (x - 2) = x + 2 (para x ≠ 2).
Evaluamos en x = 2: 2 + 2 = 4.
Resultado final: 4.',3,2,'Nivel 2: Indeterminación 0/0 por factorización','8. Límites y Continuidad de Funciones','U5-08-03',''),
('c9e9101b-47f6-49ac-afc1-17c18d90a6ac','matematicas',5,'Indeterminación 0/0 con factor común','Calcula lim(x -> 0) (3x² + 5x) / x.','Factorizamos x: x(3x + 5) / x = 3x + 5 (para x ≠ 0).
Evaluamos en x = 0: 3(0) + 5 = 5.
Resultado final: 5.',3,2,'Nivel 2: Indeterminación 0/0 con factor común','8. Límites y Continuidad de Funciones','U5-08-04',''),
('56eb16e4-f68f-4668-8cfb-3a1829048861','matematicas',5,'Indeterminación ∞/∞ en función racional','Calcula lim(x -> ∞) (6x² + 1) / (2x² - 3).','Numerador y denominador tienen igual grado (2): el límite es el cociente de coeficientes principales 6 / 2 = 3.
Resultado final: 3.',3,3,'Nivel 3: Indeterminación ∞/∞ en función racional','8. Límites y Continuidad de Funciones','U5-08-05',''),
('6cc7bc42-4c0a-4392-9602-a4d6bd072f88','matematicas',5,'Límite al infinito cuando grado menor está arriba','Calcula lim(x -> ∞) 5 / x.','Al crecer x sin límite, 5 / x se aproxima a 0.
Resultado final: 0.',3,3,'Nivel 3: Límite al infinito cuando grado menor está arriba','8. Límites y Continuidad de Funciones','U5-08-06',''),
('0cf2a5c1-5efa-4ea1-9f12-d6eaa6374151','matematicas',5,'Asíntota vertical de función racional','Halla la ecuación de la asíntota vertical de f(x) = 1 / (x - 4).','El denominador se anula en x = 4 y el numerador no es 0 allí.
Resultado final: Asíntota vertical x = 4.',3,4,'Nivel 4: Asíntota vertical de función racional','8. Límites y Continuidad de Funciones','U5-08-07',''),
('e540ee4e-3340-4241-b84a-05c2ecd73e18','matematicas',5,'Asíntota horizontal de función racional','Halla la asíntota horizontal de f(x) = (4x + 1) / (2x - 3).','Igual grado (1): y = 4 / 2 = 2.
Resultado final: Asíntota horizontal y = 2.',3,4,'Nivel 4: Asíntota horizontal de función racional','8. Límites y Continuidad de Funciones','U5-08-08',''),
('4711747f-4035-45da-9553-04e69815e03d','matematicas',5,'Continuidad en un punto','Verifica si f(x) = x + 2 es continua en x = 1.','f(1) = 3 y lim(x -> 1) (x + 2) = 3; coinciden.
Resultado final: Sí es continua en x = 1.',3,5,'Nivel 5: Continuidad en un punto','8. Límites y Continuidad de Funciones','U5-08-09',''),
('f46305ca-435e-4104-ab9e-e9d894425805','matematicas',5,'Discontinuidad evitable (removible)','¿Qué tipo de discontinuidad presenta f(x) = (x² - 1) / (x - 1) en x = 1?','No está definida en x = 1, pero lim(x -> 1) (x + 1) = 2 existe: discontinuidad evitable.
Resultado final: Discontinuidad evitable en x = 1.',3,6,'Nivel 6: Discontinuidad evitable (removible)','8. Límites y Continuidad de Funciones','U5-08-10',''),
('f8ae68b1-5165-4dac-abfb-693f97a79db9','matematicas',5,'Regla de la potencia','Deriva f(x) = x⁵ (d/dx(xⁿ) = n · xⁿ⁻¹).','Bajamos el exponente 5 y restamos 1 al exponente: 5x⁴.
Resultado final: f′(x) = 5x⁴.',3,1,'Nivel 1: Regla de la potencia','9. Introducción a la Derivada','U5-09-01',''),
('b2347612-cc15-4f34-b281-e6e74abf823d','matematicas',5,'Derivada de constante y suma polinómica','Deriva P(x) = 3x⁴ - 2x³ + 7x - 9.','Derivamos término a término: 12x³ - 6x² + 7 - 0.
Resultado final: P′(x) = 12x³ - 6x² + 7.',3,1,'Nivel 1: Derivada de constante y suma polinómica','9. Introducción a la Derivada','U5-09-02',''),
('0c24bb9e-1753-4ec5-b6e4-d7d3b48d9800','matematicas',5,'Pendiente de la recta tangente','Halla la pendiente de la recta tangente a f(x) = x² en x = 3.','f′(x) = 2x -> evaluamos en x = 3: f′(3) = 2(3) = 6.
Resultado final: Pendiente m = 6.',3,2,'Nivel 2: Pendiente de la recta tangente','9. Introducción a la Derivada','U5-09-03',''),
('27abd08e-6353-4e88-82f0-570c4d7b7098','matematicas',5,'Regla del producto','Deriva h(x) = x² · sen(x) usando (u · v)′ = u′v + uv′.','u = x² -> u′ = 2x; v = sen(x) -> v′ = cos(x).
h′(x) = 2x · sen(x) + x² · cos(x).
Resultado final: h′(x) = 2x · sen(x) + x² · cos(x).',3,2,'Nivel 2: Regla del producto','9. Introducción a la Derivada','U5-09-04',''),
('bbcf3edd-aecc-4a53-8134-d77fede12865','matematicas',5,'Regla del cociente','Deriva f(x) = x / (x + 1) usando (u/v)′ = (u′v - uv′) / v².','u = x (u′ = 1), v = x + 1 (v′ = 1).
f′(x) = (1(x + 1) - x(1)) / (x + 1)² = 1 / (x + 1)².
Resultado final: f′(x) = 1 / (x + 1)².',3,3,'Nivel 3: Regla del cociente','9. Introducción a la Derivada','U5-09-05',''),
('3266c36c-5361-41ce-9137-660fb134c7a1','matematicas',5,'Regla de la cadena','Deriva y = (2x + 3)⁴.','Derivada externa: 4(2x + 3)³; derivada interna de (2x + 3): 2.
Multiplicamos: 4(2x + 3)³ × 2 = 8(2x + 3)³.
Resultado final: y′ = 8(2x + 3)³.',3,3,'Nivel 3: Regla de la cadena','9. Introducción a la Derivada','U5-09-06',''),
('3e85ba4c-0383-4edc-a4a2-ffa8956ce64a','matematicas',5,'Derivadas exponencial y logarítmica','Halla la derivada de f(x) = eˣ + ln(x) (para x > 0).','(eˣ)′ = eˣ y (ln x)′ = 1/x.
Resultado final: f′(x) = eˣ + 1/x.',3,4,'Nivel 4: Derivadas exponencial y logarítmica','9. Introducción a la Derivada','U5-09-07','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('6f9ea95b-b490-4af5-9957-73d4c4629ce7','matematicas',5,'Derivadas trigonométricas básicas','Deriva g(x) = 3 · sen(x) - 2 · cos(x).','(sen x)′ = cos x y (cos x)′ = -sen x.
g′(x) = 3 · cos(x) - 2(-sen(x)) = 3 · cos(x) + 2 · sen(x).
Resultado final: g′(x) = 3 · cos(x) + 2 · sen(x).',3,4,'Nivel 4: Derivadas trigonométricas básicas','9. Introducción a la Derivada','U5-09-08',''),
('1a75c93f-d4f1-4831-90d1-4fbcc8450d22','matematicas',5,'Velocidad instantánea en cinemática','La posición es s(t) = 4t² + 2t (en metros, t en segundos). Halla la velocidad v(t) = s′(t) y v(2).','v(t) = 8t + 2.
Para t = 2 s: v(2) = 8(2) + 2 = 18 m/s.
Resultado final: v(t) = 8t + 2 m/s; v(2) = 18 m/s.',3,5,'Nivel 5: Velocidad instantánea en cinemática','9. Introducción a la Derivada','U5-09-09',''),
('5fa70deb-e448-477f-bf17-80a085fc87d9','matematicas',5,'Extremo relativo (mínimo) de una función','Halla el punto crítico de f(x) = x² - 4x + 7 igualando f′(x) = 0.','f′(x) = 2x - 4 = 0 -> 2x = 4 -> x = 2.
Como f″(x) = 2 > 0, es un mínimo relativo en x = 2 (f(2) = 3).
Resultado final: Mínimo relativo en x = 2 (valor f(2) = 3).',3,6,'Nivel 6: Extremo relativo (mínimo) de una función','9. Introducción a la Derivada','U5-09-10',''),
('3b8a45bf-7d5c-415a-9ca7-689519ed7699','fisica',3,'Conversión de km/h a m/s','Convierte 72 km/h a metros por segundo (m/s) (1 km = 1.000 m y 1 h = 3.600 s).','72 km/h × (1.000 m / 1 km) × (1 h / 3.600 s) = 72.000 / 3.600 m/s.
Dividimos: 72.000 ÷ 3.600 = 20 m/s.
Resultado final: 20 m/s.',1,1,'Nivel 1: Conversión de km/h a m/s','1. Naturaleza de la Física y Medición','F3-01-02',''),
('f9e018e6-ecc4-4f80-afe2-1585e6c3ecca','fisica',3,'Prefijos del SI','Convierte 2,5 km a metros y 400 ms a segundos.','1 kilo (k) = 10³ -> 2,5 × 1.000 = 2.500 m.
1 mili (m) = 10⁻³ -> 400 × 0,001 = 0,4 s.
Resultado final: 2.500 m y 0,4 s.',1,2,'Nivel 2: Prefijos del SI','1. Naturaleza de la Física y Medición','F3-01-03',''),
('04374dd0-8ffc-4ffa-b9f5-a2e698b148cc','fisica',3,'Método analítico por suma de componentes','Suma los vectores A = (2, 5) m y B = (4, -2) m.','Rx = 2 + 4 = 6 m; Ry = 5 + (-2) = 3 m.
Resultado final: R = (6, 3) m.',1,3,'Nivel 3: Método analítico por suma de componentes','2. Vectores en el Plano','F3-02-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/04374dd0-8ffc-4ffa-b9f5-a2e698b148cc.jpeg?v=1797363755654'),
('c32826b8-3577-45e7-9213-cacaa808ba1e','fisica',3,'Ángulo de dirección a partir de componentes','Si vx = 5 m/s y vy = 5 m/s, halla el ángulo respecto a +x (tan(θ) = vy / vx).','tan(θ) = 5 / 5 = 1 -> θ = 45°.
Resultado final: θ = 45°',1,4,'Nivel 4: Ángulo de dirección a partir de componentes','2. Vectores en el Plano','F3-02-08','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/c32826b8-3577-45e7-9213-cacaa808ba1e.jpeg?v=1797363978936'),
('642be2d0-49ee-452f-af79-fb42e6ebfb34','fisica',3,'Velocidad en función del tiempo','Un móvil parte del reposo (v₀ = 0) con a = 3 m/s². Halla su velocidad a los 6 s (v = v₀ + a · t).','v = 0 + 3 × 6 = 18 m/s.
Resultado final: v = 18 m/s.',2,1,'Nivel 1: Velocidad en función del tiempo','4. Movimiento Rectilíneo Uniformemente Variado (MRUV)','F3-04-02',''),
('fc1d6386-847a-4da0-b9f3-8262915079f3','fisica',3,'Frenado (aceleración negativa)','Un vehículo a 20 m/s frena con a = -5 m/s² hasta detenerse (v = 0). ¿Cuánto tarda en frenar?','0 = 20 + (-5)t -> 5t = 20 -> t = 4 s.
Resultado final: t = 4 s.',2,2,'Nivel 2: Frenado (aceleración negativa)','4. Movimiento Rectilíneo Uniformemente Variado (MRUV)','F3-04-04',''),
('13b5774d-78a1-4979-99b3-d4283ea71f40','fisica',3,'Ecuación de Torricelli','Un móvil parte del reposo con a = 2 m/s² y recorre 25 m. Halla su velocidad final (v² = v₀² + 2ax).','v² = 0 + 2(2)(25) = 100 -> v = √100 = 10 m/s.
Resultado final: v = 10 m/s.',2,3,'Nivel 3: Ecuación de Torricelli','4. Movimiento Rectilíneo Uniformemente Variado (MRUV)','F3-04-05',''),
('cb586411-a902-4ce2-9ac0-c9a90bf42b8b','fisica',3,'Distancia de frenado con Torricelli','Un auto a 30 m/s desacelera a -6 m/s² hasta parar. Halla la distancia de frenado.','0² = 30² + 2(-6)x -> 0 = 900 - 12x -> 12x = 900 -> x = 75 m.
Resultado final: Distancia de frenado = 75 m.',2,3,'Nivel 3: Distancia de frenado con Torricelli','4. Movimiento Rectilíneo Uniformemente Variado (MRUV)','F3-04-06',''),
('b8888356-dffb-452b-ae3b-f0849ce9b630','fisica',3,'Pendiente en gráfica v-t','En una gráfica v-t, la velocidad sube de 4 m/s a 12 m/s en 2 s. ¿Cuál es la aceleración?','Pendiente = Δv / Δt = (12 - 4) / 2 = 4 m/s².
Resultado final: 4 m/s²',2,4,'Nivel 4: Pendiente en gráfica v-t','4. Movimiento Rectilíneo Uniformemente Variado (MRUV)','F3-04-07',''),
('e997ed1a-4d42-4449-b135-450b2f0d562d','fisica',3,'Gráfica aceleración-tiempo (a-t)','Si a = 3 m/s² constante durante 5 s partiendo de v₀ = 0, halla el cambio de velocidad.','Δv = a · t = 3 × 5 = 15 m/s.
Resultado final: Δv = 15 m/s.',2,4,'Nivel 4: Gráfica aceleración-tiempo (a-t)','4. Movimiento Rectilíneo Uniformemente Variado (MRUV)','F3-04-08',''),
('6c85d693-67a2-4f16-93e8-f20167218ad5','fisica',3,'MRUV con velocidad inicial no nula','Un móvil lleva v₀ = 5 m/s y acelera a 2 m/s² durante 3 s. Halla velocidad y desplazamiento.','v = 5 + 2(3) = 11 m/s.
x = 5(3) + 0,5(2)(3²) = 15 + 9 = 24 m.
Resultado final: v = 11 m/s; x = 24 m.',2,5,'Nivel 5: MRUV con velocidad inicial no nula','4. Movimiento Rectilíneo Uniformemente Variado (MRUV)','F3-04-09',''),
('4b7d1ca4-f5fd-421b-ba52-20b121d36cd8','fisica',3,'Signos de velocidad y aceleración','Si un móvil avanza en sentido positivo (v > 0) pero su aceleración es negativa (a < 0), ¿qué ocurre con su rapidez?','Velocidad y aceleración tienen signos opuestos, por lo que el móvil disminuye su rapidez (frena).
Resultado final: La rapidez disminuye (frena).',2,6,'Nivel 6: Signos de velocidad y aceleración','4. Movimiento Rectilíneo Uniformemente Variado (MRUV)','F3-04-10','')
on conflict (source_id) do nothing;
