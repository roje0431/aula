-- Parte 3 de 3. Ejecutar en Neon después de neon.sql. Se puede repetir sin duplicar.
alter table exercises add column if not exists source_id text unique;
alter table exercises add column if not exists momento int not null default 0;
alter table exercises add column if not exists nivel int not null default 1;
alter table exercises add column if not exists nivel_titulo text not null default '';
alter table exercises add column if not exists unidad text not null default '';
alter table exercises add column if not exists codigo text not null default '';
alter table exercises add column if not exists image_url text not null default '';
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('80453cb9-102d-4976-a388-e2d36e75dbfb','fisica',3,'Caída libre desde el reposo: velocidad','Un cuerpo se suelta desde el reposo (v₀ = 0). Halla su rapidez tras 3 s (usa g = 10 m/s²).','v = g · t = 10 × 3 = 30 m/s.
Resultado final: 30 m/s.',2,1,'Nivel 1: Caída libre desde el reposo: velocidad','5. Caída Libre y Lanzamiento Vertical','F3-05-01',''),
('f1101c36-e8e3-4f60-945b-52f935967abb','fisica',3,'Caída libre: altura recorrida','¿Desde qué altura cae un objeto si tarda 4 s en llegar al suelo partiendo del reposo (g = 10 m/s²)?','h = (1/2)g t² = 0,5 × 10 × (4²) = 5 × 16 = 80 m.
Resultado final: h = 80 m.',2,1,'Nivel 1: Caída libre: altura recorrida','5. Caída Libre y Lanzamiento Vertical','F3-05-02',''),
('39c0bfe0-9eda-4df2-9b75-bd8675cc37e7','fisica',3,'Tiempo de caída desde una altura dada','Se deja caer una piedra desde 45 m de altura. ¿Cuánto tarda en caer (g = 10 m/s²)?','45 = 0,5 × 10 × t² = 5t² -> t² = 9 -> t = 3 s.
Resultado final: t = 3 s.',2,2,'Nivel 2: Tiempo de caída desde una altura dada','5. Caída Libre y Lanzamiento Vertical','F3-05-03',''),
('7c0f9419-5258-4994-8267-ae6e80ef21f5','fisica',3,'Lanzamiento vertical hacia arriba: tiempo de subida','Se lanza una pelota verticalmente hacia arriba con v₀ = 30 m/s. Halla el tiempo hasta altura máxima (g = 10 m/s²).','En el punto más alto v = 0: 0 = 30 - 10t_sub -> t_sub = 3 s.
Resultado final: Tiempo de subida = 3 s.',2,2,'Nivel 2: Lanzamiento vertical hacia arriba: tiempo de subida','5. Caída Libre y Lanzamiento Vertical','F3-05-04',''),
('d72ca633-f696-45e7-8cae-e461c60b61a6','fisica',3,'Altura máxima en lanzamiento vertical','Con v₀ = 30 m/s y t_sub = 3 s (g = 10 m/s²), halla la altura máxima alcanzada.','h_max = v₀t - (1/2)gt² = 30(3) - 5(9) = 90 - 45 = 45 m.
Resultado final: Altura máxima = 45 m.',2,3,'Nivel 3: Altura máxima en lanzamiento vertical','5. Caída Libre y Lanzamiento Vertical','F3-05-05',''),
('b3ec5776-ee88-4677-8e9b-192473c71575','fisica',3,'Tiempo de vuelo total','Si una pelota tarda 3 s en subir hasta su altura máxima en terreno horizontal, ¿cuál es el tiempo total de vuelo?','Por simetría, t_vuelo = 2 × t_sub = 2 × 3 = 6 s.
Resultado final: Tiempo de vuelo = 6 s.',2,3,'Nivel 3: Tiempo de vuelo total','5. Caída Libre y Lanzamiento Vertical','F3-05-06',''),
('9d65df33-6fc8-411d-83f9-0fa0848c1521','fisica',3,'Simetría de velocidades','Una pelota se lanza hacia arriba a 20 m/s. ¿Con qué rapidez regresa al mismo nivel de lanzamiento (sin aire)?','Por simetría del movimiento vertical sin resistencia del aire, regresa con igual rapidez: 20 m/s (hacia abajo).
Resultado final: Rapidez de 20 m/s.',2,4,'Nivel 4: Simetría de velocidades','5. Caída Libre y Lanzamiento Vertical','F3-05-07',''),
('d8fc6983-b756-4ed3-98c3-75702bfb0949','fisica',3,'Lanzamiento vertical hacia abajo con velocidad inicial','Se arroja un objeto hacia abajo con v₀ = 5 m/s. Halla su velocidad a los 2 s (g = 10 m/s²).','v = v₀ + g · t = 5 + 10(2) = 25 m/s hacia abajo.
Resultado final: 25 m/s hacia abajo.',2,4,'Nivel 4: Lanzamiento vertical hacia abajo con velocidad inicial','5. Caída Libre y Lanzamiento Vertical','F3-05-08',''),
('9bee167f-293d-4515-b29e-ad41c8ca45e9','fisica',3,'Velocidad de impacto con Torricelli en caída libre','Un cuerpo cae desde el reposo desde 20 m. Halla la rapidez al llegar al suelo (g = 10 m/s²).','v² = 0 + 2gh = 2(10)(20) = 400 -> v = 20 m/s.
Resultado final: 20 m/s.',2,5,'Nivel 5: Velocidad de impacto con Torricelli en caída libre','5. Caída Libre y Lanzamiento Vertical','F3-05-09',''),
('435ab5a6-563b-4a31-a208-8c1bc5a5dd65','fisica',3,'Aceleración de la gravedad','En caída libre despreciando el rozamiento del aire, ¿cómo es la aceleración de un cuerpo más pesado frente a uno más liviano?','Todos los cuerpos en caída libre ideal experimentan la misma aceleración gravitatoria g.
Resultado final: Es igual para ambos (g).',2,6,'Nivel 6: Aceleración de la gravedad','5. Caída Libre y Lanzamiento Vertical','F3-05-10',''),
('b0cf430b-26f1-4dc7-af45-0eed000489d0','fisica',3,'Segunda Ley de Newton (F = m · a)','Sobre un bloque de 5 kg actúa una fuerza neta de 20 N. Calcula su aceleración.','a = F_neta / m = 20 N / 5 kg = 4 m/s².
Resultado final: a = 4 m/s²',3,1,'Nivel 1: Segunda Ley de Newton (F = m · a)','6. Concepto de Fuerza y Leyes de Newton','F3-06-01',''),
('a4b7161d-d8cd-4721-a971-ff164870289a','fisica',3,'Diferencia entre masa y peso (P = m · g)','Calcula el peso de un cuerpo de 10 kg usando g = 10 m/s².','P = m · g = 10 kg × 10 m/s² = 100 N.
Resultado final: Peso = 100 N (la masa sigue siendo 10 kg).',3,1,'Nivel 1: Diferencia entre masa y peso (P = m · g)','6. Concepto de Fuerza y Leyes de Newton','F3-06-02',''),
('7b677113-ed44-40e7-8334-fb393ce6e259','fisica',3,'Primera Ley de Newton: equilibrio traslacional','Un cuerpo está en reposo sobre una mesa y recibe 15 N a la derecha y 15 N a la izquierda. Halla la fuerza neta.','F_neta = 15 - 15 = 0 N -> permanece en equilibrio (∑F = 0).
Resultado final: Fuerza neta = 0 N.',3,2,'Nivel 2: Primera Ley de Newton: equilibrio traslacional','6. Concepto de Fuerza y Leyes de Newton','F3-06-03',''),
('3f7ebdea-9296-47d5-bd85-7cd94454aa9e','fisica',3,'Tercera Ley de Newton: acción y reacción','Si una persona empuja una pared con 40 N hacia el norte, ¿qué fuerza ejerce la pared sobre la persona?','Por acción y reacción, la fuerza tiene igual magnitud (40 N) y sentido opuesto (sur).
Resultado final: 40 N hacia el sur.',3,2,'Nivel 2: Tercera Ley de Newton: acción y reacción','6. Concepto de Fuerza y Leyes de Newton','F3-06-04',''),
('04c9dcab-2e8c-4233-b491-b2aa1fece949','fisica',3,'Fuerza neta a partir de masa y aceleración','Un carro de 1.200 kg acelera a 2 m/s². ¿Cuál es la fuerza neta aplicada?','F_neta = 1.200 × 2 = 2.400 N.
Resultado final: F_neta = 2.400 N.',3,3,'Nivel 3: Fuerza neta a partir de masa y aceleración','6. Concepto de Fuerza y Leyes de Newton','F3-06-05',''),
('eaa154b9-7d56-4d74-a8de-271d6418dd7f','fisica',3,'Masa a partir de peso','Un objeto pesa 60 N en un lugar donde g = 10 m/s². Halla su masa.','m = P / g = 60 / 10 = 6 kg.
Resultado final: Masa = 6 kg.',3,3,'Nivel 3: Masa a partir de peso','6. Concepto de Fuerza y Leyes de Newton','F3-06-06',''),
('94e70bee-13ee-4696-b8b0-9be11c92e982','fisica',3,'Inercia y velocidad constante','Si un objeto se desliza a velocidad constante de 8 m/s sin fricción, ¿cuál es su fuerza neta?','Velocidad constante implica aceleración cero -> F_neta = m · 0 = 0 N.
Resultado final: F_neta = 0 N.',3,4,'Nivel 4: Inercia y velocidad constante','6. Concepto de Fuerza y Leyes de Newton','F3-06-07',''),
('95b46f2c-8068-4490-9cf2-1da4f79f5d3d','fisica',3,'Diagrama de cuerpo libre (D.C.L.)','Enumera las fuerzas verticales sobre un libro apoyado en reposo sobre una mesa horizontal.','El peso P hacia abajo (ejercido por la Tierra) y la fuerza normal N hacia arriba (ejercida por la mesa), con N = P.
Resultado final: Peso P (abajo) y Normal N (arriba).',3,4,'Nivel 4: Diagrama de cuerpo libre (D.C.L.)','6. Concepto de Fuerza y Leyes de Newton','F3-06-08',''),
('4c3440de-5a6b-4a19-8ebb-a12d6eba6388','fisica',3,'Ascensor acelerando hacia arriba','Una persona de 60 kg está en un ascensor que sube con a = 2 m/s². Halla la fuerza normal (g = 10 m/s²).','N - mg = ma -> N = m(g + a) = 60(10 + 2) = 720 N.
Resultado final: Normal N = 720 N.',3,5,'Nivel 5: Ascensor acelerando hacia arriba','6. Concepto de Fuerza y Leyes de Newton','F3-06-09',''),
('ed039415-e8c0-4cca-8a01-01d75a7445e4','fisica',3,'Unidad de fuerza en el SI','¿A qué equivale 1 Newton (N) en unidades fundamentales del SI?','De F = m · a: 1 N = 1 kg · m/s².
Resultado final: 1 kg · m/s²',3,6,'Nivel 6: Unidad de fuerza en el SI','6. Concepto de Fuerza y Leyes de Newton','F3-06-10',''),
('d9902142-6faf-45be-a5d0-2c96173185a6','fisica',3,'Fuerza normal en plano horizontal','Un bloque de 8 kg reposa sobre una superficie horizontal plana. Halla la normal N (g = 10 m/s²).','Sin fuerzas verticales adicionales, N = P = m · g = 8 × 10 = 80 N.
Resultado final: N = 80 N.',3,1,'Nivel 1: Fuerza normal en plano horizontal','7. Fuerzas Comunes: Normal, Rozamiento y Tensión','F3-07-01',''),
('dd43b742-c60e-40cd-8a26-5aa460ccafaa','fisica',3,'Fuerza de rozamiento cinético','Un bloque tiene normal N = 50 N y coeficiente cinético μc = 0,2. Calcula fc = μc · N.','fc = 0,2 × 50 = 10 N.
Resultado final: fc = 10 N.',3,1,'Nivel 1: Fuerza de rozamiento cinético','7. Fuerzas Comunes: Normal, Rozamiento y Tensión','F3-07-02',''),
('b0b282e9-a75f-4de0-be84-b40362afa491','fisica',3,'Aceleración con rozamiento','A un bloque de 4 kg sobre superficie horizontal se aplica 22 N a la derecha y hay fricción de 6 N. Halla a.','F_neta = 22 - 6 = 16 N -> a = 16 / 4 = 4 m/s².
Resultado final: a = 4 m/s²',3,2,'Nivel 2: Aceleración con rozamiento','7. Fuerzas Comunes: Normal, Rozamiento y Tensión','F3-07-03',''),
('2f14d152-8eb8-4316-b384-a18713084c26','fisica',3,'Tensión en cuerda vertical en equilibrio','Una lámpara de 3 kg cuelga en reposo de una cuerda. Halla la tensión T (g = 10 m/s²).','T - P = 0 -> T = m · g = 3 × 10 = 30 N.
Resultado final: T = 30 N.',3,2,'Nivel 2: Tensión en cuerda vertical en equilibrio','7. Fuerzas Comunes: Normal, Rozamiento y Tensión','F3-07-04',''),
('35525cdd-98ed-4bf1-b142-c6ecbd110215','fisica',3,'Tensión acelerando hacia arriba','Una carga de 5 kg se tira verticalmente hacia arriba con a = 2 m/s². Halla T (g = 10 m/s²).','T - mg = ma -> T = 5(10 + 2) = 60 N.
Resultado final: T = 60 N.',3,3,'Nivel 3: Tensión acelerando hacia arriba','7. Fuerzas Comunes: Normal, Rozamiento y Tensión','F3-07-05',''),
('44569791-e539-4f6a-adbd-254883e3da77','fisica',3,'Normal en plano inclinado sin fuerzas extra','Con los datos del ejercicio anterior (P⊥ = 80 N), halla la fuerza normal N.','En dirección perpendicular al plano no hay aceleración: N = P⊥ = 80 N.
Resultado final: N = 80 N.',3,4,'Nivel 4: Normal en plano inclinado sin fuerzas extra','7. Fuerzas Comunes: Normal, Rozamiento y Tensión','F3-07-07',''),
('173077fa-28e9-4c07-a8be-2741b0a7028e','fisica',3,'Fricción estática máxima','Si N = 100 N y μe = 0,35, calcula fe,max = μe · N.','fe,max = 0,35 × 100 = 35 N.
Resultado final: fe,max = 35 N.',3,4,'Nivel 4: Fricción estática máxima','7. Fuerzas Comunes: Normal, Rozamiento y Tensión','F3-07-08',''),
('292a8a41-6628-4578-aebb-bb4902bff019','fisica',3,'Dos bloques conectados por cuerda','Dos bloques de 2 kg y 3 kg son jalados juntos sobre superficie lisa con F = 10 N. Halla la aceleración común.','Masa total: 2 + 3 = 5 kg; a = F / m_total = 10 / 5 = 2 m/s².
Resultado final: a = 2 m/s²',3,5,'Nivel 5: Dos bloques conectados por cuerda','7. Fuerzas Comunes: Normal, Rozamiento y Tensión','F3-07-09',''),
('fdb6cc2c-35b1-4411-88c3-583a804537a5','fisica',3,'Sentido de la fuerza de rozamiento','Si un bloque desliza hacia la derecha, ¿hacia dónde apunta la fuerza de rozamiento cinético?','El rozamiento cinético siempre se opone al deslizamiento relativo.
Resultado final: Hacia la izquierda.',3,6,'Nivel 6: Sentido de la fuerza de rozamiento','7. Fuerzas Comunes: Normal, Rozamiento y Tensión','F3-07-10',''),
('a9cbc511-5ae2-4deb-9cb9-f2447f3e7310','fisica',3,'Trabajo con ángulo de 60°','Una fuerza de 20 N forma 60° con un desplazamiento de 5 m (cos 60° = 0,5). Calcula W.','W = 20 × 5 × 0,5 = 50 J.
Resultado final: W = 50 J.',3,1,'Nivel 1: Trabajo con ángulo de 60°','8. Introducción al Trabajo Mecánico y Energía','F3-08-02',''),
('3044c03d-a39a-41d6-8f34-8f46c685a1ee','fisica',3,'Trabajo de fuerza perpendicular','¿Qué trabajo realiza la fuerza normal sobre un bloque que se desliza horizontalmente (θ = 90°, cos 90° = 0)?','W = N · d · cos(90°) = N · d · 0 = 0 J.
Resultado final: W = 0 J.',3,2,'Nivel 2: Trabajo de fuerza perpendicular','8. Introducción al Trabajo Mecánico y Energía','F3-08-03',''),
('6a4c05e1-dfa3-493f-8f22-9ef76d1db129','fisica',3,'Potencia mecánica media','Se realizan 300 J de trabajo en 6 s. Halla la potencia media (P = W / t).','P = 300 J / 6 s = 50 W (watts).
Resultado final: Potencia = 50 W.',3,2,'Nivel 2: Potencia mecánica media','8. Introducción al Trabajo Mecánico y Energía','F3-08-04',''),
('bfdd4646-8691-4e3f-8276-800489faf8c6','fisica',3,'Energía cinética','Calcula la energía cinética Ec = (1/2)mv² de un cuerpo de 4 kg a 3 m/s.','Ec = 0,5 × 4 × (3²) = 2 × 9 = 18 J.
Resultado final: Ec = 18 J.',3,3,'Nivel 3: Energía cinética','8. Introducción al Trabajo Mecánico y Energía','F3-08-05',''),
('6897c2d5-693f-4fda-b92f-3df527a1ff45','fisica',3,'Energía potencial gravitatoria','Calcula Ep = m · g · h para una masa de 2 kg a 5 m de altura (g = 10 m/s²).','Ep = 2 × 10 × 5 = 100 J.
Resultado final: Ep = 100 J.',3,3,'Nivel 3: Energía potencial gravitatoria','8. Introducción al Trabajo Mecánico y Energía','F3-08-06',''),
('77fe5152-6c17-4994-bb20-3e0a5f163916','fisica',3,'Conservación de energía mecánica','Un cuerpo de 2 kg se deja caer desde 10 m de altura sin rozamiento (g = 10 m/s²). Halla Ep inicial y Ec al llegar al suelo.','Ep,inicial = 2 × 10 × 10 = 200 J.
Sin rozamiento, toda la energía potencial se convierte en cinética: Ec,suelo = 200 J.
Resultado final: Ep,inicial = 200 J; Ec,suelo = 200 J.',3,4,'Nivel 4: Conservación de energía mecánica','8. Introducción al Trabajo Mecánico y Energía','F3-08-07',''),
('db2dca10-d839-4bc4-a364-7d297a1397a7','fisica',3,'Rapidez al llegar al suelo por energía','Con Ec,suelo = 200 J y masa 2 kg del ejercicio anterior, halla la rapidez al llegar al suelo.','(1/2)(2)v² = 200 -> v² = 200 -> v = √200 = 10√2 m/s (≈ 14,14 m/s).
Resultado final: v = 10√2 m/s (≈ 14,14 m/s).',3,4,'Nivel 4: Rapidez al llegar al suelo por energía','8. Introducción al Trabajo Mecánico y Energía','F3-08-08',''),
('8e0cb824-4693-4cc8-bcb3-4ac6b144ba1a','fisica',3,'Potencia en términos de fuerza y velocidad','Una fuerza constante de 50 N mueve un objeto a rapidez constante de 4 m/s en su dirección. Calcula P = F · v.','P = 50 N × 4 m/s = 200 W.
Resultado final: P = 200 W.',3,5,'Nivel 5: Potencia en términos de fuerza y velocidad','8. Introducción al Trabajo Mecánico y Energía','F3-08-09',''),
('376eb2ea-7732-4a35-85ea-ddc9f3f8f72d','fisica',3,'Energía mecánica total','Si en cierto instante Ec = 35 J y Ep = 65 J, calcula la energía mecánica Em = Ec + Ep.','Em = 35 + 65 = 100 J.
Resultado final: Em = 100 J.',3,6,'Nivel 6: Energía mecánica total','8. Introducción al Trabajo Mecánico y Energía','F3-08-10',''),
('be64d9b7-3632-41c7-998c-eeab66677af7','quimica',3,'Elemento vs. compuesto','Clasifica en elemento o compuesto: oxígeno (O2), agua (H2O), hierro (Fe) y sal común (NaCl).','Elementos (un solo tipo de átomo): oxígeno (O2) y hierro (Fe).
Compuestos (dos o más elementos combinados químicamente): agua (H2O) y sal común (NaCl).
Resultado final: Elementos: O2, Fe; Compuestos: H2O, NaCl.',1,1,'Nivel 1: Elemento vs. compuesto','2. — Sustancias Puras y Mezclas','Q3-02-01',''),
('ec7a6f15-fcc8-42d4-9b5f-51d618255be4','quimica',3,'Mezcla homogénea vs. heterogénea','Indica si agua con azúcar disuelta y aceite con agua son mezclas homogéneas o heterogéneas.','Agua con azúcar disuelta: homogénea (una sola fase visible); aceite con agua: heterogénea (dos fases distinguibles).
Resultado final: Agua-azúcar: homogénea; Aceite-agua: heterogénea.',1,2,'Nivel 2: Mezcla homogénea vs. heterogénea','2. — Sustancias Puras y Mezclas','Q3-02-02',''),
('0b9d6374-48f0-4d15-ad38-67e1832d1785','quimica',3,'Separación de sólido insoluble en líquido','¿Qué método físico básico separa arena mezclada con agua?','La filtración (o decantación) retiene el sólido insoluble y deja pasar el líquido.
Resultado final: Filtración (o decantación).',1,3,'Nivel 3: Separación de sólido insoluble en líquido','2. — Sustancias Puras y Mezclas','Q3-02-03',''),
('033b4524-f447-4336-b740-604de598ecaf','quimica',3,'Conversión de mililitros a litros','Convierte 750 mL a litros (1 L = 1.000 mL).','750 mL × (1 L / 1.000 mL) = 0,75 L.
Resultado final: 0,75 L.',1,2,'Nivel 2: Conversión de mililitros a litros','1. — Naturaleza de la Materia y Medición','Q3-01-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/033b4524-f447-4336-b740-604de598ecaf.jpeg?v=1797278398538'),
('c9282786-6614-4eb0-a000-1bc43c9d89ae','quimica',3,'Conversión de kilogramos a gramos','Convierte 2,4 kg a gramos (1 kg = 1.000 g).','2,4 kg × 1.000 g/kg = 2.400 g.
Resultado final: 2.400 g.',1,3,'Nivel 3: Conversión de kilogramos a gramos','1. — Naturaleza de la Materia y Medición','Q3-01-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/c9282786-6614-4eb0-a000-1bc43c9d89ae.jpeg?v=1797292197098'),
('3eea0633-d54f-46c5-a12c-575504d3c429','quimica',3,'Propiedades generales vs. específicas','Clasifica en general o específica: masa, punto de ebullición, volumen y densidad.','Generales (dependen de la cantidad de materia): masa y volumen.
Específicas (caracterizan la sustancia): punto de ebullición y densidad.
Resultado final: Generales: masa, volumen; Específicas: punto de ebullición, densidad.',1,4,'Nivel 4: Propiedades generales vs. específicas','1. — Naturaleza de la Materia y Medición','Q3-01-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/3eea0633-d54f-46c5-a12c-575504d3c429.jpeg?v=1797292373195'),
('b13b9593-0544-4cd6-9e2f-cd5ae5d1f462','quimica',3,'Separación de líquidos no miscibles','¿Qué método es adecuado para separar dos líquidos inmiscibles de distinta densidad como aceite y agua?','La decantación (por ejemplo, mediante embudo de decantación).
Resultado final: Decantación.',1,4,'Nivel 4: Separación de líquidos no miscibles','2. — Sustancias Puras y Mezclas','Q3-02-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/b13b9593-0544-4cd6-9e2f-cd5ae5d1f462.jpeg?v=1797292478449'),
('df43bfd8-866f-486c-9da5-dbcc609fc1cb','quimica',3,'Masa a partir de densidad y volumen','Un líquido tiene densidad 0,8 g/cm3 y volumen 50 cm3. Halla su masa m = ρ · V.','m = 0,8 g/cm3 × 50 cm3 = 40 g.
Resultado final: m = 40 g.',1,6,'Nivel 6: Masa a partir de densidad y volumen','1. — Naturaleza de la Materia y Medición','Q3-01-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/df43bfd8-866f-486c-9da5-dbcc609fc1cb.jpeg?v=1797292585663'),
('dd494ba4-0616-44a6-abe1-7e1927007298','quimica',3,'Separación magnética','¿Cómo se separa limadura de hierro mezclada con azufre en polvo?','Mediante imantación, atrayendo el hierro magnético con un imán.
Resultado final: Imantación.',1,5,'Nivel 5: Separación magnética','2. — Sustancias Puras y Mezclas','Q3-02-05',''),
('58ac7314-3f9e-4c7f-8f5a-ba8178c7551c','quimica',3,'Recuperación de sal disuelta en agua','¿Qué proceso permite obtener la sal sólida a partir de una disolución de sal en agua?','La evaporación (o cristalización) elimina el agua y deja la sal como residuo sólido.
Resultado final: Evaporación / cristalización.',1,6,'Nivel 6: Recuperación de sal disuelta en agua','2. — Sustancias Puras y Mezclas','Q3-02-06',''),
('ce809b93-f92f-4713-9441-7fe0281645b8','quimica',3,'Destilación sencilla','¿En qué propiedad se basa la separación de dos líquidos miscibles por destilación sencilla?','En la diferencia de puntos de ebullición entre los componentes.
Resultado final: Diferencia de puntos de ebullición.',1,1,'Nivel 1: Destilación sencilla','2. — Sustancias Puras y Mezclas','Q3-02-07',''),
('a700658b-7385-4b9f-a052-a2c8fa4c9e07','quimica',3,'Tamización','¿Cuándo se utiliza la tamización?','Para separar mezclas de sólidos secos de distintos tamaños de partícula usando mallas o tamices.
Resultado final: Sólidos de distinto tamaño de grano.',1,2,'Nivel 2: Tamización','2. — Sustancias Puras y Mezclas','Q3-02-08','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('f7e2a8f3-7ab2-4def-8dff-3fc0a360f982','quimica',3,'Número de fases','¿Cuántas fases presenta una mezcla homogénea en equilibrio?','Por definición, una mezcla homogénea presenta una sola fase uniforme.
Resultado final: Una (1) fase.',1,3,'Nivel 3: Número de fases','2. — Sustancias Puras y Mezclas','Q3-02-09',''),
('0e2ffb73-0ada-4265-98c0-2e98cb40ac85','quimica',3,'Sustancia pura vs. mezcla','¿Por qué el agua destilada es sustancia pura y el agua potable es mezcla?','El agua destilada consta prácticamente de H2O; el agua potable contiene sales y gases disueltos.
Resultado final: Destilada: pura; Potable: mezcla.',1,4,'Nivel 4: Sustancia pura vs. mezcla','2. — Sustancias Puras y Mezclas','Q3-02-10',''),
('f062712b-d6df-4143-a10c-b6fc93b760ae','quimica',3,'Evidencias de reacción química','Menciona tres evidencias observables frecuentes de una reacción química.','Desprendimiento de gas (burbujas/efervescencia), formación de precipitado, cambio de color o liberación/absorción de calor.
Resultado final: Gas, precipitado, cambio de color o calor.',1,4,'Nivel 4: Evidencias de reacción química','3. — Cambios Físicos y Cambios Químicos','Q3-03-04',''),
('a16997cb-546e-41f7-b285-276b706a9081','quimica',3,'Reacción exotérmica vs. endotérmica','¿Qué indica que un recipiente se caliente al ocurrir una reacción?','Que el sistema libera energía térmica hacia el entorno (reacción exotérmica).
Resultado final: Liberación de calor (exotérmica).',1,5,'Nivel 5: Reacción exotérmica vs. endotérmica','3. — Cambios Físicos y Cambios Químicos','Q3-03-05',''),
('44da13d7-24de-472e-9504-40a7bf7f337d','quimica',3,'Combustión como fenómeno químico','¿Por qué la combustión de gas doméstico es un cambio químico?','Porque el combustible reacciona con oxígeno formando nuevas sustancias (como dióxido de carbono y agua) con liberación de energía.
Resultado final: Transforma reactivos en nuevas sustancias.',1,6,'Nivel 6: Combustión como fenómeno químico','3. — Cambios Físicos y Cambios Químicos','Q3-03-06',''),
('6cccdadb-22ec-4e7f-8fc9-9c17a07e4e59','quimica',3,'Disolución como proceso físico','¿Por qué disolver sal en agua se clasifica habitualmente como cambio físico?','Porque al evaporar el agua se recupera la sal con sus propiedades originales sin alteración química permanente.
Resultado final: Es reversible y conserva la identidad de la sal.',1,1,'Nivel 1: Disolución como proceso físico','3. — Cambios Físicos y Cambios Químicos','Q3-03-07',''),
('6c320c90-5548-4c0b-8ff2-a54f8bd730ec','quimica',3,'Reversibilidad','¿Por qué muchos cambios físicos son fácilmente reversibles y muchos cambios químicos no lo son?','Los cambios físicos no rompen ni forman enlaces químicos nuevos; los químicos reorganizan enlaces y crean nuevas sustancias.
Resultado final: Por formación de nuevas sustancias con nuevos enlaces.',1,2,'Nivel 2: Reversibilidad','3. — Cambios Físicos y Cambios Químicos','Q3-03-08',''),
('d6f6b6b4-1fb8-4f4c-822b-12c9efab0e70','quimica',3,'Masa de un reactivo faltante','Si 10 g de X reaccionan con Y para formar 28 g de producto en sistema cerrado, halla la masa de Y consumida.','10 g + mY = 28 g → mY = 18 g.
Resultado final: 18 g de Y.',1,3,'Nivel 3: Masa de un reactivo faltante','3. — Cambios Físicos y Cambios Químicos','Q3-03-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/d6f6b6b4-1fb8-4f4c-822b-12c9efab0e70.jpeg?v=1797325531272'),
('2d00aab6-1187-480f-860d-71e17857fa85','quimica',3,'Fermentación y cocina','¿La fermentación de azúcares en pan o bebidas es un cambio físico o químico?','Es un proceso bioquímico que transforma los azúcares en otras sustancias (como alcohol/ácidos y gas
CO2).
Resultado final: Cambio químico.',1,3,'Nivel 3: Fermentación y cocina','3. — Cambios Físicos y Cambios Químicos','Q3-03-09',''),
('4b005c1b-cb9d-4a4e-90be-96b2631fe6e2','quimica',3,'Cargas de partículas subatómicas','Indica la carga eléctrica relativa de protón, neutrón y electrón.','Protón: positiva (+1); Neutrón: neutra (0); Electrón: negativa (−1).
Resultado final: Protón (+), Neutrón (0), Electrón (−).',2,1,'Nivel 1: Cargas de partículas subatómicas','4. — El Átomo y sus Partículas Subatómicas','Q3-04-01',''),
('0f91de35-23b0-42cc-ae7f-acb47eb899d4','quimica',3,'Número atómico (Z) y electrones en átomo neutro','Un átomo neutro tiene Z = 11. ¿Cuántos protones y cuántos electrones posee?','Número de protones = Z = 11; por neutralidad eléctrica, electrones = 11.
Resultado final: 11 protones y 11 electrones.',2,2,'Nivel 2: Número atómico (Z) y electrones en átomo neutro','4. — El Átomo y sus Partículas Subatómicas','Q3-04-02',''),
('f1192e0e-9fbf-437f-806c-144531a40a0e','quimica',3,'Número másico (A) y neutrones','Un átomo tiene Z = 6 y A = 12. Halla el número de neutrones (N = A − Z).','N = 12 − 6 = 6 neutrones.
Resultado final: 6 neutrones.',2,3,'Nivel 3: Número másico (A) y neutrones','4. — El Átomo y sus Partículas Subatómicas','Q3-04-03',''),
('0128eb03-9d3c-41da-bd36-690728cf1a30','quimica',3,'Cálculo de número másico A','Si un núcleo contiene 8 protones y 9 neutrones, halla A = p+ + n0.','A = 8 + 9 = 17.
Resultado final: A = 17.',2,4,'Nivel 4: Cálculo de número másico A','4. — El Átomo y sus Partículas Subatómicas','Q3-04-04',''),
('21b7d069-bf49-424f-9196-4b90fbee82ac','quimica',3,'Isótopos','¿Qué caracteriza a dos isótopos de un mismo elemento químico?','Tienen igual número atómico Z (protones), pero distinto número de neutrones y por tanto distinto número másico A.
Resultado final: Igual Z, distinto número de neutrones/A.',2,5,'Nivel 5: Isótopos','4. — El Átomo y sus Partículas Subatómicas','Q3-04-05',''),
('1daf2232-5afd-4051-adb2-3b9f642434af','quimica',3,'Ión catión y anión','Si un átomo neutro con 12 protones pierde 2 electrones, ¿qué carga neta adquiere?','Queda con 12 cargas (+) y 10 cargas (−): carga neta = +2 (catión divalente).
Resultado final: Carga +2 (catión).',2,6,'Nivel 6: Ión catión y anión','4. — El Átomo y sus Partículas Subatómicas','Q3-04-06',''),
('469a83f4-003f-4052-bab1-658c5b655d7e','quimica',3,'Modelos atómicos — Dalton y Thomson','¿Qué aportó Thomson respecto al átomo indiviso de Dalton?','Thomson descubrió el electrón (partícula subatómica negativa) y propuso un átomo divisible con cargas negativas incrustadas.
Resultado final: Descubrimiento del electrón y divisibilidad atómica.',2,1,'Nivel 1: Modelos atómicos — Dalton y Thomson','4. — El Átomo y sus Partículas Subatómicas','Q3-04-07',''),
('00d2f81a-35ae-4fcb-b37b-47b2b0b50113','quimica',3,'Modelos atómicos — Rutherford y Bohr','¿Qué introdujo Rutherford y qué añadió Bohr al modelo atómico?','Rutherford identificó un núcleo central pequeño, denso y positivo; Bohr propuso órbitas/niveles energéticos cuantizados para los electrones.
Resultado final: Rutherford: núcleo central; Bohr: niveles energéticos.',2,2,'Nivel 2: Modelos atómicos — Rutherford y Bohr','4. — El Átomo y sus Partículas Subatómicas','Q3-04-08',''),
('bc63f8da-c89d-41dc-baaa-67572cef9727','quimica',3,'Ubicación de las partículas en el átomo','¿Dónde se localizan protones, neutrones y electrones según el modelo nuclear?','Protones y neutrones están en el núcleo; los electrones se mueven en la corteza/nube electrónica alrededor.
Resultado final: Núcleo: protones y neutrones; Corteza: electrones.',2,3,'Nivel 3: Ubicación de las partículas en el átomo','4. — El Átomo y sus Partículas Subatómicas','Q3-04-09',''),
('a776be8e-52ad-4984-977e-5699558b7aa1','quimica',3,'Determinación del elemento químico','¿Qué magnitud subatómica define qué elemento químico es un átomo?','El número atómico Z, igual al número de protones en el núcleo.
Resultado final: El número de protones (Z).',2,4,'Nivel 4: Determinación del elemento químico','4. — El Átomo y sus Partículas Subatómicas','Q3-04-10',''),
('c8255827-0b6b-48ca-8387-4ddf5e251dda','quimica',3,'Períodos y grupos','¿Cómo se llaman las filas horizontales y las columnas verticales en la Tabla Periódica?','Filas horizontales: períodos; Columnas verticales: grupos o familias.
Resultado final: Filas: períodos; Columnas: grupos/familias.',2,1,'Nivel 1: Períodos y grupos','5. — Organización de la Tabla Periódica','Q3-05-01',''),
('1d2ad5ad-9c44-4864-afde-5a0ef384d8f2','quimica',4,'Concentración % v/v','Se mezclan 25 mL de alcohol en volumen total de disolución de 100 mL. Halla % v/v.','% v/v = (25 / 100) × 100% = 25% v/v.
Resultado final: 25% v/v.',3,5,'Nivel 5: Concentración % v/v','7. — El Mol, Leyes de los Gases y Disoluciones','Q4-07-05',''),
('f4e5de91-fe0d-4775-9c2a-a9a2304b5546','quimica',3,'Símbolos químicos comunes','Escribe los símbolos químicos de carbono, oxígeno, nitrógeno, sodio y cloro.','Carbono: C; Oxígeno: O; Nitrógeno: N; Sodio: Na; Cloro: Cl.
Resultado final: C, O, N, Na y Cl.',2,2,'Nivel 2: Símbolos químicos comunes','5. — Organización de la Tabla Periódica','Q3-05-02',''),
('ebaf6994-313f-40f9-9d2a-c61b97978ba9','quimica',3,'Clasificación en metales y no metales','Clasifica: cobre (Cu), azufre (S), aluminio (Al) y oxígeno (O).','Metales: cobre (Cu) y aluminio (Al); No metales: azufre (S) y oxígeno (O).
Resultado final: Metales: Cu, Al; No metales: S, O.',2,3,'Nivel 3: Clasificación en metales y no metales','5. — Organización de la Tabla Periódica','Q3-05-03',''),
('0de056f1-cd09-44f7-ae12-75bba8a7f621','quimica',3,'Propiedades físicas de metales','Menciona tres propiedades físicas características de la mayoría de los metales.','Buena conductividad eléctrica y térmica, brillo metálico, maleabilidad y ductilidad.
Resultado final: Conductividad, brillo, maleabilidad/ductilidad.',2,4,'Nivel 4: Propiedades físicas de metales','5. — Organización de la Tabla Periódica','Q3-05-04',''),
('54c1ecb1-3fe1-4ade-bb6c-f162f386b49f','quimica',3,'Metaloides','¿Qué característica intermedia presentan los metaloides?','Presentan propiedades intermedias entre metales y no metales (por ejemplo, conductividad eléctrica moderada/semiconductora).
Resultado final: Propiedades intermedias entre metales y no metales.',2,5,'Nivel 5: Metaloides','5. — Organización de la Tabla Periódica','Q3-05-05',''),
('c7fec27b-6ea3-48b8-b9cd-e52cc4ce7af8','quimica',3,'Gases nobles','¿Por qué los gases nobles (grupo 18) son poco reactivos en condiciones ordinarias?','Cuentan con su capa de valencia completa (estabilidad electrónica), requiriendo mucha energía para reaccionar.
Resultado final: Por tener su capa de valencia completa.',2,6,'Nivel 6: Gases nobles','5. — Organización de la Tabla Periódica','Q3-05-06',''),
('559d9703-d14e-40a8-955e-37fd5b2391b0','quimica',3,'Elementos representativos vs. transición','¿Dónde se ubican habitualmente los elementos de transición en la Tabla Periódica?','En la zona central de la tabla (grupos 3 al 12).
Resultado final: Zona central (grupos 3–12).',2,1,'Nivel 1: Elementos representativos vs. transición','5. — Organización de la Tabla Periódica','Q3-05-07',''),
('b4825529-6ac1-44b8-b3ca-152113d6e925','quimica',3,'Símbolos derivados de nombres latinos','Indica los símbolos de hierro, oro, plata y potasio.','Hierro: Fe; Oro: Au; Plata: Ag; Potasio: K.
Resultado final: Fe, Au, Ag y K.',2,2,'Nivel 2: Símbolos derivados de nombres latinos','5. — Organización de la Tabla Periódica','Q3-05-08',''),
('921e113d-fb8f-49a8-90e1-f4efc209f37e','quimica',3,'Orden en la Tabla Periódica moderna','¿Según qué magnitud se ordenan crecientemente los elementos en la Tabla Periódica moderna?','Según su número atómico Z creciente.
Resultado final: Número atómico Z creciente.',2,3,'Nivel 3: Orden en la Tabla Periódica moderna','5. — Organización de la Tabla Periódica','Q3-05-09',''),
('4d7ee1d4-afe0-49a2-94d2-bfb539653bf7','quimica',3,'Elementos del cuerpo humano','¿Qué papel cumplen elementos como carbono, hidrógeno, oxígeno y nitrógeno en los seres vivos?','Constituyen la base estructural de las biomoléculas esenciales (agua, carbohidratos, lípidos, proteínas y ácidos nucleicos).
Resultado final: Base de las biomoléculas y procesos vitales.',2,4,'Nivel 4: Elementos del cuerpo humano','5. — Organización de la Tabla Periódica','Q3-05-10',''),
('3a62c579-7e1f-40c1-a49c-6640371ad075','quimica',3,'Atomicidad en fórmulas químicas','Determina la atomicidad total (número de átomos por molécula/fórmula) de H2O y CO2.','H2O: 2 de H + 1 de O = 3 átomos.
CO2: 1 de C + 2 de O = 3 átomos.
Resultado final: H2O: 3 átomos; CO2: 3 átomos.',2,1,'Nivel 1: Atomicidad en fórmulas químicas','6. — Enlaces Químicos y Fórmulas Elementales','Q3-06-01',''),
('5d17db8f-5106-489a-b818-cac7d6f8b099','quimica',3,'Conteo de átomos en CH4','¿Cuántos átomos de carbono y de hidrógeno hay en una molécula de metano (CH4)?','Subíndice 1 en C (1 átomo de C) y subíndice 4 en H (4 átomos de H) → 5 átomos en total.
Resultado final: 1 de C y 4 de H (5 átomos en total).',2,2,'Nivel 2: Conteo de átomos en CH4','6. — Enlaces Químicos y Fórmulas Elementales','Q3-06-02',''),
('28fc1006-1f0d-40e7-b712-95953b3c2073','quimica',3,'Enlace iónico vs. enlace covalente','Distingue enlace iónico de enlace covalente a nivel introductorio.','Enlace iónico: transferencia de electrones (usualmente entre metal y no metal) formando iones de carga opuesta.
Enlace covalente: compartición de pares de electrones (frecuente entre no metales).
Resultado final: Iónico: transferencia de e−; Covalente: compartición de e−.',2,3,'Nivel 3: Enlace iónico vs. enlace covalente','6. — Enlaces Químicos y Fórmulas Elementales','Q3-06-03',''),
('c6e3afde-f280-4138-9ebd-b0f22521279e','quimica',3,'Electrones de valencia','¿Qué son los electrones de valencia?','Son los electrones ubicados en el nivel o capa más externa del átomo y participan en la formación de enlaces.
Resultado final: Electrones de la capa más externa.',2,4,'Nivel 4: Electrones de valencia','6. — Enlaces Químicos y Fórmulas Elementales','Q3-06-04',''),
('709f88d5-9c76-4327-bc9f-2aec345f00a9','quimica',3,'Tipo de enlace en NaCl','¿Qué tipo de enlace predomina en el cloruro de sodio (NaCl)?','Combina un metal (sodio, Na) con un no metal (cloro, Cl) mediante transferencia electrónica → enlace iónico.
Resultado final: Enlace iónico.',2,5,'Nivel 5: Tipo de enlace en NaCl','6. — Enlaces Químicos y Fórmulas Elementales','Q3-06-05',''),
('033eb01e-1b3a-4062-ad12-7dfc07ce5c02','quimica',3,'Tipo de enlace en H2O','¿Qué tipo de enlace une los átomos dentro de una molécula de agua (H2O)?','Une no metales (H y O) compartiendo pares de electrones → enlace covalente.
Resultado final: Enlace covalente.',2,6,'Nivel 6: Tipo de enlace en H2O','6. — Enlaces Químicos y Fórmulas Elementales','Q3-06-06',''),
('09508792-68e0-4cc0-94c0-41f93a82b00c','quimica',3,'Interpretación de subíndices y coeficientes','En 2 H2O, ¿cuántas moléculas de agua hay y cuántos átomos totales de H y O?','Coeficiente 2: 2 moléculas de H2O → 2 × 2 = 4 átomos de H y 2 × 1 = 2 átomos de O.
Resultado final: 2 moléculas; 4 H y 2 O.',2,1,'Nivel 1: Interpretación de subíndices y coeficientes','6. — Enlaces Químicos y Fórmulas Elementales','Q3-06-07',''),
('b29355bc-3d7c-42eb-bb98-3f5c03e5d550','quimica',3,'Estabilidad química','¿Por qué los átomos tienden a formar enlaces químicos?','Para alcanzar configuraciones electrónicas más estables (menor energía potencial).
Resultado final: Para alcanzar mayor estabilidad energética.',2,2,'Nivel 2: Estabilidad química','6. — Enlaces Químicos y Fórmulas Elementales','Q3-06-08',''),
('82fec11f-47b3-414f-8cba-0f2f43bced6a','quimica',3,'Fórmula mínima/empírica vs. molecular','¿Qué indica una fórmula química como CO2?','Indica los elementos presentes (carbono y oxígeno) y la proporción atómica 1:2 en la unidad.
Resultado final: Elementos C y O en proporción 1:2.',2,3,'Nivel 3: Fórmula mínima/empírica vs. molecular','6. — Enlaces Químicos y Fórmulas Elementales','Q3-06-09',''),
('dc64c4a2-7d2c-4691-b384-9f6c18fd84c3','quimica',3,'Conductividad de sal disuelta','¿Por qué el cloruro de sodio sólido no conduce bien la corriente eléctrica, pero disuelto en agua sí?','En sólido los iones están fijos en la red; disuelto en agua los iones quedan libres y móviles para transportar carga.
Resultado final: Por la movilidad de los iones en disolución.',2,4,'Nivel 4: Conductividad de sal disuelta','6. — Enlaces Químicos y Fórmulas Elementales','Q3-06-10',''),
('508a5d7e-0949-4887-923d-b761f8fb405b','quimica',3,'Balanceo por tanteo — formación de agua','Balancea por tanteo: H2 + O2 → H2O.','Para 2 O en productos colocamos 2 H2O → hay 4 H a la derecha, ponemos 2 H2 a la izquierda.
Resultado final: 2 H2 + O2 → 2 H2O.',3,1,'Nivel 1: Balanceo por tanteo — formación de agua','7. — Ecuaciones Químicas y Tipos de Reacciones','Q3-07-01',''),
('123be70e-cfed-4473-a53e-5ce1dde579be','quimica',3,'Balanceo por tanteo — combustión de metano','Balancea: CH4 + O2 → CO2 + H2O.','1 C → 1 CO2; 4 H → 2 H2O. Oxígenos a la derecha: 2 + 2 = 4 → 2 O2 a la izquierda.
Resultado final: CH4 + 2 O2 → CO2 + 2 H2O.',3,2,'Nivel 2: Balanceo por tanteo — combustión de metano','7. — Ecuaciones Químicas y Tipos de Reacciones','Q3-07-02',''),
('16f79aee-c2cd-496e-9dc7-98e1495fa762','quimica',3,'Reacción de síntesis o combinación','Clasifica: N2 + 3 H2 → 2 NH3.','Dos reactivos se combinan para formar un único producto: reacción de síntesis o combinación.
Resultado final: Síntesis / combinación.',3,3,'Nivel 3: Reacción de síntesis o combinación','7. — Ecuaciones Químicas y Tipos de Reacciones','Q3-07-03',''),
('3ec326c4-ed64-49e6-9018-1108808867cd','quimica',3,'Reactivos vs. productos','En A + B → C + D, ¿cuáles son los reactivos y cuáles los productos?','A y B están a la izquierda de la flecha (reactivos); C y D a la derecha (productos).
Resultado final: Reactivos: A y B; Productos: C y D.',3,5,'Nivel 5: Reactivos vs. productos','7. — Ecuaciones Químicas y Tipos de Reacciones','Q3-07-05',''),
('622d7f8e-e9d1-4cdc-aa2b-dd1d997c03d1','quimica',3,'Balanceo simple — Zn + HCl','Balancea: Zn + HCl → ZnCl2 + H2.','1 Zn a ambos lados; 2 Cl a la derecha → ponemos coeficiente 2 delante de HCl (queda 2 H y 2 Cl a la izquierda).
Resultado final: Zn + 2 HCl → ZnCl2 + H2.',3,6,'Nivel 6: Balanceo simple — Zn + HCl','7. — Ecuaciones Químicas y Tipos de Reacciones','Q3-07-06',''),
('fbe24f2f-ab69-461b-a6c0-a46799364e53','quimica',3,'Reacción de desplazamiento','Clasifica: Zn + 2 HCl → ZnCl2 + H2.','Un elemento (Zn) desplaza a otro (H) de un compuesto: desplazamiento simple.
Resultado final: Desplazamiento simple.',3,1,'Nivel 1: Reacción de desplazamiento','7. — Ecuaciones Químicas y Tipos de Reacciones','Q3-07-07',''),
('378ea8e8-3e49-4742-b121-35c7eaf6bde3','quimica',3,'Reacción de combustión','¿Qué caracteriza a una reacción de combustión completa de un hidrocarburo?','Reacción rápida con oxígeno (O2) que produce CO2 y H2O liberando calor.
Resultado final: Reacción con O2 formando CO2, H2O y calor.',3,2,'Nivel 2: Reacción de combustión','7. — Ecuaciones Químicas y Tipos de Reacciones','Q3-07-08',''),
('afd6bdb7-c4e8-49c3-87dc-8fc06221a858','quimica',3,'Balanceo — 2 Mg + O2','Verifica si está balanceada: 2 Mg + O2 → 2 MgO.','Izquierda: 2 Mg, 2 O; Derecha: 2 Mg, 2 O → está correctamente balanceada.
Resultado final: Sí está balanceada.',3,3,'Nivel 3: Balanceo — 2 Mg + O2','7. — Ecuaciones Químicas y Tipos de Reacciones','Q3-07-09',''),
('c7a85695-c07a-49fa-bb3a-682e77978f6b','quimica',3,'Soluto y solvente','En una disolución acuosa de 10 g de azúcar en 90 g de agua, identifica soluto y solvente.','Soluto (componente en menor proporción/disuelto): azúcar (10 g); Solvente (medio disolvente): agua
(90 g).
Resultado final: Soluto: azúcar; Solvente: agua.',3,1,'Nivel 1: Soluto y solvente','8. — Disoluciones y Concentración Básica','Q3-08-01',''),
('95a38c5f-e47e-40fa-b708-8fb3944e55ff','quimica',3,'Disolución diluida vs. concentrada','¿Qué significa que una disolución sea diluida frente a otra concentrada del mismo soluto?','La diluida contiene relativamente poca cantidad de soluto disuelto; la concentrada contiene mayor cantidad relativa de soluto.
Resultado final: Diluida: menor proporción de soluto; Concentrada: mayor.',3,5,'Nivel 5: Disolución diluida vs. concentrada','8. — Disoluciones y Concentración Básica','Q3-08-05','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('10de5ccb-1b1d-4d7f-ad5a-1481c594120e','quimica',3,'Disolución saturada','¿Cuándo se dice que una disolución está saturada a temperatura dada?','Cuando contiene la máxima cantidad de soluto que el disolvente puede disolver en equilibrio a esa temperatura.
Resultado final: Máxima cantidad disuelta en equilibrio a T dada.',3,6,'Nivel 6: Disolución saturada','8. — Disoluciones y Concentración Básica','Q3-08-06',''),
('72873c36-bc5d-4e87-a4fb-b445be7c2c07','quimica',3,'Disolución sobresaturada','¿Qué es una disolución sobresaturada?','Es un estado inestable que contiene más soluto disuelto del que correspondería a la saturación normal a esa temperatura.
Resultado final: Contiene más soluto que la saturación normal (inestable).',3,3,'Nivel 3: Disolución sobresaturada','8. — Disoluciones y Concentración Básica','Q3-08-09',''),
('9977b140-eefa-4294-a016-fb930b29818f','quimica',3,'Disolución acuosa','¿Qué caracteriza a una disolución acuosa?','Que el disolvente (solvente) es el agua.
Resultado final: Su disolvente es el agua.',3,4,'Nivel 4: Disolución acuosa','8. — Disoluciones y Concentración Básica','Q3-08-10',''),
('d9346134-36b3-4d93-b522-af3f012e92df','quimica',3,'Lectura de etiquetas y precaución','¿Por qué es importante leer las etiquetas de productos de limpieza y agroquímicos antes de usarlos?','Para identificar composición, riesgos (corrosión, toxicidad, inflamabilidad), ventilación requerida y primeros auxilios/precauciones.
Resultado final: Prevenir accidentes, intoxicaciones y mal uso.',3,1,'Nivel 1: Lectura de etiquetas y precaución','9. — Química Cotidiana, Salud y Ambiente','Q3-09-01',''),
('738e00c7-24f0-48c9-8a8b-c3291803619f','quimica',3,'Mezcla incompatible de limpiadores domésticos','¿Por qué no deben mezclarse improvisadamente productos de limpieza como cloro/hipoclorito con ácidos o amoníaco?','Pueden desencadenar reacciones químicas que liberan gases tóxicos o irritantes peligrosos para las vías respiratorias.
Resultado final: Pueden liberar gases tóxicos peligrosos.',3,2,'Nivel 2: Mezcla incompatible de limpiadores domésticos','9. — Química Cotidiana, Salud y Ambiente','Q3-09-02',''),
('6a70c467-e4fd-42f0-88fb-cd6d79e9da59','quimica',4,'Números cuánticos — principal (n) y azimutal (l)','Para un subnivel 3p, ¿cuáles son los valores de n y l?','Número principal n = 3; para subnivel p, número cuántico secundario/azimutal l = 1.
Resultado final: n = 3 y l = 1.',1,6,'Nivel 6: Números cuánticos — principal (n) y azimutal (l)','2. — Teoría Atómica y Estructura del Átomo','Q4-02-06',''),
('0a570716-3540-474d-9ba8-538233eed3d7','quimica',3,'Prevención de contaminación del agua','¿Qué medida básica ayuda a evitar la contaminación de cuerpos de agua con aceites usados?','No verter aceites por el desagüe; recolectarlos en envases cerrados para gestión o reciclaje adecuado.
Resultado final: Recolectar en envases y no verter al drenaje.',3,3,'Nivel 3: Prevención de contaminación del agua','9. — Química Cotidiana, Salud y Ambiente','Q3-09-03',''),
('cb1438ee-e64e-40ce-b762-244a76ae7ff4','quimica',3,'Masa de soluto a partir de % m/m','¿Cuántos gramos de soluto hay en 200 g de disolución al 10% m/m?','msoluto = 0,10 × 200 g = 20 g.
Resultado final: 20 g de soluto.',3,2,'Nivel 2: Masa de soluto a partir de % m/m','8. — Disoluciones y Concentración Básica','Q3-08-08','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/cb1438ee-e64e-40ce-b762-244a76ae7ff4.jpeg?v=1797279078151'),
('3d1b461c-e7e5-4578-a84e-c98046816ce8','quimica',3,'Porcentaje masa/volumen (% m/v)','Calcula % m/v = (gsoluto / mLdisolución) × 100% para 5 g de soluto en 100 mL de disolución.','% m/v = (5 / 100) × 100% = 5% m/v.
Resultado final: 5% m/v.',3,4,'Nivel 4: Porcentaje masa/volumen (% m/v)','8. — Disoluciones y Concentración Básica','Q3-08-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/3d1b461c-e7e5-4578-a84e-c98046816ce8.jpeg?v=1797292691832'),
('22d37a8e-1479-42f5-85a4-d517f8c774d3','quimica',3,'Manejo responsable de residuos','Explica la diferencia práctica entre reducir, reutilizar y reciclar residuos.','1. Reducir: generar menos residuo desde el origen; Reutilizar: dar nuevo uso al objeto; Reciclar: transformar materiales para nuevos productos.
Resultado final: Reducir origen, reutilizar objeto, reciclar material.',3,4,'Nivel 4: Manejo responsable de residuos','9. — Química Cotidiana, Salud y Ambiente','Q3-09-04',''),
('de26fff8-89dd-4b33-9a92-197c8930f393','quimica',3,'Contaminación del aire en combustión','¿Por qué la ventilación adecuada es clave al quemar combustibles en espacios cerrados?','Asegura suministro de oxígeno y dispersa gases de combustión (como monóxido de carbono y CO2), reduciendo riesgos a la salud.
Resultado final: Evita acumulación de gases tóxicos y asegura aire limpio.',3,5,'Nivel 5: Contaminación del aire en combustión','9. — Química Cotidiana, Salud y Ambiente','Q3-09-05',''),
('f5467cf6-2f86-4236-a8ff-015f7509e346','quimica',3,'Sustancias de uso agrícola y ambiental','¿Qué precaución ambiental se debe tener al aplicar fertilizantes o agroquímicos?','Aplicar dosis adecuadas y evitar escorrentías o arrastres hacia fuentes de agua superficial o subterránea.
Resultado final: Dosificar correctamente y proteger fuentes de agua.',3,6,'Nivel 6: Sustancias de uso agrícola y ambiental','9. — Química Cotidiana, Salud y Ambiente','Q3-09-06',''),
('19a4ba3b-52c4-4488-9cc9-07cfabbab32c','quimica',3,'Almacenamiento seguro en el hogar','¿Dónde deben guardarse las sustancias químicas domésticas respecto a alimentos y niños?','En envases originales etiquetados, cerrados, ventilados y fuera del alcance de niños y lejos de alimentos.
Resultado final: Etiquetados, cerrados, lejos de alimentos y niños.',3,1,'Nivel 1: Almacenamiento seguro en el hogar','9. — Química Cotidiana, Salud y Ambiente','Q3-09-07',''),
('15632d9c-20a3-416f-a98f-430046385a24','quimica',3,'Uso racional de recursos','Menciona una acción cotidiana que promueva el uso sostenible del agua y la energía.','Reparar fugas de agua, evitar desperdicios y apagar luces/equipos cuando no se usan.
Resultado final: Evitar fugas/desperdicio de agua y apagar equipos en desuso.',3,2,'Nivel 2: Uso racional de recursos','9. — Química Cotidiana, Salud y Ambiente','Q3-09-08',''),
('5a37e126-9dff-4e3f-859a-51fe28b4e281','quimica',3,'Protección personal básica','¿Qué elemento de protección básica se recomienda al manipular sustancias irritantes en práctica escolar?','Guantes adecuados, protección ocular (lentes) y bata/ropa protectora según la sustancia.
Resultado final: Guantes, lentes de seguridad y bata.',3,3,'Nivel 3: Protección personal básica','9. — Química Cotidiana, Salud y Ambiente','Q3-09-09',''),
('92193bfe-ab0c-42fd-b7d9-55ef0e28b9f7','quimica',3,'Vinculación salud-ambiente','¿Cómo se relaciona el cuidado ambiental con la salud humana?','Agua limpia, aire no contaminado y suelos sanos previenen enfermedades y sostienen el bienestar comunitario.
Resultado final: Un ambiente sano protege directamente la salud humana.',3,4,'Nivel 4: Vinculación salud-ambiente','9. — Química Cotidiana, Salud y Ambiente','Q3-09-10',''),
('501a6299-e4b8-4b22-a33d-65d827c15249','quimica',4,'Propiedades intensivas vs. extensivas','Clasifica en intensiva o extensiva: densidad, masa, punto de fusión y volumen.','Intensivas (no dependen de la cantidad de materia): densidad y punto de fusión.
Extensivas (dependen de la cantidad de materia): masa y volumen.
Resultado final: Intensivas: densidad, punto de fusión; Extensivas: masa, volumen.',1,1,'Nivel 1: Propiedades intensivas vs. extensivas','1. — Materia, Mezclas y Métodos de Separación','Q4-01-01',''),
('3be68804-7032-4520-b468-efc7e0f77369','quimica',4,'Propiedades físicas vs. químicas','Indica si solubilidad en agua y reactividad con ácidos son propiedades físicas o químicas.','Solubilidad: propiedad física (no cambia identidad química); Reactividad con ácidos: propiedad química
(implica reacción/transformación).
Resultado final: Solubilidad: física; Reactividad con ácidos: química.',1,2,'Nivel 2: Propiedades físicas vs. químicas','1. — Materia, Mezclas y Métodos de Separación','Q4-01-02',''),
('abfbcce5-fc4c-4ac5-b6bc-53d0e8cb6e58','quimica',4,'Separación de mezcla sólido-líquido disuelto','¿Qué método es adecuado para separar sal disuelta en agua conservando la sal o el agua?','Cristalización/evaporación obtiene la sal; destilación permite separar y condensar el agua.
Resultado final: Cristalización/evaporación o destilación.',1,3,'Nivel 3: Separación de mezcla sólido-líquido disuelto','1. — Materia, Mezclas y Métodos de Separación','Q4-01-03',''),
('8ba02f08-3dc3-4242-a5fe-1ba14ab7d851','quimica',4,'Cromatografía','¿En qué principio general se basa la separación por cromatografía?','En el reparto o afinidad diferencial de los componentes de una mezcla entre una fase móvil y una fase estacionaria.
Resultado final: Afinidad diferencial entre fase móvil y fase estacionaria.',1,4,'Nivel 4: Cromatografía','1. — Materia, Mezclas y Métodos de Separación','Q4-01-04',''),
('ce7baa6b-a72a-4595-b2c6-ece11fc7f890','quimica',4,'Densidad de mezcla o sólido','Un cilindro de 150 g tiene volumen 75 cm3. Halla su densidad en g/cm3.','ρ = 150 g / 75 cm3 = 2 g/cm3.
Resultado final: ρ = 2 g/cm3.',1,5,'Nivel 5: Densidad de mezcla o sólido','1. — Materia, Mezclas y Métodos de Separación','Q4-01-05',''),
('713514dd-2b77-4c0d-a224-0c6c20dd4335','quimica',4,'Sublimación y deposición','¿Qué cambio de fase ocurre de sólido directo a gas y de gas directo a sólido?','Sólido → gas: sublimación; Gas → sólido: deposición o sublimación inversa.
Resultado final: Sublimación y deposición/sublimación inversa.',1,6,'Nivel 6: Sublimación y deposición','1. — Materia, Mezclas y Métodos de Separación','Q4-01-06',''),
('4e15ecd7-3366-41f3-aa86-390140d2a01f','quimica',4,'Decantación líquido-líquido','¿Qué requisito principal deben cumplir dos líquidos para separarse por decantación sencilla?','Ser inmiscibles (formar fases separadas) y tener densidades distintas.
Resultado final: Ser inmiscibles y de distinta densidad.',1,1,'Nivel 1: Decantación líquido-líquido','1. — Materia, Mezclas y Métodos de Separación','Q4-01-07',''),
('2b6276e8-066e-4c4f-8060-30741fc59e23','quimica',4,'Sustancia pura vs. disolución','¿Por qué el etanol puro tiene punto de ebullición fijo a 1 atm y una mezcla etanol-agua no?','Una sustancia pura tiene composición fija; en una mezcla líquida la composición y presión de vapor varían durante la ebullición.
Resultado final: Por composición fija en sustancia pura frente a mezcla.',1,2,'Nivel 2: Sustancia pura vs. disolución','1. — Materia, Mezclas y Métodos de Separación','Q4-01-08',''),
('04f81767-c553-4b8e-bbba-b71d6f767018','quimica',4,'Filtración','¿Qué se denomina filtrado y qué se denomina residuo en una filtración?','Filtrado es el líquido que atraviesa el medio filtrante; residuo es el sólido retenido en el filtro.
Resultado final: Filtrado: líquido que pasa; Residuo: sólido retenido.',1,3,'Nivel 3: Filtración','1. — Materia, Mezclas y Métodos de Separación','Q4-01-09',''),
('b9024a97-888a-4a6c-8522-160f6659f2e2','quimica',4,'Conservación de masa en procesos físicos','Al disolver 20 g de azúcar en 180 g de agua sin pérdida, ¿cuál es la masa total?','mtotal = 20 g + 180 g = 200 g.
Resultado final: 200 g. Primer Momento: Unidad 2 — Teoría Atómica y Estructura del Átomo',1,4,'Nivel 4: Conservación de masa en procesos físicos','1. — Materia, Mezclas y Métodos de Separación','Q4-01-10',''),
('9e3f3d75-0c48-4dba-9ee2-beeccd2b003d','quimica',4,'Partículas en isótopo con notación 136C','Para un átomo neutro de 136C, halla protones, neutrones y electrones.','Z = 6 → 6 protones y (neutro) 6 electrones.
A = 13 → neutrones = 13 − 6 = 7.
Resultado final: 6 p+, 7 n0, 6 e−.',1,1,'Nivel 1: Partículas en isótopo con notación 136C','2. — Teoría Atómica y Estructura del Átomo','Q4-02-01',''),
('80e9af2d-fe0c-4bc8-93d3-003d75686f39','quimica',4,'Isótopos, isóbaros e isótonos','Define brevemente isótopos, isóbaros e isótonos.','Isótopos: igual Z, distinto A; Isóbaros: igual A, distinto Z; Isótonos: igual número de neutrones N.
Resultado final: Isótopos: igual Z; Isóbaros: igual A; Isótonos: igual N.',1,2,'Nivel 2: Isótopos, isóbaros e isótonos','2. — Teoría Atómica y Estructura del Átomo','Q4-02-02',''),
('a37bc15c-b73c-4a5c-a655-3e7aaf908d7c','quimica',4,'Masa atómica promedio ponderada','Un elemento tiene dos isótopos: 10 u (50%) y 12 u (50%). Halla la masa atómica promedio.','Aprom = (0,50 × 10) + (0,50 × 12) = 5 + 6 = 11 u.
Resultado final: 11 u.',1,3,'Nivel 3: Masa atómica promedio ponderada','2. — Teoría Atómica y Estructura del Átomo','Q4-02-03',''),
('554d3311-2c22-49ef-a949-e607cfa9f98f','quimica',4,'Configuración electrónica básica (Z = 8, oxígeno)','Escribe la configuración electrónica del átomo neutro de oxígeno (Z = 8).','Llenamos orbitales por Aufbau: 1s2 2s2 2p4 (2 + 2 + 4 = 8 electrones).
Resultado final: 1s2 2s2 2p4.',1,4,'Nivel 4: Configuración electrónica básica (Z = 8, oxígeno)','2. — Teoría Atómica y Estructura del Átomo','Q4-02-04',''),
('e12c9b3d-8284-4dca-bad8-d7d1fdefe405','quimica',4,'Configuración electrónica de sodio (Z = 11)','Escribe la configuración electrónica de Na (Z = 11) y su electrón de valencia.','Configuración: 1s2 2s2 2p6 3s1; nivel más externo n = 3 tiene 1 electrón de valencia.
Resultado final: 1s2 2s2 2p6 3s1 (1 e− de valencia).',1,5,'Nivel 5: Configuración electrónica de sodio (Z = 11)','2. — Teoría Atómica y Estructura del Átomo','Q4-02-05',''),
('8b707f41-7cf8-41fc-9a6a-bfa056404b20','quimica',4,'Óxido ácido (anhídrido)','Nombra SO3 en nomenclatura sistemática.','Tres oxígenos y un azufre → trióxido de azufre.
Resultado final: Trióxido de azufre.',2,3,'Nivel 3: Óxido ácido (anhídrido)','5. — Estados de Oxidación y Compuestos','Q4-05-03',''),
('699a1a7b-0191-4f4a-b32b-1c57893402cd','quimica',4,'Principio de exclusión de Pauli','¿Cuántos electrones como máximo pueden ocupar un mismo orbital atómico?','Como máximo 2 electrones con espines opuestos (ms = +1/2 y −1/2).
Resultado final: Máximo 2 electrones de espín opuesto.',1,1,'Nivel 1: Principio de exclusión de Pauli','2. — Teoría Atómica y Estructura del Átomo','Q4-02-07',''),
('0c254ecb-5a2e-4b0a-b840-bb70a12d1b80','quimica',4,'Regla de Hund','¿Cómo se distribuyen los electrones en orbitales degenerados de igual energía (como los tres orbitales 2p)?','Ocupan primero por separado con espines paralelos antes de aparearse en el mismo orbital.
Resultado final: Desapareados con espines paralelos primero.',1,2,'Nivel 2: Regla de Hund','2. — Teoría Atómica y Estructura del Átomo','Q4-02-08',''),
('3b1575f6-b813-4e0a-b3ea-b62e6e812378','quimica',4,'Número cuántico magnético (ml)','Si l = 1, ¿qué valores enteros puede tomar ml?','Desde −l hasta +l: ml = −1, 0, +1 (3 orientaciones/orbitales).
Resultado final: −1, 0, +1.',1,3,'Nivel 3: Número cuántico magnético (ml)','2. — Teoría Atómica y Estructura del Átomo','Q4-02-09',''),
('4b00c4ae-3bb2-4451-b973-05b8bf808688','quimica',4,'Ión con carga −1','Un átomo con Z = 17 gana 1 electrón. ¿Cuántos protones y electrones tiene el anión Cl−?','Protones = 17; electrones = 17 + 1 = 18.
Resultado final: 17 protones y 18 electrones. Primer Momento: Unidad 3 — Tabla Periódica y Propiedades Periódicas',1,4,'Nivel 4: Ión con carga −1','2. — Teoría Atómica y Estructura del Átomo','Q4-02-10',''),
('127de411-007f-4d47-8c3d-a22ea0dc58ef','quimica',4,'Período y grupo por configuración','Para 1s2 2s2 2p2 (carbono, Z = 6), identifica período y grupo representativo.','Mayor nivel n = 2 → período 2; electrones de valencia 2 + 4 = 6 → grupo 14 (IVA).
Resultado final: Período 2, grupo 14 (IVA).',1,1,'Nivel 1: Período y grupo por configuración','3. — Tabla Periódica y Propiedades Periódicas','Q4-03-01',''),
('0681ea0a-2034-4ad1-9e81-097d6013b3b3','quimica',4,'Bloques s, p, d y f','¿A qué bloque de la Tabla Periódica pertenecen los elementos cuya configuración termina en ns1– 2?','Al bloque s (metales alcalinos y alcalinotérreos, más helio).
Resultado final: Bloque s.',1,2,'Nivel 2: Bloques s, p, d y f','3. — Tabla Periódica y Propiedades Periódicas','Q4-03-02',''),
('e5689c57-3028-4dec-8fc9-b174ea04ab16','quimica',4,'Tendencia del radio atómico','En un mismo grupo de la Tabla Periódica, ¿cómo varía el radio atómico al descender?','Aumenta al bajar en el grupo porque se añaden capas/niveles electrónicos principales.
Resultado final: Aumenta al descender en un grupo.',1,3,'Nivel 3: Tendencia del radio atómico','3. — Tabla Periódica y Propiedades Periódicas','Q4-03-03',''),
('12d18f0f-3c1b-4efc-ad4d-da08e4d2527a','quimica',4,'Electronegatividad','¿Qué mide la electronegatividad de un átomo en un enlace?','La capacidad relativa de un átomo en una molécula para atraer hacia sí los electrones de enlace.
Resultado final: Tendencia a atraer electrones de enlace.',1,4,'Nivel 4: Electronegatividad','3. — Tabla Periódica y Propiedades Periódicas','Q4-03-04',''),
('b8caf48b-79ca-411f-8abb-44750958a74d','quimica',4,'Tendencia de electronegatividad en período','En un período (de izquierda a derecha), ¿cómo suele variar la electronegatividad?','Tiende a aumentar de izquierda a derecha (hasta los halógenos; gases nobles suelen omitirse o tener valores particulares).
Resultado final: Tiende a aumentar de izquierda a derecha.',1,5,'Nivel 5: Tendencia de electronegatividad en período','3. — Tabla Periódica y Propiedades Periódicas','Q4-03-05',''),
('9501e984-77eb-4a82-a3ca-0ec2c17c098b','quimica',4,'Energía de ionización','¿Qué es la primera energía de ionización?','La energía mínima necesaria para remover un electrón de un átomo gaseoso en su estado fundamental.
Resultado final: Energía para quitar un e− a un átomo gaseoso.',1,6,'Nivel 6: Energía de ionización','3. — Tabla Periódica y Propiedades Periódicas','Q4-03-06',''),
('5bb2e614-890f-4b67-9f0c-72e7f15ff9d4','quimica',4,'Carácter metálico','¿Dónde predominan los elementos de mayor carácter metálico en la Tabla Periódica?','Hacia la parte inferior izquierda de la Tabla Periódica.
Resultado final: Hacia abajo y a la izquierda.',1,1,'Nivel 1: Carácter metálico','3. — Tabla Periódica y Propiedades Periódicas','Q4-03-07',''),
('3a3e2aa5-85de-4f2a-8fa6-1420e5368524','quimica',4,'Afinidad electrónica','¿A qué refiere la afinidad electrónica de un átomo?','Al cambio energético asociado cuando un átomo neutro en fase gaseosa captura un electrón para formar un anión.
Resultado final: Cambio de energía al ganar un e− en fase gaseosa.',1,2,'Nivel 2: Afinidad electrónica','3. — Tabla Periódica y Propiedades Periódicas','Q4-03-08',''),
('fd54ab38-25c3-475a-8137-524992205e6b','quimica',4,'Comparación de radio en un período','Entre Na (Z = 11) y Cl (Z = 17) en el período 3, ¿cuál tiene menor radio atómico?','Al avanzar de izquierda a derecha en el mismo período, la carga nuclear efectiva atrae con más fuerza los electrones → Cl tiene menor radio.
Resultado final: El cloro (Cl).',1,3,'Nivel 3: Comparación de radio en un período','3. — Tabla Periódica y Propiedades Periódicas','Q4-03-09',''),
('62e792b9-e5b1-4927-9b67-434d91e4e37e','quimica',4,'Peróxidos','¿Cuál es el estado de oxidación del oxígeno en el peróxido de hidrógeno (H2O2)?','Con H a +1: 2(+1) + 2·E.O.(O) = 0 → 2·E.O.(O) = −2 → E.O.(O) = −1.
Resultado final: −1.',2,4,'Nivel 4: Peróxidos','5. — Estados de Oxidación y Compuestos','Q4-05-04',''),
('0fc24f58-d7b3-436f-9cf3-f55ea7359eab','quimica',4,'Halógenos y alcalinos','¿A qué grupos pertenecen los metales alcalinos y los halógenos respectivamente?','Alcalinos: grupo 1 (IA, excluyendo H); Halógenos: grupo 17 (VIIA).
Resultado final: Alcalinos: grupo 1; Halógenos: grupo 17. Segundo Momento: Unidad 4 — Enlace Químico y Fuerzas Intermoleculares',1,4,'Nivel 4: Halógenos y alcalinos','3. — Tabla Periódica y Propiedades Periódicas','Q4-03-10',''),
('e00d95ad-288b-40ab-bfa0-5df54c682def','quimica',4,'Regla del octeto','¿En qué consiste la regla del octeto en enlaces químicos?','En la tendencia de muchos átomos del bloque principal a completar 8 electrones en su capa de valencia al enlazarse.
Resultado final: Tendencia a completar 8 e− de valencia.',2,1,'Nivel 1: Regla del octeto','4. — Enlace Químico y Fuerzas','Q4-04-01',''),
('2adf448c-c66e-4b0f-bcf0-6ab7dd1e94a6','quimica',4,'Estructuras de Lewis — oxígeno (grupo 16)','¿Cuántos puntos de valencia tiene el símbolo de Lewis de un átomo neutro de oxígeno (grupo 16)?','Un átomo neutro del grupo 16 tiene 6 electrones de valencia → 6 puntos alrededor de O.
Resultado final: 6 electrones (puntos) de valencia.',2,2,'Nivel 2: Estructuras de Lewis — oxígeno (grupo 16)','4. — Enlace Químico y Fuerzas','Q4-04-02',''),
('42109be9-2b38-4fca-a023-70c8b553556a','quimica',4,'Enlace covalente polar vs. apolar','Distingue enlace covalente polar de apolar.','Apolar: compartición equitativa de electrones (ej. Cl2); Polar: compartición desigual por diferencia de electronegatividad (ej. HCl).
Resultado final: Apolar: compartición simétrica; Polar: desigual.',2,3,'Nivel 3: Enlace covalente polar vs. apolar','4. — Enlace Químico y Fuerzas','Q4-04-03','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('e2707ab5-8ff6-4edb-a28a-acd58ba94527','quimica',4,'Nomenclatura de Stock','Nombra FeCl3 según la nomenclatura de Stock.','Cl tiene −1 → 3 Cl dan −3 → Fe tiene +3 → cloruro de hierro(III).
Resultado final: Cloruro de hierro(III).',2,3,'Nivel 3: Nomenclatura de Stock','5. — Estados de Oxidación y Compuestos','Q4-05-09',''),
('dc88fb96-1d6f-479d-8dd3-71df65225893','quimica',4,'Enlace covalente coordinado o dativo','¿Qué caracteriza a un enlace covalente coordinado (dativo)?','Ambos electrones del par compartido provienen del mismo átomo donador.
Resultado final: Par compartido aportado por un solo átomo.',2,4,'Nivel 4: Enlace covalente coordinado o dativo','4. — Enlace Químico y Fuerzas','Q4-04-04',''),
('25ce6002-3990-43f9-8d51-49b99ccd5488','quimica',4,'Enlace metálico','¿Qué modelo describe típicamente el enlace metálico?','Cationes metálicos ordenados inmersos en una "nube" o "mar" de electrones deslocalizados móviles.
Resultado final: Cationes en mar de electrones deslocalizados.',2,5,'Nivel 5: Enlace metálico','4. — Enlace Químico y Fuerzas','Q4-04-05',''),
('32405e22-da96-4108-a81b-2c327fb49926','quimica',4,'Puentes de hidrógeno','¿Entre qué tipos de átomos se forman típicamente los enlaces/puentes de hidrógeno intermoleculares?','Cuando un hidrógeno unido covalentemente a un átomo muy electronegativo y pequeño (F, O o N) interactúa con un par solitario de F, O o N.
Resultado final: H unido a F, O o N interactuando con F, O o N.',2,6,'Nivel 6: Puentes de hidrógeno','4. — Enlace Químico y Fuerzas','Q4-04-06',''),
('859b1222-8439-49ac-a6c3-d47a4066798e','quimica',4,'Fuerzas de London','¿Qué fuerza intermolecular está presente en todas las moléculas, incluidas las apolares?','Las fuerzas de dispersión de London (dipolos instantáneos inducidos).
Resultado final: Fuerzas de dispersión de London.',2,1,'Nivel 1: Fuerzas de London','4. — Enlace Químico y Fuerzas','Q4-04-07',''),
('9d30a616-b3f8-4d14-93ef-ef71371750bc','quimica',4,'Geometría molecular básica','¿Qué geometría molecular básica tiene una molécula tipo AB2 lineal sin pares libres en A (ej. CO2)?','Dos dominios de enlace opuestos se repelen a 180° → geometría lineal.
Resultado final: Lineal (ángulo de 180°).',2,2,'Nivel 2: Geometría molecular básica','4. — Enlace Químico y Fuerzas','Q4-04-08',''),
('21d7a535-5a83-4ca7-959f-a7a86d696b24','quimica',4,'Polaridad molecular','¿Puede una molécula con enlaces polares ser apolar en conjunto?','Sí, si su geometría simétrica hace que los momentos dipolares de enlace se cancelen vectorialmente
(ej. CO2).
Resultado final: Sí, por simetría geométrica que cancela dipolos.',2,3,'Nivel 3: Polaridad molecular','4. — Enlace Químico y Fuerzas','Q4-04-09',''),
('fcd38d27-b1bb-4c03-9873-6b7542fadd97','quimica',4,'Efecto de puentes de hidrógeno en ebullición','¿Por qué el agua (H2O) tiene punto de ebullición relativamente alto frente a moléculas de masa similar sin puentes de H?','Porque requiere energía adicional para vencer la red de puentes de hidrógeno entre moléculas de agua.
Resultado final: Por la energía extra necesaria para romper puentes de H. Segundo Momento: Unidad 5 — Estados de Oxidación y Compuestos Binarios',2,4,'Nivel 4: Efecto de puentes de hidrógeno en ebullición','4. — Enlace Químico y Fuerzas','Q4-04-10',''),
('37e2e29b-dd15-4592-a9f1-2551702795cd','quimica',4,'Estado de oxidación en óxido simple','Determina el estado de oxidación de Ca y O en CaO (O suele tener −2).','Compuesto neutro: E.O.(Ca) + (−2) = 0 → E.O.(Ca) = +2.
Resultado final: Ca: +2; O: −2.',2,1,'Nivel 1: Estado de oxidación en óxido simple','5. — Estados de Oxidación y Compuestos','Q4-05-01',''),
('64068f46-40bf-40a0-ac24-697976ed8e73','quimica',4,'Nomenclatura de óxido básico','Nombra Na2O en nomenclatura sistemática (IUPAC) y tradicional.','Sistemática: monóxido de disodio; Tradicional: óxido sódico.
Resultado final: Monóxido de disodio / óxido sódico.',2,2,'Nivel 2: Nomenclatura de óxido básico','5. — Estados de Oxidación y Compuestos','Q4-05-02',''),
('8d91feea-d711-48b9-8ca6-776e52dab64f','quimica',4,'Hidruro metálico','En el hidruro de sodio (NaH), ¿qué estado de oxidación tiene el hidrógeno?','El sodio es más electropositivo (+1) → E.O.(H) = −1.
Resultado final: −1.',2,5,'Nivel 5: Hidruro metálico','5. — Estados de Oxidación y Compuestos','Q4-05-05',''),
('b60c7eba-b94a-494a-b5b7-2c69e41f1f07','quimica',4,'Sal binaria','Formula y nombra el compuesto formado por Mg2+ y Cl−.','Para neutralidad: 1 Mg2+ con 2 Cl− → MgCl2 (cloruro de magnesio).
Resultado final: MgCl2 (cloruro de magnesio).',2,6,'Nivel 6: Sal binaria','5. — Estados de Oxidación y Compuestos','Q4-05-06',''),
('531ccda3-55c4-40d8-9c52-24f835042f54','quimica',4,'Estado de oxidación de un elemento libre','¿Cuál es el estado de oxidación de un átomo en una sustancia elemental libre como O2 o Fe?','Por regla general, todo elemento en estado libre sin combinar tiene estado de oxidación 0.
Resultado final: 0.',2,1,'Nivel 1: Estado de oxidación de un elemento libre','5. — Estados de Oxidación y Compuestos','Q4-05-07',''),
('f5a15930-7014-4e44-9140-2c10252db1c0','quimica',4,'Suma de estados de oxidación en compuesto neutro','Halla el estado de oxidación del azufre en SO2 (O = −2).','E.O.(S) + 2(−2) = 0 → E.O.(S) − 4 = 0 → E.O.(S) = +4.
Resultado final: +4.',2,2,'Nivel 2: Suma de estados de oxidación en compuesto neutro','5. — Estados de Oxidación y Compuestos','Q4-05-08',''),
('c9857bb8-0c7e-49db-a20d-97a5777d418b','quimica',4,'Hidruro no metálico ácido en disolución','Nombra HCl en disolución acuosa.','Como hidrácido en disolución acuosa se nombra ácido clorhídrico.
Resultado final: Ácido clorhídrico. Segundo Momento: Unidad 6 — Compuestos Ternarios y Cuaternarios',2,4,'Nivel 4: Hidruro no metálico ácido en disolución','5. — Estados de Oxidación y Compuestos','Q4-05-10',''),
('96607db6-a5e3-47a2-9101-07629acc4d20','quimica',4,'Hidróxidos (bases)','Formula y nombra el hidróxido formado por Na+ y OH−, y el de Ca2+ con OH−.','Con Na+: NaOH (hidróxido de sodio); con Ca2+: Ca(OH)2 (hidróxido de calcio).
Resultado final: NaOH y Ca(OH)2.',2,1,'Nivel 1: Hidróxidos (bases)','6. — Compuestos Ternarios y Cuaternarios','Q4-06-01',''),
('cce3f199-13a7-4f29-817a-a6b173a5efa3','quimica',4,'Oxoácidos','Halla el estado de oxidación del azufre en H2SO4 (H = +1, O = −2).','2(+1) + E.O.(S) + 4(−2) = 0 → 2 + E.O.(S) − 8 = 0 → E.O.(S) = +6.
Resultado final: +6 (ácido sulfúrico).',2,2,'Nivel 2: Oxoácidos','6. — Compuestos Ternarios y Cuaternarios','Q4-06-02',''),
('16153ebc-ac9c-4e24-b0e6-8f7a646fa3c6','quimica',4,'Oxoanión / radical oxácido','¿Qué carga tiene el ion nitrato (NO3−) y cómo se relaciona con HNO3?','Proviene de perder un protón H+ del ácido nítrico (HNO3), quedando con carga −1 (NO3−).
Resultado final: Carga −1 (NO3−).',2,3,'Nivel 3: Oxoanión / radical oxácido','6. — Compuestos Ternarios y Cuaternarios','Q4-06-03',''),
('8c11fbd0-8cdb-4918-954e-4e5dae0962d1','quimica',4,'Oxisal neutra','Formula la oxisal neutra formada por Ca2+ y el ion sulfato (SO42−).','+2 y −2 se compensan en relación 1:1 → CaSO4 (sulfato de calcio).
Resultado final: CaSO4 (sulfato de calcio).',2,4,'Nivel 4: Oxisal neutra','6. — Compuestos Ternarios y Cuaternarios','Q4-06-04',''),
('955b375a-27e7-429b-b3b2-1b91609db515','quimica',4,'Oxisal con distintos subíndices','Formula el nitrato de sodio a partir de Na+ y NO3−.','+1 y −1 en proporción 1:1 → NaNO3.
Resultado final: NaNO3.',2,5,'Nivel 5: Oxisal con distintos subíndices','6. — Compuestos Ternarios y Cuaternarios','Q4-06-05',''),
('2072de57-307e-4c65-be9d-06d870229167','quimica',4,'Sales hidratadas','¿Qué representa la notación CuSO4·5H2O?','Una sal hidratada (pentahidrato de sulfato de cobre(II)) con 5 moléculas de agua asociadas por fórmula unidad de CuSO4.
Resultado final: Sulfato de cobre(II) pentahidratado (5 H2O).',2,6,'Nivel 6: Sales hidratadas','6. — Compuestos Ternarios y Cuaternarios','Q4-06-06',''),
('e0a1354f-1a43-4c3b-86e4-8b78b1a572a1','quimica',4,'Terminaciones en oxoácidos y oxisales','¿En qué anión se transforma un ácido terminado en "-ico" al formar una sal neutra?','La terminación "-ico" del ácido pasa a "-ato" en la sal (ej. ácido sulfúrico → sulfato).
Resultado final: Terminación "-ato".',2,1,'Nivel 1: Terminaciones en oxoácidos y oxisales','6. — Compuestos Ternarios y Cuaternarios','Q4-06-07',''),
('1629e1f4-57e4-4a8d-b61e-412f2d7b8207','quimica',4,'Terminación "-oso" a "-ito"','¿En qué se transforma un ácido terminado en "-oso" al formar una sal?','La terminación "-oso" pasa a "-ito" (ej. ácido nitroso → nitrito).
Resultado final: Terminación "-ito".',2,2,'Nivel 2: Terminación "-oso" a "-ito"','6. — Compuestos Ternarios y Cuaternarios','Q4-06-08',''),
('9dcbd077-4b7f-4c65-bf82-1ad1ebf4026c','quimica',4,'Sal ácida (noción)','¿Qué caracteriza a una sal ácida como NaHCO3 (hidrogenocarbonato de sodio)?','Conserva al menos un átomo de hidrógeno reemplazable procedente del ácido poliprótico (H2CO3).
Resultado final: Conserva hidrógeno(s) ionizable(s) del ácido.',2,3,'Nivel 3: Sal ácida (noción)','6. — Compuestos Ternarios y Cuaternarios','Q4-06-09',''),
('ad7b52b2-49b3-4657-bdbb-f8ec1f52a5a5','quimica',4,'Identificación de grupo funcional hidróxido','¿Qué grupo caracteriza a los hidróxidos inorgánicos?','El grupo hidroxilo (OH−) unido a un catión metálico o amonio.
Resultado final: Grupo hidroxilo (OH−). Tercer Momento: Unidad 7 — El Mol, Leyes de los Gases y Disoluciones',2,4,'Nivel 4: Identificación de grupo funcional hidróxido','6. — Compuestos Ternarios y Cuaternarios','Q4-06-10',''),
('f49232b9-da6d-4645-8de4-135444ff9d67','quimica',4,'Moles a partir de masa y masa molar (n = m / M)','Calcula los moles en 36 g de agua (M(H2O) = 18 g/mol).','n = 36 g / 18 g/mol = 2 mol.
Resultado final: n = 2 mol.',3,1,'Nivel 1: Moles a partir de masa y masa molar (n = m / M)','7. — El Mol, Leyes de los Gases y Disoluciones','Q4-07-01',''),
('5d5e1963-ece3-4c9f-a187-8170650b2a32','quimica',4,'Número de partículas con Avogadro','¿Cuántas moléculas hay en 0,5 mol de sustancia (NA ≈ 6,022 × 1023 mol−1)?','N = 0,5 × (6,022 × 1023) = 3,011 × 1023 moléculas.
Resultado final: 3,011 × 1023 moléculas.',3,2,'Nivel 2: Número de partículas con Avogadro','7. — El Mol, Leyes de los Gases y Disoluciones','Q4-07-02',''),
('c3fb9228-41ab-46a4-818a-92a42d0f9044','quimica',4,'Molaridad de una disolución (M = nsoluto / VL)','Se disuelven 2 mol de soluto en 0,5 L de disolución. Halla la molaridad M.','M = 2 mol / 0,5 L = 4 mol/L (4 M).
Resultado final: M = 4 mol/L (4 M).',3,3,'Nivel 3: Molaridad de una disolución (M = nsoluto / VL)','7. — El Mol, Leyes de los Gases y Disoluciones','Q4-07-03',''),
('fc49767e-d35c-4d78-9512-46fda593cd05','quimica',4,'Concentración % m/v','Calcula % m/v para 12 g de soluto en 200 mL de disolución.','% m/v = (12 / 200) × 100% = 6% m/v.
Resultado final: 6% m/v.',3,4,'Nivel 4: Concentración % m/v','7. — El Mol, Leyes de los Gases y Disoluciones','Q4-07-04',''),
('9a15eeae-6caf-4e15-ba4b-1c73fa164287','quimica',4,'Ley combinada de los gases (P1V1/T1 = P2V2/T2)','A T constante, P1 = 2 atm y V1 = 6 L pasan a P2 = 3 atm. Halla V2.','2 × 6 = 3 × V2 → 12 = 3V2 → V2 = 4 L.
Resultado final: V2 = 4 L.',3,6,'Nivel 6: Ley combinada de los gases (P1V1/T1 = P2V2/T2)','7. — El Mol, Leyes de los Gases y Disoluciones','Q4-07-06',''),
('6d6cdfc5-9526-4825-81ab-4825277a2a1d','quimica',4,'Ecuación de gas ideal (PV = nRT)','Con n = 1 mol, R = 0,082 L·atm/(mol·K) y T = 300 K en V = 24,6 L, halla P.','P = (1 × 0,082 × 300) / 24,6 = 24,6 / 24,6 = 1 atm.
Resultado final: P = 1 atm.',3,1,'Nivel 1: Ecuación de gas ideal (PV = nRT)','7. — El Mol, Leyes de los Gases y Disoluciones','Q4-07-07',''),
('7e43b79f-9a68-4015-a2b4-26f95091b42b','quimica',4,'Composición porcentual en masa','Si en 50 g de compuesto hay 10 g de carbono, halla el porcentaje en masa de carbono.','% C = (10 / 50) × 100% = 20%.
Resultado final: 20% de C.',3,2,'Nivel 2: Composición porcentual en masa','7. — El Mol, Leyes de los Gases y Disoluciones','Q4-07-08',''),
('3cab1284-8a06-4f71-89f9-ad03f89ca1ba','quimica',4,'Fórmula empírica vs. molecular','Si la fórmula empírica es CH2 y la masa molar es 28 g/mol (CH2 = 14 g/mol), halla factor multiplicador.','n = 28 / 14 = 2 → fórmula molecular C2H4.
Resultado final: Factor 2; fórmula C2H4.',3,3,'Nivel 3: Fórmula empírica vs. molecular','7. — El Mol, Leyes de los Gases y Disoluciones','Q4-07-09',''),
('a80ab38e-e5f6-47d5-98dc-f7d42e217c90','quimica',4,'Condiciones normales (CNPT)','¿A qué valores de presión y temperatura se refieren habitualmente las condiciones normales (CNPT)?','Presión de 1 atm (o 1 bar según convenio) y temperatura de 0 °C (273,15 K).
Resultado final: 1 atm y 0 °C (273,15 K). Tercer Momento: Unidad 8 — Reacciones Químicas y Balanceo',3,4,'Nivel 4: Condiciones normales (CNPT)','7. — El Mol, Leyes de los Gases y Disoluciones','Q4-07-10',''),
('aa2a17ea-a9a0-42b5-8d63-3ba509fe97e8','quimica',4,'Reacción de neutralización ácido-base','Completa/clasifica: HCl + NaOH → NaCl + H2O.','Un ácido (HCl) y una base (NaOH) reaccionan formando sal (NaCl) y agua (H2O) → neutralización / doble desplazamiento.
Resultado final: Neutralización / doble desplazamiento.',3,1,'Nivel 1: Reacción de neutralización ácido-base','8. — Reacciones Químicas y Balanceo','Q4-08-01',''),
('bca5ba0e-358d-4d6b-b4ba-2f93720cb23c','quimica',4,'Balanceo por tanteo — propano','Balancea: C3H8 + O2 → CO2 + H2O.','3 C → 3 CO2; 8 H → 4 H2O.
Oxígenos a la derecha: 3(2) + 4(1) = 10 → 5 O2 a la izquierda.
Resultado final: C3H8 + 5 O2 → 3 CO2 + 4 H2O.',3,2,'Nivel 2: Balanceo por tanteo — propano','8. — Reacciones Químicas y Balanceo','Q4-08-02',''),
('975891ed-d579-4a01-99bd-5968f24359ac','quimica',4,'Balanceo por tanteo — aluminio y oxígeno','Balancea: Al + O2 → Al2O3.','Mínimo común múltiplo de oxígenos (2 y 3) es 6: 3 O2 y 2 Al2O3.
Quedan 4 Al a la derecha → 4 Al a la izquierda.
Resultado final: 4 Al + 3 O2 → 2 Al2O3.',3,3,'Nivel 3: Balanceo por tanteo — aluminio y oxígeno','8. — Reacciones Químicas y Balanceo','Q4-08-03',''),
('0c98f268-f589-4e2d-980b-8f29a114ce3e','quimica',4,'Reacción de precipitación','¿Qué caracteriza a una reacción de precipitación en disolución?','La formación de un producto sólido poco soluble (precipitado) a partir de reactivos en disolución.
Resultado final: Formación de un sólido insoluble (precipitado).',3,4,'Nivel 4: Reacción de precipitación','8. — Reacciones Químicas y Balanceo','Q4-08-04',''),
('795c2e8f-0c3f-4637-b3cf-f1390eced3c7','quimica',4,'Símbolos de estado','¿Qué indican los símbolos (s), (l), (g) y (ac) en una ecuación química?','(s): sólido; (l): líquido; (g): gas; (ac): disolución acuosa.
Resultado final: Sólido, líquido, gas y disolución acuosa.',3,5,'Nivel 5: Símbolos de estado','8. — Reacciones Químicas y Balanceo','Q4-08-05',''),
('0f72cca9-2113-4bce-8e2d-587c75a4463c','quimica',4,'Balanceo — KClO3','Balancea: KClO3 → KCl + O2.','Para igualar O (3 y 2 → 6): 2 KClO3 → 2 KCl + 3 O2.
Resultado final: 2 KClO3 → 2 KCl + 3 O2.',3,6,'Nivel 6: Balanceo — KClO3','8. — Reacciones Químicas y Balanceo','Q4-08-06',''),
('260bcf2d-49cf-4dc3-aeaa-c53b495dee61','quimica',4,'Coeficientes estequiométricos','¿Qué representan los coeficientes estequiométricos en una ecuación balanceada?','Las proporciones relativas en cantidad de sustancia (moles) o entidades que participan en la reacción.
Resultado final: Proporciones molares/numéricas de la reacción.',3,1,'Nivel 1: Coeficientes estequiométricos','8. — Reacciones Químicas y Balanceo','Q4-08-07',''),
('7ccd1a41-a409-46b7-8540-50b497ab8c74','quimica',4,'Método algebraico — idea','¿En qué consiste el método algebraico de balanceo?','En asignar incógnitas (a, b, c...) a los coeficientes, plantear un sistema de ecuaciones por cada elemento y resolver los menores enteros positivos.
Resultado final: Sistema de ecuaciones por elemento para hallar coeficientes.',3,2,'Nivel 2: Método algebraico — idea','8. — Reacciones Químicas y Balanceo','Q4-08-08',''),
('6077ca43-b78f-46de-9cbb-8f5409a39f88','quimica',4,'Reacción de doble desplazamiento','¿Qué ocurre en una reacción de doble desplazamiento (metátesis)?','Dos compuestos intercambian iones o grupos entre sí para formar dos nuevos compuestos.
Resultado final: Intercambio de iones/grupos entre dos compuestos.',3,3,'Nivel 3: Reacción de doble desplazamiento','8. — Reacciones Químicas y Balanceo','Q4-08-09',''),
('425b8669-acc0-4cc1-92db-cfdf5aa3cbd8','quimica',4,'Conservación de átomos en balanceo','¿Por qué debe balancearse una ecuación química?','Porque los átomos no se crean ni se destruyen en una reacción química; debe haber igual número de cada átomo en reactivos y productos.
Resultado final: Para conservar el número de átomos de cada elemento. Tercer Momento: Unidad 9 — Cálculos Estequiométricos',3,4,'Nivel 4: Conservación de átomos en balanceo','8. — Reacciones Químicas y Balanceo','Q4-08-10',''),
('56a18510-16c5-4597-b5b0-a5e128873641','quimica',4,'Relación mol-mol','En N2 + 3 H2 → 2 NH3, ¿cuántos moles de NH3 se forman a partir de 3 mol de N2 con exceso de H2?','Relación estequiométrica: 1 mol N2 produce 2 mol NH3 → 3 mol N2 producen 3 × 2 = 6 mol NH3.
Resultado final: 6 mol de NH3.',3,1,'Nivel 1: Relación mol-mol','9. — Cálculos Estequiométricos','Q4-09-01',''),
('0abb0615-12b5-4f63-b05b-7e8776b72993','quimica',4,'Reactivo necesario mol-mol','En 2 H2 + O2 → 2 H2O, ¿cuántos moles de O2 reaccionan con 4 mol de H2?','1 mol O2 reacciona con 2 mol H2 → para 4 mol H2 se requieren 4 / 2 = 2 mol O2.
Resultado final: 2 mol de O2.',3,2,'Nivel 2: Reactivo necesario mol-mol','9. — Cálculos Estequiométricos','Q4-09-02',''),
('4688d317-ce4a-4446-ad12-a61633b950b3','quimica',4,'Relación masa-masa básica','Si 1 mol de A (10 g/mol) produce 1 mol de B (20 g/mol), ¿qué masa de B se obtiene a partir de 20 g de A?','Moles de A = 20 / 10 = 2 mol → produce 2 mol de B → masa de B = 2 × 20 = 40 g.
Resultado final: 40 g de B.',3,3,'Nivel 3: Relación masa-masa básica','9. — Cálculos Estequiométricos','Q4-09-03',''),
('2b49db06-3378-491a-8422-683b8b944cc6','quimica',4,'Reactivo limitante — concepto','¿Qué es el reactivo limitante en una reacción química?','Es el reactivo que se consume primero por completo y determina la máxima cantidad de producto que puede formarse.
Resultado final: El que se agota primero y limita el producto.',3,4,'Nivel 4: Reactivo limitante — concepto','9. — Cálculos Estequiométricos','Q4-09-04',''),
('15e09c9a-4d34-486e-8315-80e4ee1be295','quimica',4,'Identificación de reactivo limitante','Para 2 A + B → C, se mezclan 4 mol de A y 4 mol de B. ¿Cuál es el reactivo limitante?','Para 4 mol de A se requieren 2 mol de B; sobran 2 mol de B → A se agota primero.
Resultado final: Reactivo limitante: A (B está en exceso).',3,5,'Nivel 5: Identificación de reactivo limitante','9. — Cálculos Estequiométricos','Q4-09-05',''),
('954432ad-fce5-42ab-8ebd-49fbb0bd7d86','quimica',4,'Porcentaje de rendimiento','Calcula % rendimiento = (rendimiento real / rendimiento teórico) × 100% si lo real es 80 g y lo teórico es 100 g.','% rendimiento = (80 / 100) × 100% = 80%.
Resultado final: 80%.',3,6,'Nivel 6: Porcentaje de rendimiento','9. — Cálculos Estequiométricos','Q4-09-06','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('02957e82-2349-4521-ae4b-7778d24e55ed','quimica',4,'Rendimiento teórico vs. real','¿Por qué el rendimiento real suele ser menor o igual al rendimiento teórico?','Por reacciones secundarias, pérdidas en transferencia/separación o equilibrio incompleto.
Resultado final: Pérdidas de proceso, reacciones laterales o equilibrio.',3,1,'Nivel 1: Rendimiento teórico vs. real','9. — Cálculos Estequiométricos','Q4-09-07',''),
('0425e5ef-f2f3-4d4b-9b40-79e54c6bb548','quimica',4,'Relación mol-masa','Si 1 mol de producto pesa 44 g, ¿cuántos gramos se obtienen al formar 1,5 mol?','m = 1,5 mol × 44 g/mol = 66 g.
Resultado final: 66 g.',3,2,'Nivel 2: Relación mol-masa','9. — Cálculos Estequiométricos','Q4-09-08',''),
('2722d9bd-a2e9-403e-8a79-8e20db7ace46','quimica',4,'Reactivo en exceso restante','En el Ejercicio 9.5 (4 mol A y 4 mol B en 2 A + B → C), ¿cuántos moles de B quedan sin reaccionar?','Se consumen 2 mol de B → quedan 4 − 2 = 2 mol de B en exceso.
Resultado final: 2 mol de B sin reaccionar.',3,3,'Nivel 3: Reactivo en exceso restante','9. — Cálculos Estequiométricos','Q4-09-09',''),
('53e15325-9f33-4d8d-891d-7d29382396a0','quimica',4,'Necesidad de ecuación balanceada','¿Por qué el primer paso de cualquier cálculo estequiométrico es tener la ecuación balanceada?','Porque los factores de conversión molares provienen de los coeficientes estequiométricos de la ecuación ajustada.
Resultado final: Define las proporciones molares correctas.',3,4,'Nivel 4: Necesidad de ecuación balanceada','9. — Cálculos Estequiométricos','Q4-09-10',''),
('703382d0-8d06-4406-82ed-961ecdac2ab4','quimica',5,'Autosaturación y concatenación','¿Qué permiten la autosaturación y concatenación del átomo de carbono?','Permiten que átomos de carbono se unan entre sí formando cadenas lineales, ramificadas y anillos/ciclos estables.
Resultado final: Formación de cadenas y ciclos carbonados estables.',1,2,'Nivel 2: Autosaturación y concatenación','1. — Naturaleza del Átomo de Carbono y Enlace','Q5-01-02',''),
('39f2fa70-1a78-4fb4-acdc-c21cc70f622b','quimica',5,'Hibridación sp3, sp2 y sp','Asocia hibridación sp3, sp2 y sp con enlaces simples, dobles y triples en carbonos.','sp3: 4 enlaces sigma simples (geometría tetraédrica); sp2: un doble enlace (trigonal plana); sp: un triple enlace (lineal).
Resultado final: sp3 → simple; sp2 → doble; sp → triple.',1,3,'Nivel 3: Hibridación sp3, sp2 y sp','1. — Naturaleza del Átomo de Carbono y Enlace','Q5-01-03',''),
('103750c1-04a4-45f9-a1d7-2fe3e73f4be2','quimica',5,'Fórmula molecular a partir de condensada','Determina la fórmula molecular del butano a partir de CH3−CH2−CH2−CH3.','Contamos carbonos: 4 C; hidrógenos: 3 + 2 + 2 + 3 = 10 H → C4H10.
Resultado final: C4H10.',1,4,'Nivel 4: Fórmula molecular a partir de condensada','1. — Naturaleza del Átomo de Carbono y Enlace','Q5-01-04',''),
('67aa0b2c-d0bb-44f9-9424-613476badf12','quimica',5,'Isomería constitucional','¿Qué son los isómeros constitucionales o estructurales?','Compuestos que tienen la misma fórmula molecular pero distinta conectividad/orden de unión de sus átomos.
Resultado final: Misma fórmula molecular, distinta estructura/conectividad.',1,5,'Nivel 5: Isomería constitucional','1. — Naturaleza del Átomo de Carbono y Enlace','Q5-01-05',''),
('00b06eaf-d131-49a5-b1dc-121c550caf24','quimica',5,'Isomería de cadena vs. de posición','Distingue isomería de cadena de isomería de posición.','De cadena: difiere el esqueleto carbonado (lineal vs. ramificado); de posición: mismo esqueleto pero cambia la ubicación de un grupo funcional o enlace múltiple.
Resultado final: Cadena: esqueleto; Posición: ubicación de grupo/enlace.',1,6,'Nivel 6: Isomería de cadena vs. de posición','1. — Naturaleza del Átomo de Carbono y Enlace','Q5-01-06',''),
('c1890a0e-551f-4420-a52e-fe56e96e0fac','quimica',5,'Isomería de función','¿Qué caracteriza a los isómeros de función?','Poseen la misma fórmula molecular pero pertenecen a distintas funciones/grupos funcionales orgánicos (ej. alcohol y éter con C2H6O).
Resultado final: Misma fórmula molecular, distintos grupos funcionales.',1,1,'Nivel 1: Isomería de función','1. — Naturaleza del Átomo de Carbono y Enlace','Q5-01-07',''),
('a6ed90d7-7548-4d3f-9655-851e3eee7b72','quimica',5,'Fórmula empírica a partir de molecular','Halla la fórmula empírica de la glucosa (C6H12O6).','Dividimos los subíndices entre su máximo común divisor (6): C1H2O1 → CH2O.
Resultado final: CH2O.',1,2,'Nivel 2: Fórmula empírica a partir de molecular','1. — Naturaleza del Átomo de Carbono y Enlace','Q5-01-08',''),
('a7ae4d0e-700c-4d3d-8f2d-7f90fb397c34','quimica',5,'Clasificación de cadenas carbonadas','Distingue cadena abierta (acíclica) de cerrada (cíclica).','Abierta tiene extremos libres; cerrada forma un ciclo o anillo continuo de átomos.
Resultado final: Abierta: extremos libres; Cerrada: anillo/ciclo.',1,3,'Nivel 3: Clasificación de cadenas carbonadas','1. — Naturaleza del Átomo de Carbono y Enlace','Q5-01-09',''),
('d043c0b6-df5a-48a2-87e7-5761f2315080','quimica',5,'Fórmula topológica o de líneas','¿Qué representa cada vértice o extremo libre en una fórmula topológica de esqueleto?','Representa un átomo de carbono saturado con los hidrógenos necesarios para completar su tetravalencia (salvo heteroátomos explícitos).
Resultado final: Un átomo de carbono. Primer Momento: Unidad 2 — Hidrocarburos Alifáticos: Alcanos, Alquenos y Alquinos',1,4,'Nivel 4: Fórmula topológica o de líneas','1. — Naturaleza del Átomo de Carbono y Enlace','Q5-01-10',''),
('88965e58-f291-4fb4-b5b5-1367f5e89317','quimica',5,'Fórmula general de alcanos acíclicos','Aplica CnH2n+2 para hallar la fórmula molecular del propano (n = 3).','C3H2(3)+2 = C3H8.
Resultado final: C3H8.',1,1,'Nivel 1: Fórmula general de alcanos acíclicos','2. — Hidrocarburos Alifáticos: Alcanos, Alquenos','Q5-02-01',''),
('a10fe81b-68d7-4ffa-9668-d134a180cb61','quimica',5,'Nomenclatura IUPAC de alcano lineal','Nombra CH3−CH2−CH2−CH2−CH3.','Cadena lineal de 5 carbonos con enlaces simples → pentano.
Resultado final: Pentano.',1,2,'Nivel 2: Nomenclatura IUPAC de alcano lineal','2. — Hidrocarburos Alifáticos: Alcanos, Alquenos','Q5-02-02',''),
('cd3d8ed4-8284-4c4b-ab41-dbcef3240819','quimica',5,'Radicales alquilo','Escribe nombre y fórmula de los radicales alquilo de 1 y 2 carbonos.','1 carbono: metilo (−CH3); 2 carbonos: etilo (−CH2CH3 o −C2H5).
Resultado final: Metilo (−CH3) y etilo (−C2H5).',1,3,'Nivel 3: Radicales alquilo','2. — Hidrocarburos Alifáticos: Alcanos, Alquenos','Q5-02-03',''),
('856ef50e-e1e8-44bc-a109-03728aaf4364','quimica',5,'Alquenos — doble enlace','¿Qué enlace caracteriza a un alqueno y cuál es la fórmula de un alqueno acíclico con n = 2?','Posee al menos un doble enlace carbono-carbono (C=C); con CnH2n para n = 2 → C2H4 (eteno / etileno).
Resultado final: Doble enlace C=C; C2H4 (eteno).',1,4,'Nivel 4: Alquenos — doble enlace','2. — Hidrocarburos Alifáticos: Alcanos, Alquenos','Q5-02-04',''),
('f40e3d47-99fb-4acf-8b71-6713ba0a09f4','quimica',5,'Alquinos — triple enlace','¿Qué enlace caracteriza a un alquino y cuál es la fórmula del alquino de 2 carbonos (etino/acetileno)?','Posee triple enlace C≡C; fórmula general acíclica CnH2n−2 → para n = 2: C2H2.
Resultado final: Triple enlace C≡C; C2H2 (etino).',1,5,'Nivel 5: Alquinos — triple enlace','2. — Hidrocarburos Alifáticos: Alcanos, Alquenos','Q5-02-05',''),
('7ebc4b4f-8a25-49d8-b1ad-0c83f66bb8a2','quimica',5,'Numeración de cadena con doble enlace','En CH2=CH−CH2−CH3, ¿por qué extremo se enumera para dar el menor localizador al doble enlace?','Desde el extremo izquierdo el doble enlace inicia en C1 (but-1-eno), menor que C3 desde la derecha.
Resultado final: Desde la izquierda (but-1-eno).',1,6,'Nivel 6: Numeración de cadena con doble enlace','2. — Hidrocarburos Alifáticos: Alcanos, Alquenos','Q5-02-06',''),
('1477219e-ef7b-49b5-bd28-8c190433e5d9','quimica',5,'Cicloalcanos','¿Cuál es la fórmula molecular del ciclohexano (anillo saturado de 6 carbonos)?','Cada CH2 del anillo tiene 6 C y 12 H → C6H12.
Resultado final: C6H12.',1,1,'Nivel 1: Cicloalcanos','2. — Hidrocarburos Alifáticos: Alcanos, Alquenos','Q5-02-07',''),
('824d76b8-d842-4051-974e-1296081b38a2','quimica',5,'Isomería cis-trans','¿Cuándo puede presentarse isomería geométrica cis-trans en alquenos?','Cuando cada carbono del doble enlace C=C lleva dos grupos distintos entre sí, permitiendo disposición al mismo lado (cis) o en lados opuestos (trans).
Resultado final: Grupos distintos en cada C del doble enlace.',1,2,'Nivel 2: Isomería cis-trans','2. — Hidrocarburos Alifáticos: Alcanos, Alquenos','Q5-02-08',''),
('24a0285b-6a51-4653-9edb-91895a83171f','quimica',5,'Reacción de adición en alquenos','¿Qué tipo de reacción es característica de alquenos y alquinos frente a reactivos como H2 o halógenos?','Reacción de adición sobre el enlace múltiple (por ejemplo, hidrogenación o halogenación).
Resultado final: Reacción de adición.',1,3,'Nivel 3: Reacción de adición en alquenos','2. — Hidrocarburos Alifáticos: Alcanos, Alquenos','Q5-02-09',''),
('3c19e650-f7cc-4f3d-8bfa-0e7505945f94','quimica',5,'Combustión completa de alcano','Escribe los productos principales de la combustión completa de un hidrocarburo.','Con exceso de oxígeno produce dióxido de carbono (CO2) y agua (H2O).
Resultado final: CO2 y H2O. Primer Momento: Unidad 3 — Hidrocarburos Aromáticos y Petróleo',1,4,'Nivel 4: Combustión completa de alcano','2. — Hidrocarburos Alifáticos: Alcanos, Alquenos','Q5-02-10',''),
('944c649a-34dc-4ef6-a0f6-53d238202b4d','quimica',5,'Fórmula y estructura del benceno','¿Cuál es la fórmula molecular del benceno y qué explica su estabilidad aromática?','Fórmula C6H6; su estabilidad se asocia a la deslocalización electrónica / resonancia del anillo aromático.
Resultado final: C6H6; resonancia / deslocalización.',1,1,'Nivel 1: Fórmula y estructura del benceno','3. — Hidrocarburos Aromáticos y Petróleo','Q5-03-01',''),
('73bafcbc-ebfd-4028-ac75-9a8bbf9a474c','quimica',5,'Derivado monosustituido del benceno','¿Cómo se denomina el benceno con un grupo metilo (−CH3)?','Metilbenceno, conocido comúnmente como tolueno.
Resultado final: Metilbenceno (tolueno).',1,2,'Nivel 2: Derivado monosustituido del benceno','3. — Hidrocarburos Aromáticos y Petróleo','Q5-03-02',''),
('1b306dd5-b164-44c4-87b5-12c6419a0977','quimica',5,'Posiciones orto, meta y para','En un benceno disustituido, ¿qué indican los prefijos orto- (o-), meta- (m-) y para- (p-)?','Orto-: posiciones 1,2 (adyacentes); Meta-: posiciones 1,3; Para-: posiciones 1,4 (opuestas).
Resultado final: 1,2 (orto), 1,3 (meta) y 1,4 (para).',1,3,'Nivel 3: Posiciones orto, meta y para','3. — Hidrocarburos Aromáticos y Petróleo','Q5-03-03',''),
('ab1eff05-cb21-4000-a3f4-be071e00e33a','quimica',5,'Destilación fraccionada del petróleo','¿En qué se basa la destilación fraccionada del petróleo crudo en refinería?','En la separación de fracciones según sus distintos rangos de punto de ebullición a lo largo de la torre de fraccionamiento.
Resultado final: Diferencia de puntos de ebullición de fracciones.',1,4,'Nivel 4: Destilación fraccionada del petróleo','3. — Hidrocarburos Aromáticos y Petróleo','Q5-03-04',''),
('b1aebea0-91f0-4ba7-b12d-bb8938c6f5b0','quimica',5,'Origen del petróleo','¿Cuál es el origen general aceptado del petróleo?','Transformación geológica a lo largo de millones de años de materia orgánica (principalmente marina) bajo presión y temperatura.
Resultado final: Materia orgánica transformada por presión y calor.',1,5,'Nivel 5: Origen del petróleo','3. — Hidrocarburos Aromáticos y Petróleo','Q5-03-05',''),
('3e5f33dd-d68e-4078-9f52-71bbf28db48e','quimica',5,'Octanaje en gasolinas','¿A qué refiere el índice de octano (octanaje) de una gasolina?','A su resistencia a la detonación prematura ("pistoneo") en motores de encendido por chispa.
Resultado final: Resistencia a la detonación prematura en motor.',1,6,'Nivel 6: Octanaje en gasolinas','3. — Hidrocarburos Aromáticos y Petróleo','Q5-03-06',''),
('538bb7f1-7d95-49a5-9db3-1390c6593b89','quimica',5,'Grupo fenilo','¿Qué grupo se forma al quitar un hidrógeno al benceno (C6H5−)?','El radical aromático fenilo (−C6H5).
Resultado final: Grupo fenilo (−C6H5).',1,1,'Nivel 1: Grupo fenilo','3. — Hidrocarburos Aromáticos y Petróleo','Q5-03-07',''),
('88f1d2f3-e50f-4413-a89c-37a885c43c6a','quimica',5,'Petroquímica','¿Qué aborda la petroquímica?','La obtención de sustancias químicas y materiales (polímeros, solventes, fertilizantes, fibras) a partir de hidrocarburos/gas natural.
Resultado final: Obtención de químicos y materiales desde hidrocarburos.',1,2,'Nivel 2: Petroquímica','3. — Hidrocarburos Aromáticos y Petróleo','Q5-03-08',''),
('d4de5f6f-ceba-4928-b328-d0db85785aa5','quimica',5,'Reacción típica del benceno','¿Qué tipo de reacción experimenta preferentemente el anillo bencénico sin perder su aromaticidad?','Sustitución electrofílica aromática (reemplaza un H manteniendo el sistema aromático estable).
Resultado final: Sustitución aromática.',1,3,'Nivel 3: Reacción típica del benceno','3. — Hidrocarburos Aromáticos y Petróleo','Q5-03-09',''),
('73a5b31a-0600-44ca-b1e0-598d9d44bf12','quimica',5,'Fracciones del petróleo','Menciona dos fracciones obtenidas en la destilación del petróleo.','Gases ligeros/GLP, gasolinas/naftas, queroseno, diésel/gasóleo o residuos pesados.
Resultado final: Gasolina y diésel (entre otras). Segundo Momento: Unidad 4 — Halogenuros de Alquilo, Alcoholes, Fenoles y Éteres',1,4,'Nivel 4: Fracciones del petróleo','3. — Hidrocarburos Aromáticos y Petróleo','Q5-03-10',''),
('21340cf3-64f2-4a16-8f1d-be71e4d712b2','quimica',5,'Fórmula general de éster','Escribe la estructura general de un éster.','R−COO−R'' (con R'' distinto de H).
Resultado final: R−COO−R''.',2,5,'Nivel 5: Fórmula general de éster','5. — Aldehídos, Cetonas, Ácidos Carboxílicos y','Q5-05-05',''),
('f423acc2-7c71-4dcc-9dca-c128ee60deaa','quimica',5,'Grupo funcional de alcoholes','¿Qué grupo caracteriza a un alcohol y cómo se nombra CH3−OH?','Grupo hidroxilo (−OH) unido a carbono saturado; CH3OH se llama metanol.
Resultado final: Grupo −OH; metanol.',2,1,'Nivel 1: Grupo funcional de alcoholes','4. — Halogenuros de Alquilo, Alcoholes,','Q5-04-01',''),
('9098cc33-e916-47ea-9428-d1641bfdec6b','quimica',5,'Alcohol primario, secundario y terciario','¿Cómo se clasifica un alcohol en primario, secundario o terciario?','Según cuántos átomos de carbono estén enlazados directamente al carbono que soporta el grupo
−OH (1, 2 o 3).
Resultado final: Según carbonos unidos al C del −OH (1, 2 o 3).',2,2,'Nivel 2: Alcohol primario, secundario y terciario','4. — Halogenuros de Alquilo, Alcoholes,','Q5-04-02',''),
('9d5e9ebd-d847-4248-8881-af85c6dcff50','quimica',5,'Fenoles','¿Qué caracteriza estructuralmente a un fenol?','Un grupo hidroxilo (−OH) unido directamente a un anillo aromático (como el benceno).
Resultado final: Grupo −OH unido directamente a un anillo aromático.',2,3,'Nivel 3: Fenoles','4. — Halogenuros de Alquilo, Alcoholes,','Q5-04-03',''),
('335b7842-b0ee-42ef-8a44-2588af13f5c6','quimica',5,'Éteres — grupo oxi','¿Qué estructura general tiene un éter y cómo se llama CH3−O−CH3?','Estructura R−O−R''; CH3OCH3 es dimetil éter (metoximetano).
Resultado final: R−O−R''; dimetil éter (metoximetano).',2,4,'Nivel 4: Éteres — grupo oxi','4. — Halogenuros de Alquilo, Alcoholes,','Q5-04-04',''),
('41462ea1-f5d6-4f27-b5de-b5286ace28c5','quimica',5,'Halogenuros de alquilo','¿Qué es un halogenuro de alquilo (haloalcano) y cómo se nombra CH3Cl?','Alcano con uno o más halógenos (F, Cl, Br, I); CH3Cl es clorometano (cloruro de metilo).
Resultado final: Derivado halogenado de alcano; clorometano.',2,5,'Nivel 5: Halogenuros de alquilo','4. — Halogenuros de Alquilo, Alcoholes,','Q5-04-05',''),
('6c6fa01f-5202-4f87-80f3-2cede5f73e82','quimica',5,'Puentes de hidrógeno en alcoholes','¿Por qué el etanol (CH3CH2OH) tiene mayor punto de ebullición que el dimetil éter (CH3OCH3) de igual masa molar?','El etanol posee enlace O−H y forma puentes de hidrógeno intermoleculares; el éter puro no forma puentes de H entre sus moléculas.
Resultado final: Por formación de puentes de hidrógeno en alcoholes.',2,6,'Nivel 6: Puentes de hidrógeno en alcoholes','4. — Halogenuros de Alquilo, Alcoholes,','Q5-04-06',''),
('600fc5e4-f861-49d3-aca9-b13f12746d8b','quimica',5,'Nomenclatura de etanol','Escribe la fórmula condensada del etanol.','Cadena de 2 carbonos con −OH → CH3−CH2−OH (C2H5OH).
Resultado final: CH3−CH2−OH.',2,1,'Nivel 1: Nomenclatura de etanol','4. — Halogenuros de Alquilo, Alcoholes,','Q5-04-07',''),
('9e03dec8-d6f1-4e21-811b-e4cbd3379a2e','quimica',5,'Terminación IUPAC para alcoholes','¿Qué sufijo indica función alcohol principal en nomenclatura IUPAC?','El sufijo "-ol" (por ejemplo, propan-1-ol).
Resultado final: Sufijo "-ol".',2,2,'Nivel 2: Terminación IUPAC para alcoholes','4. — Halogenuros de Alquilo, Alcoholes,','Q5-04-08',''),
('12efcc16-0b17-4eac-b937-a0da61f5e4e3','quimica',5,'Solubilidad de alcoholes cortos en agua','¿Por qué los alcoholes de cadena corta son solubles en agua?','Su grupo −OH puede formar puentes de hidrógeno con moléculas de agua y la parte hidrocarbonada corta es pequeña.
Resultado final: Interacción por puentes de H con el agua.',2,3,'Nivel 3: Solubilidad de alcoholes cortos en agua','4. — Halogenuros de Alquilo, Alcoholes,','Q5-04-09',''),
('c00d9ba4-f8a2-4f62-b524-f31e7a7f5174','quimica',5,'Éteres como disolventes','¿Por qué los éteres se usan frecuentemente como disolventes orgánicos?','Son relativamente inertes frente a muchos reactivos básicos/nucleofílicos y disuelven bien compuestos orgánicos.
Resultado final: Buena solubilidad orgánica y baja reactividad general. Segundo Momento: Unidad 5 — Aldehídos, Cetonas, Ácidos Carboxílicos y Ésteres',2,4,'Nivel 4: Éteres como disolventes','4. — Halogenuros de Alquilo, Alcoholes,','Q5-04-10',''),
('5222cd31-e301-434d-9da7-b6d2a23100b6','quimica',5,'Grupo carbonilo en aldehídos y cetonas','Distingue la posición del grupo carbonilo (C=O) en un aldehído frente a una cetona.','Aldehído: grupo −CHO en carbono terminal (extremo de cadena); Cetona: grupo −CO− entre dos carbonos (interno).
Resultado final: Aldehído: terminal (−CHO); Cetona: interno (−CO−).',2,1,'Nivel 1: Grupo carbonilo en aldehídos y cetonas','5. — Aldehídos, Cetonas, Ácidos Carboxílicos y','Q5-05-01',''),
('8e090c50-24d4-4756-908c-7c714d44272a','quimica',5,'Sufijos IUPAC de aldehídos y cetonas','¿Qué sufijos IUPAC corresponden a aldehídos y cetonas?','Aldehídos: "-al" (ej. etanal); Cetonas: "-ona" (ej. propanona).
Resultado final: Aldehídos: "-al"; Cetonas: "-ona".',2,2,'Nivel 2: Sufijos IUPAC de aldehídos y cetonas','5. — Aldehídos, Cetonas, Ácidos Carboxílicos y','Q5-05-02',''),
('5f2fa3f7-462d-4fb2-b68a-144fd55ecaeb','quimica',5,'Grupo carboxilo y ácidos carboxílicos','¿Qué grupo caracteriza a los ácidos carboxílicos y cómo se llama CH3−COOH?','Grupo carboxilo (−COOH); CH3COOH es ácido etanoico (ácido acético).
Resultado final: Grupo −COOH; ácido etanoico/acético.',2,3,'Nivel 3: Grupo carboxilo y ácidos carboxílicos','5. — Aldehídos, Cetonas, Ácidos Carboxílicos y','Q5-05-03',''),
('956133e3-462c-4fb7-8e93-b079ae72b4c1','quimica',5,'Ésteres y reacción de esterificación','¿Qué compuestos reaccionan típicamente para formar un éster más agua en una esterificación de Fischer?','Un ácido carboxílico y un alcohol (usualmente con catálisis ácida).
Resultado final: Ácido carboxílico + alcohol → éster + agua.',2,4,'Nivel 4: Ésteres y reacción de esterificación','5. — Aldehídos, Cetonas, Ácidos Carboxílicos y','Q5-05-04',''),
('ed57c761-8242-4ee4-834e-07d121162908','quimica',5,'Oxidación de alcohol primario','¿A qué función puede oxidarse un alcohol primario (como etanol)?','A aldehído (etanal) y posteriormente a ácido carboxílico (ácido etanoico).
Resultado final: Aldehído y luego ácido carboxílico.',2,6,'Nivel 6: Oxidación de alcohol primario','5. — Aldehídos, Cetonas, Ácidos Carboxílicos y','Q5-05-06',''),
('330fe90d-323f-420d-b808-056de8c677a0','quimica',5,'Propanona (acetona)','Escribe la fórmula condensada de la propanona.','Tres carbonos con el carbonilo en el carbono 2 → CH3−CO−CH3.
Resultado final: CH3−CO−CH3.',2,1,'Nivel 1: Propanona (acetona)','5. — Aldehídos, Cetonas, Ácidos Carboxílicos y','Q5-05-07','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('28bc9328-38b7-4e2e-9b1f-7bbb28ed1db3','quimica',5,'Hidrólisis de éster','¿Qué ocurre al hidrolizar un éster?','Se rompe el enlace éster por acción del agua (en medio ácido o básico) regenerando ácido carboxílico
(o su sal) y alcohol.
Resultado final: Produce ácido carboxílico (o sal) y alcohol.',2,2,'Nivel 2: Hidrólisis de éster','5. — Aldehídos, Cetonas, Ácidos Carboxílicos y','Q5-05-08',''),
('046f008a-e343-412f-915b-abe6139ff62e','quimica',5,'Aromas frutales','¿Por qué muchos ésteres de baja masa molar tienen interés en perfumería y alimentación?','Porque presentan olores agradables y frutales/florales característicos.
Resultado final: Por sus aromas frutales/florales característicos.',2,3,'Nivel 3: Aromas frutales','5. — Aldehídos, Cetonas, Ácidos Carboxílicos y','Q5-05-09',''),
('37351d1e-b0a6-4b82-b84e-5beda6498227','quimica',5,'Acidez de ácidos carboxílicos','¿Por qué los ácidos carboxílicos son más ácidos que los alcoholes simples?','Porque su base conjugada, el ion carboxilato (R−COO−), se estabiliza por resonancia entre los dos oxígenos.
Resultado final: Por estabilización por resonancia del carboxilato. Segundo Momento: Unidad 6 — Aminas, Amidas y Compuestos Nitrogenados',2,4,'Nivel 4: Acidez de ácidos carboxílicos','5. — Aldehídos, Cetonas, Ácidos Carboxílicos y','Q5-05-10',''),
('5dbc3736-6cb5-43d3-953f-586f1bf2fcad','quimica',5,'Clasificación de aminas','¿Cómo se clasifican las aminas en primarias, secundarias y terciarias?','Según cuántos grupos orgánicos (alquilo o arilo) estén unidos al átomo de nitrógeno: 1 (primaria), 2
(secundaria) o 3 (terciaria).
Resultado final: 1 grupo (1.ª), 2 grupos (2.ª) o 3 grupos (3.ª) en N.',2,1,'Nivel 1: Clasificación de aminas','6. — Aminas, Amidas y Compuestos','Q5-06-01',''),
('eeda728c-16e3-464b-80a5-05dcd828fa8c','quimica',5,'Grupo funcional amida','¿Qué caracteriza estructuralmente a una amida?','Un grupo carbonilo (C=O) unido directamente a un átomo de nitrógeno (−CO−N<).
Resultado final: Grupo carbonilo unido a nitrógeno (−CO−N<).',2,2,'Nivel 2: Grupo funcional amida','6. — Aminas, Amidas y Compuestos','Q5-06-02',''),
('f351cecc-bab7-454d-8433-095fbe94ec5e','quimica',5,'Basicidad de aminas','¿Qué comportamiento ácido-base presentan típicamente las aminas?','Actúan como bases débiles (según Brønsted-Lowry/Lewis) gracias al par libre de electrones del nitrógeno.
Resultado final: Bases débiles por el par libre del nitrógeno.',2,3,'Nivel 3: Basicidad de aminas','6. — Aminas, Amidas y Compuestos','Q5-06-03',''),
('bc76f31d-5c59-4e04-a7d6-d58d1c5dcf25','quimica',5,'Metanamina','Escribe la fórmula condensada de la metanamina.','Grupo metilo unido a grupo amino → CH3−NH2.
Resultado final: CH3−NH2.',2,4,'Nivel 4: Metanamina','6. — Aminas, Amidas y Compuestos','Q5-06-04',''),
('ba67807d-2b00-45f2-9580-c994d64d6a9a','quimica',5,'Etanamida (acetamida)','Escribe la fórmula condensada de la etanamida.','Dos carbonos con grupo amida terminal → CH3−CO−NH2.
Resultado final: CH3−CO−NH2.',2,5,'Nivel 5: Etanamida (acetamida)','6. — Aminas, Amidas y Compuestos','Q5-06-05',''),
('4de0ddfe-1866-42f3-a09a-d686b8d57996','quimica',5,'Amidas vs. aminas en basicidad','¿Por qué las amidas son mucho menos básicas que las aminas?','Porque el par solitario del nitrógeno se deslocaliza por resonancia hacia el grupo carbonilo adyacente.
Resultado final: Deslocalización del par de N hacia el C=O.',2,6,'Nivel 6: Amidas vs. aminas en basicidad','6. — Aminas, Amidas y Compuestos','Q5-06-06',''),
('a3332967-21dc-4cbd-a76a-fadaa18dc8b7','quimica',5,'Compuestos polifuncionales','¿Qué es un compuesto polifuncional en química orgánica?','Una molécula que contiene dos o más grupos funcionales iguales o diferentes (por ejemplo, un aminoácido con grupos amino y carboxilo).
Resultado final: Molécula con dos o más grupos funcionales.',2,1,'Nivel 1: Compuestos polifuncionales','6. — Aminas, Amidas y Compuestos','Q5-06-07',''),
('46228ea7-fe87-43dc-8735-cc2daf6a00e7','quimica',5,'Aplicaciones de compuestos nitrogenados','Menciona dos áreas de aplicación de aminas y amidas.','Síntesis de fármacos, polímeros/fibras sintéticas (como poliamidas/nailon), colorantes y procesos bioquímicos.
Resultado final: Fármacos y fibras/polímeros sintéticos.',2,2,'Nivel 2: Aplicaciones de compuestos nitrogenados','6. — Aminas, Amidas y Compuestos','Q5-06-08',''),
('84613cd6-2a04-4773-aa30-1c3d642210c7','quimica',5,'Enlace peptídico como amida','¿A qué función orgánica corresponde químicamente un enlace peptídico entre aminoácidos?','Es un enlace tipo amida (−CO−NH−) formado entre el grupo carboxilo de un aminoácido y el grupo amino de otro.
Resultado final: Enlace tipo amida (−CO−NH−).',2,3,'Nivel 3: Enlace peptídico como amida','6. — Aminas, Amidas y Compuestos','Q5-06-09',''),
('542dd011-4062-4d55-b433-18ab414d7a99','quimica',5,'Puentes de hidrógeno en amidas primarias','¿Por qué las amidas primarias (R−CONH2) suelen tener puntos de fusión y ebullición elevados?','Poseen enlaces N−H y C=O que permiten redes fuertes de puentes de hidrógeno intermoleculares.
Resultado final: Redes intensas de puentes de hidrógeno. Tercer Momento: Unidad 7 — Biomoléculas de Interés Biológico e Industrial',2,4,'Nivel 4: Puentes de hidrógeno en amidas primarias','6. — Aminas, Amidas y Compuestos','Q5-06-10',''),
('e50e22bd-e2db-41e7-b35e-fcba2f633511','quimica',5,'Monosacáridos, disacáridos y polisacáridos','Clasifica: glucosa, sacarosa y almidón.','Glucosa: monosacárido; Sacarosa: disacárido; Almidón: polisacárido.
Resultado final: Glucosa: monosacárido; Sacarosa: disacárido; Almidón: polisacárido.',3,1,'Nivel 1: Monosacáridos, disacáridos y polisacáridos','7. — Biomoléculas de Interés Biológico e','Q5-07-01',''),
('34d7eb0f-d685-4c46-a2d3-3407ef7c8d0c','quimica',5,'Saponificación de lípidos','¿Qué es la reacción de saponificación y qué productos principales genera a partir de un triglicérido?','Es la hidrólisis básica (con base fuerte como NaOH o KOH) de grasas/aceites (triglicéridos), produciendo jabones (sales de ácidos grasos) y glicerol.
Resultado final: Jabones (carboxilatos) y glicerol.',3,2,'Nivel 2: Saponificación de lípidos','7. — Biomoléculas de Interés Biológico e','Q5-07-02',''),
('8d6c4899-c483-4e1f-b481-cbce67e3c9ad','quimica',5,'Ácidos grasos saturados vs. insaturados','Distingue un ácido graso saturado de uno insaturado.','Saturado: sin dobles enlaces C=C en su cadena hidrocarbonada; Insaturado: contiene uno o más dobles enlaces C=C.
Resultado final: Saturado: sin C=C; Insaturado: con enlaces C=C.',3,3,'Nivel 3: Ácidos grasos saturados vs. insaturados','7. — Biomoléculas de Interés Biológico e','Q5-07-03',''),
('886004fa-83a4-47c5-9674-3fea0b86a731','quimica',5,'Aminoácidos y proteínas','¿Cuáles son las unidades monoméricas básicas de las proteínas?','Los aminoácidos, unidos mediante enlaces peptídicos.
Resultado final: Aminoácidos.',3,4,'Nivel 4: Aminoácidos y proteínas','7. — Biomoléculas de Interés Biológico e','Q5-07-04',''),
('d61ebb97-e08a-4def-a6e6-cc476267db2d','quimica',5,'Almidón, celulosa y glucógeno','¿Qué tienen en común almidón, celulosa y glucógeno?','Son polisacáridos formados por unidades de glucosa, diferenciándose en enlaces y ramificación/función.
Resultado final: Son polisacáridos de glucosa.',3,5,'Nivel 5: Almidón, celulosa y glucógeno','7. — Biomoléculas de Interés Biológico e','Q5-07-05',''),
('b322564d-7d39-406f-b850-5813b6c3c249','quimica',5,'Ácidos nucleicos — ADN y ARN','¿Cuál es la función general de ADN y ARN en los organismos?','Almacenan, transmiten y expresan la información genética y participan en la síntesis de proteínas.
Resultado final: Información genética y síntesis proteica.',3,6,'Nivel 6: Ácidos nucleicos — ADN y ARN','7. — Biomoléculas de Interés Biológico e','Q5-07-06',''),
('3e8252f5-66a5-4390-ab38-e5a91e2b0e43','quimica',5,'Triglicéridos','¿De qué componentes estructurales deriva un triglicérido?','De una molécula de glicerol (glicerina) esterificada con tres ácidos grasos.
Resultado final: Glicerol + tres ácidos grasos.',3,1,'Nivel 1: Triglicéridos','7. — Biomoléculas de Interés Biológico e','Q5-07-07',''),
('353b71be-615a-4f48-ae1b-52966a28d56a','quimica',5,'Desnaturalización proteica','¿Qué ocurre cuando una proteína se desnaturaliza por calor o cambio de pH?','Pierde su estructura tridimensional nativa (secundaria/terciaria/cuaternaria) y con ella su actividad biológica habitual.
Resultado final: Pérdida de estructura 3D y función nativa.',3,2,'Nivel 2: Desnaturalización proteica','7. — Biomoléculas de Interés Biológico e','Q5-07-08',''),
('7f9f6b8d-043f-40db-89be-5e0f06f5e89b','quimica',5,'Fermentación de glucosa','En fermentación alcohólica de glucosa, ¿qué productos principales se obtienen típicamente?','Etanol y dióxido de carbono (CO2) por acción de levaduras.
Resultado final: Etanol y CO2.',3,3,'Nivel 3: Fermentación de glucosa','7. — Biomoléculas de Interés Biológico e','Q5-07-09',''),
('8547fdfc-cd88-4130-b0d7-7e638e83fc97','quimica',6,'Potencial estándar de celda (E°celda = E°cátodo − E°ánodo)','Si E°cátodo = +0,34 V y E°ánodo = −0,76 V, halla E°celda.','E°celda = +0,34 − (−0,76) = +1,10 V.
Resultado final: E°celda = +1,10 V.',2,3,'Nivel 3: Potencial estándar de celda (E°celda = E°cátodo − E°ánodo)','4. — Reacciones Redox y Celdas Galvánicas','Q6-04-03',''),
('4c83b32d-79cb-443d-b720-68bb2f1a1f23','quimica',5,'Acción limpiadora del jabón','¿Por qué una molécula de jabón ayuda a dispersar grasas en agua?','Tiene una cola hidrocarbonada apolar (afín a grasas) y una cabeza iónica polar (afín al agua), formando micelas.
Resultado final: Carácter anfifílico (cola apolar y cabeza polar). Tercer Momento: Unidad 8 — Polímeros Sintéticos y Nuevos Materiales',3,4,'Nivel 4: Acción limpiadora del jabón','7. — Biomoléculas de Interés Biológico e','Q5-07-10',''),
('db67d3e1-3ef7-4a19-b9c5-a7dc8cb44ff5','quimica',5,'Monómero y polímero','Define monómero y polímero.','1. Monómero: molécula pequeña de bajo peso molecular que puede unirse repetidamente; Polímero: macromolécula formada por repetición de unidades monoméricas.
Resultado final: Monómero: unidad base; Polímero: macromolécula repetitiva.',3,1,'Nivel 1: Monómero y polímero','8. — Polímeros Sintéticos y Nuevos Materiales','Q5-08-01',''),
('b77a440f-9bdc-4259-9d20-90a76bdf35b8','quimica',5,'Polimerización por adición vs. condensación','Distingue polimerización por adición de polimerización por condensación.','Adición: monómeros se unen sin pérdida de moléculas pequeñas (ej. etileno → polietileno);
Condensación: se une eliminando moléculas pequeñas como H2O o HCl.
Resultado final: Adición: sin subproducto pequeño; Condensación: elimina molécula pequeña.',3,2,'Nivel 2: Polimerización por adición vs. condensación','8. — Polímeros Sintéticos y Nuevos Materiales','Q5-08-02',''),
('3aabf623-b4bf-4bc9-8ff9-446b8b78ea35','quimica',5,'Ejemplos de plásticos comunes','Menciona tres polímeros sintéticos de uso común.','Polietileno (PE), polipropileno (PP), policloruro de vinilo (PVC), poliestireno (PS) o tereftalato de polietileno (PET).
Resultado final: Polietileno, polipropileno y PVC (o PET).',3,3,'Nivel 3: Ejemplos de plásticos comunes','8. — Polímeros Sintéticos y Nuevos Materiales','Q5-08-03',''),
('c20a3ed4-8c7d-446f-9abd-99fb84fc51d1','quimica',5,'Elastómeros','¿Qué propiedad mecánica distingue a un elastómero?','Gran elasticidad: puede estirarse notablemente y recuperar su forma original al cesar el esfuerzo.
Resultado final: Alta elasticidad reversible.',3,4,'Nivel 4: Elastómeros','8. — Polímeros Sintéticos y Nuevos Materiales','Q5-08-04',''),
('74dce678-1821-417c-a2cd-e74fb08fd3f0','quimica',5,'Impacto ambiental de plásticos persistentes','¿Por qué los plásticos convencionales representan un reto ambiental al disponerse inadecuadamente?','Su degradación natural es muy lenta, acumulándose en ecosistemas terrestres y acuáticos y fragmentándose en microplásticos.
Resultado final: Persistencia ambiental y acumulación/microplásticos.',3,5,'Nivel 5: Impacto ambiental de plásticos persistentes','8. — Polímeros Sintéticos y Nuevos Materiales','Q5-08-05',''),
('285e7928-a017-4f31-9a69-e56a51080543','quimica',5,'Economía circular y reciclaje','¿Cómo contribuye la separación y reciclaje de plásticos en la economía circular?','Reincorpora materiales al ciclo productivo, reduciendo extracción de recursos vírgenes y volumen de residuos.
Resultado final: Reincorpora materiales y reduce residuos/extracción.',3,6,'Nivel 6: Economía circular y reciclaje','8. — Polímeros Sintéticos y Nuevos Materiales','Q5-08-06',''),
('416cb8f4-95ca-4bb3-bf6b-bee8949e88e5','quimica',5,'Monómero del polietileno','¿De qué monómero sencillo se obtiene el polietileno?','Del etileno / eteno (CH2=CH2).
Resultado final: Etileno / eteno (C2H4).',3,1,'Nivel 1: Monómero del polietileno','8. — Polímeros Sintéticos y Nuevos Materiales','Q5-08-07',''),
('0317ff16-7aba-4c84-b11d-6498f011b445','quimica',5,'Fibras sintéticas','¿Qué caracteriza a los polímeros utilizados como fibras textiles?','Cadenas lineales orientadas con alta resistencia a la tracción y flexibilidad adecuada para hilado/tejido.
Resultado final: Cadenas orientadas de alta resistencia e hilabilidad.',3,2,'Nivel 2: Fibras sintéticas','8. — Polímeros Sintéticos y Nuevos Materiales','Q5-08-08',''),
('079abc66-9320-415c-83f9-a762123a0a5c','quimica',5,'Alternativas biodegradables','¿Qué ventaja ambiental busca un material biodegradable frente a uno no biodegradable?','Que pueda ser descompuesto por microorganismos en condiciones ambientales adecuadas en un plazo menor sin persistencia nociva.
Resultado final: Degradación microbiana más rápida.',3,3,'Nivel 3: Alternativas biodegradables','8. — Polímeros Sintéticos y Nuevos Materiales','Q5-08-09',''),
('d74b5b7c-1d52-4747-849a-89a50f07c5d8','quimica',5,'Termoplásticos','¿Qué ocurre típicamente con un termoplástico al calentarse?','Se ablanda y puede moldearse por calor, solidificando al enfriar (permitiendo reprocesado térmico).
Resultado final: Se ablanda con el calor y endurece al enfriar. Tercer Momento: Unidad 9 — Química Ambiental, Energética y Socioproductiva',3,4,'Nivel 4: Termoplásticos','8. — Polímeros Sintéticos y Nuevos Materiales','Q5-08-10',''),
('06f272b3-1d55-4b1c-a81e-2a6e95492dc0','quimica',5,'Lluvia ácida','¿Qué emisiones atmosféricas se asocian principalmente con la formación de lluvia ácida?','Óxidos de azufre (SOx) y óxidos de nitrógeno (NOx) que reaccionan en la atmósfera formando ácidos.
Resultado final: Óxidos de azufre (SOx) y de nitrógeno (NOx).',3,1,'Nivel 1: Lluvia ácida','9. — Química Ambiental, Energética y','Q5-09-01',''),
('2cac643d-e578-4cd7-a641-9a1dd40cc67e','quimica',5,'Efecto invernadero','¿Cuál es el papel físico de los gases de efecto invernadero?','Absorben y reemiten parte de la radiación infrarroja saliente de la Tierra, regulando la temperatura atmosférica.
Resultado final: Retienen/reemiten radiación infrarroja térmica.',3,2,'Nivel 2: Efecto invernadero','9. — Química Ambiental, Energética y','Q5-09-02',''),
('e10f17e0-3daa-4eda-8b44-2dd714b5135e','quimica',5,'Principios de química verde','Menciona dos objetivos centrales de la química verde.','Prevenir residuos en vez de tratarlos después y diseñar procesos/productos más seguros y eficientes con menor toxicidad.
Resultado final: Prevenir residuos y reducir toxicidad/peligrosidad.',3,3,'Nivel 3: Principios de química verde','9. — Química Ambiental, Energética y','Q5-09-03',''),
('a9ee48b2-9f43-4996-83e7-2a90770c96c4','quimica',5,'Ciclos biogeoquímicos','¿Por qué son importantes ciclos como los del carbono, nitrógeno o agua?','Reciclan elementos esenciales entre la atmósfera, hidrosfera, litosfera y biosfera sosteniendo los ecosistemas.
Resultado final: Circulación y renovación de elementos esenciales.',3,4,'Nivel 4: Ciclos biogeoquímicos','9. — Química Ambiental, Energética y','Q5-09-04',''),
('7cb4eab7-5ae3-4b99-9376-02b76d20940e','quimica',5,'Calidad del agua','¿Qué implica evaluar la calidad del agua?','Analizar parámetros físicos, químicos y microbiológicos (pH, sólidos, oxígeno disuelto, contaminantes) según su uso previsto.
Resultado final: Medir parámetros físicos, químicos y biológicos.',3,5,'Nivel 5: Calidad del agua','9. — Química Ambiental, Energética y','Q5-09-05',''),
('48f2fbd9-ad79-4fd9-ae6d-41e038504cc8','quimica',5,'Contaminación atmosférica','Menciona un contaminante atmosférico de combustión incompleta.','Monóxido de carbono (CO) o material particulado/hollín.
Resultado final: Monóxido de carbono (CO) o material particulado.',3,6,'Nivel 6: Contaminación atmosférica','9. — Química Ambiental, Energética y','Q5-09-06',''),
('9ee16a8a-446d-41ae-812f-95c3ec8d46bc','quimica',5,'Fuentes de energía sustentables','¿Qué ventaja ambiental tienen las fuentes renovables frente a combustibles fósiles en generación eléctrica?','Menor o nula emisión directa de gases de efecto invernadero durante su operación y disponibilidad renovable.
Resultado final: Menores emisiones operativas y recurso renovable.',3,1,'Nivel 1: Fuentes de energía sustentables','9. — Química Ambiental, Energética y','Q5-09-07',''),
('63671360-ea8b-4f8f-96d6-41b82af1486a','quimica',5,'Tratamiento de aguas','¿Por qué se tratan las aguas residuales antes de descargarlas o reutilizarlas?','Para reducir materia orgánica, contaminantes químicos y patógenos, protegiendo cuerpos receptores y salud pública.
Resultado final: Reducir contaminantes y proteger ecosistemas/salud.',3,2,'Nivel 2: Tratamiento de aguas','9. — Química Ambiental, Energética y','Q5-09-08',''),
('f3f87ff1-8940-44e0-a3af-141f286b0a78','quimica',5,'Proyecto socioproductivo','¿Cómo se integra la química en un proyecto socioproductivo comunitario?','Aplicando conocimientos químicos y de seguridad para resolver necesidades locales (agua, insumos, residuos, energía) de forma sostenible.
Resultado final: Solución técnica y segura a necesidades locales.',3,3,'Nivel 3: Proyecto socioproductivo','9. — Química Ambiental, Energética y','Q5-09-09',''),
('db167c80-1345-4665-8415-60e491852990','quimica',5,'Eficiencia energética','¿Qué significa mejorar la eficiencia energética en un proceso?','Obtener el mismo o mayor servicio útil con menor consumo energético o menores pérdidas térmicas/eléctricas.
Resultado final: Mayor utilidad por unidad de energía consumida.',3,4,'Nivel 4: Eficiencia energética','9. — Química Ambiental, Energética y','Q5-09-10',''),
('5b97d7e3-3368-4b5f-8d9c-5be73d7fa121','quimica',6,'Reacción exotérmica vs. endotérmica (ΔH)','Si una reacción tiene ΔH = −250 kJ, ¿es exotérmica o endotérmica?','ΔH negativo indica liberación de calor del sistema hacia los alrededores → reacción exotérmica.
Resultado final: Exotérmica (libera 250 kJ).',1,1,'Nivel 1: Reacción exotérmica vs. endotérmica (ΔH)','1. — Termoquímica y Balances Energéticos','Q6-01-01',''),
('b1cb6434-17d9-4717-abe3-072e33c20425','quimica',6,'Reacción endotérmica','¿Qué signo tiene ΔH cuando un proceso absorbe calor a presión constante?','Al absorber energía térmica del entorno a presión constante, ΔH > 0 (positivo).
Resultado final: Positivo (ΔH > 0).',1,2,'Nivel 2: Reacción endotérmica','1. — Termoquímica y Balances Energéticos','Q6-01-02',''),
('185746ec-69e1-41f0-9eb2-ac5a91c4e811','quimica',6,'Ley de Hess — suma de entalpías','Si la etapa 1 tiene ΔH1 = −120 kJ y la etapa 2 tiene ΔH2 = −80 kJ, halla ΔHtotal de la reacción global.','Por Ley de Hess, la entalpía es función de estado: ΔHtotal = −120 + (−80) = −200 kJ.
Resultado final: ΔHtotal = −200 kJ.',1,3,'Nivel 3: Ley de Hess — suma de entalpías','1. — Termoquímica y Balances Energéticos','Q6-01-03',''),
('f1e1dbf3-e813-4ffb-a035-72b5a458a1b2','quimica',6,'Entalpía estándar de reacción desde formación','Si ∑ΔH°f(productos) = −400 kJ y ∑ΔH°f(reactivos) = −150 kJ, halla ΔH°rxn = ∑ΔH°f(prod) − ∑ΔH°f(reac).','ΔH°rxn = −400 − (−150) = −400 + 150 = −250 kJ.
Resultado final: ΔH°rxn = −250 kJ.',1,4,'Nivel 4: Entalpía estándar de reacción desde formación','1. — Termoquímica y Balances Energéticos','Q6-01-04',''),
('0bcc9037-7fd5-4101-b7c6-7456b764ab5d','quimica',6,'Calorimetría sencilla (Q = m · c · ΔT)','En un calorímetro, 100 g de agua (c = 4,18 J/(g·°C)) suben 5 °C. Calcula Q absorbido por el agua.','Q = 100 × 4,18 × 5 = 2.090 J (2,09 kJ).
Resultado final: Q = 2.090 J (2,09 kJ).',1,5,'Nivel 5: Calorimetría sencilla (Q = m · c · ΔT)','1. — Termoquímica y Balances Energéticos','Q6-01-05',''),
('9e99bb2c-fbe2-432e-a37f-f39bcf7c1c21','quimica',6,'Poder calorífico de combustible','Un combustible libera 40 kJ al quemar 2 g. Halla su poder calorífico másico en kJ/g.','Poder calorífico = 40 kJ / 2 g = 20 kJ/g.
Resultado final: 20 kJ/g.',1,6,'Nivel 6: Poder calorífico de combustible','1. — Termoquímica y Balances Energéticos','Q6-01-06','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('f94d3084-b10e-4003-b90b-4a501d4dd452','quimica',6,'Sistemas termodinámicos','Distingue sistema abierto, cerrado y aislado.','Abierto: intercambia materia y energía con el entorno; Cerrado: intercambia energía pero no materia;
Aislado: no intercambia ni materia ni energía.
Resultado final: Abierto (masa+energía), Cerrado (energía), Aislado (ninguno).',1,1,'Nivel 1: Sistemas termodinámicos','1. — Termoquímica y Balances Energéticos','Q6-01-07',''),
('6f65f68f-8b9d-4bfb-8f69-fd84628e3079','quimica',6,'Inversión de ecuación en Ley de Hess','Si A → B tiene ΔH = +60 kJ, ¿cuál es ΔH para la reacción inversa B → A?','Al invertir una ecuación termoquímica, cambia el signo de ΔH manteniendo su magnitud: −60 kJ.
Resultado final: −60 kJ.',1,2,'Nivel 2: Inversión de ecuación en Ley de Hess','1. — Termoquímica y Balances Energéticos','Q6-01-08',''),
('812865f4-6d02-4801-8b9c-78203d1294c8','quimica',6,'Principio de Le Chatelier — concentración','En un sistema en equilibrio, ¿hacia dónde tiende a desplazarse el equilibrio si se añade más reactivo?','Hacia el lado donde se consume parte del reactivo añadido (hacia los productos).
Resultado final: Hacia los productos (directa).',1,3,'Nivel 3: Principio de Le Chatelier — concentración','3. — Equilibrio Químico y Equilibrio Ácido-Base','Q6-03-03',''),
('c3db26a2-0036-431e-acf5-3287959e6745','quimica',6,'Multiplicación de ecuación en Ley de Hess','Si para 1 mol tiene ΔH = −100 kJ, ¿cuál es ΔH al duplicar los coeficientes estequiométricos?','La entalpía es extensiva: al multiplicar la ecuación por 2, ΔH se multiplica por 2 → −200 kJ.
Resultado final: −200 kJ.',1,3,'Nivel 3: Multiplicación de ecuación en Ley de Hess','1. — Termoquímica y Balances Energéticos','Q6-01-09',''),
('7ca9a651-552c-4ca3-9581-410837e8e4d4','quimica',6,'Entalpía estándar de formación de elemento','Por convenio estándar, ¿cuál es ΔH°f para un elemento en su estado estándar más estable (ej. O2(g))?','Por definición termoquímica estándar, ΔH°f = 0 kJ/mol.
Resultado final: 0 kJ/mol. Primer Momento: Unidad 2 — Cinética Química y Catálisis',1,4,'Nivel 4: Entalpía estándar de formación de elemento','1. — Termoquímica y Balances Energéticos','Q6-01-10',''),
('e1b9ac4e-4933-4a56-aaae-9419f1ea1313','quimica',6,'Velocidad media de reacción','La concentración de un reactivo disminuye en Δ[A] = 0,20 mol/L en Δt = 10 s. Halla rapidez media | Δ[A]| / Δt.','v = 0,20 mol/L / 10 s = 0,020 mol/(L·s).
Resultado final: 0,020 mol/(L·s).',1,1,'Nivel 1: Velocidad media de reacción','2. — Cinética Química y Catálisis','Q6-02-01',''),
('c843dec2-9bb6-46c3-a19a-f14c2b92175a','quimica',6,'Teoría de colisiones y energía de activación','¿Qué dos condiciones clave requiere una colisión molecular para ser efectiva (producir reacción)?','Energía cinética suficiente (igual o mayor a la energía de activación Ea) y orientación geométrica favorable.
Resultado final: Energía ≥ Ea y orientación adecuada.',1,2,'Nivel 2: Teoría de colisiones y energía de activación','2. — Cinética Química y Catálisis','Q6-02-02',''),
('e22916bf-d898-4c08-a93b-7646d98464bb','quimica',6,'Efecto de la temperatura','¿Por qué suele aumentar la velocidad de reacción al elevar la temperatura?','Aumenta la energía cinética promedio de las partículas, la frecuencia de choques y la fracción de moléculas que superan Ea.
Resultado final: Mayor frecuencia y fracción de choques con energía ≥ Ea.',1,3,'Nivel 3: Efecto de la temperatura','2. — Cinética Química y Catálisis','Q6-02-03',''),
('b14e7987-30c3-4c45-a186-86859513c085','quimica',6,'Acción de un catalizador','¿Cómo acelera un catalizador una reacción sin consumirse permanentemente?','Proporciona un mecanismo/ruta alternativa con menor energía de activación Ea.
Resultado final: Reduce la energía de activación (ruta alternativa).',1,4,'Nivel 4: Acción de un catalizador','2. — Cinética Química y Catálisis','Q6-02-04',''),
('3e992f25-e04f-4043-ba5f-09820e7f9324','quimica',6,'Superficie de contacto','¿Por qué un sólido pulverizado reacciona más rápido que un bloque compacto de igual masa en un fluido?','Porque ofrece mayor área superficial expuesta al contacto con el otro reactivo.
Resultado final: Mayor superficie de contacto expuesta.',1,5,'Nivel 5: Superficie de contacto','2. — Cinética Química y Catálisis','Q6-02-05',''),
('37db0ac5-46c4-479a-9f29-23e15671ac0b','quimica',6,'Ley de velocidad y orden de reacción','En v = k[A]2, ¿cuál es el orden de reacción respecto a A?','El exponente de [A] en la ley de velocidad es 2 → segundo orden respecto a A.
Resultado final: Orden 2 respecto a A.',1,6,'Nivel 6: Ley de velocidad y orden de reacción','2. — Cinética Química y Catálisis','Q6-02-06',''),
('b8456514-69f0-4795-8c45-277a3be14c5d','quimica',6,'Efecto de duplicar concentración en primer orden','Si v = k[A] y [A] se duplica a T constante, ¿por qué factor cambia v?','vnueva = k(2[A]) = 2·vinicial.
Resultado final: Se duplica (2v).',1,1,'Nivel 1: Efecto de duplicar concentración en primer orden','2. — Cinética Química y Catálisis','Q6-02-07',''),
('a8930faf-1536-429a-b94e-2b9494eecf28','quimica',6,'Catalizador homogéneo vs. heterogéneo','Distingue catálisis homogénea de heterogénea.','Homogénea: catalizador en la misma fase que los reactivos; Heterogénea: en distinta fase (ej.
catalizador sólido en fase gaseosa/líquida).
Resultado final: Homogénea: misma fase; Heterogénea: distinta fase.',1,2,'Nivel 2: Catalizador homogéneo vs. heterogéneo','2. — Cinética Química y Catálisis','Q6-02-08',''),
('568e1934-c671-42df-9889-ceb14d851600','quimica',6,'Equivalente electroquímico / faraday','¿A qué equivale aproximadamente la constante de Faraday (F) en coulombs por mol de electrones?','F ≈ 96.485 C/mol (aproximadamente 96.500 C/mol).
Resultado final: F ≈ 96.500 C/mol e−.',2,1,'Nivel 1: Equivalente electroquímico / faraday','5. — Electrólisis, Corrosión y Protección','Q6-05-07',''),
('7a21fd46-0bc3-4203-b610-e78cf1d37cfc','quimica',6,'Constante de velocidad k','¿De qué depende principalmente la constante específica de velocidad k en una reacción dada?','Depende de la temperatura (y de la presencia de catalizador), no de las concentraciones iniciales.
Resultado final: De la temperatura (y catalizador).',1,3,'Nivel 3: Constante de velocidad k','2. — Cinética Química y Catálisis','Q6-02-09',''),
('69a60be9-9172-414a-8522-ea4e110ff03d','quimica',6,'Conservación del catalizador','¿Modifica un catalizador la entalpía neta ΔH de la reacción global?','No; ΔH depende de los estados inicial y final, no de la energía de activación de la ruta.
Resultado final: No altera ΔH. Primer Momento: Unidad 3 — Equilibrio Químico y Equilibrio Ácido-Base',1,4,'Nivel 4: Conservación del catalizador','2. — Cinética Química y Catálisis','Q6-02-10',''),
('427aec88-6a97-4168-97ce-f07b60d036f7','quimica',6,'Expresión de constante de equilibrio Kc','Para aA + bB ⇌ cC + dD (en fase homogénea/solución), escribe la expresión de Kc.','Productos elevados a sus coeficientes entre reactivos elevados a los suyos: Kc = ([C]c[D]d) / ([A]a[B]b).
Resultado final: Kc = ([C]c[D]d)/([A]a[B]b).',1,1,'Nivel 1: Expresión de constante de equilibrio Kc','3. — Equilibrio Químico y Equilibrio Ácido-Base','Q6-03-01',''),
('d38414e8-c141-4210-8b71-2570fd474997','quimica',6,'Cálculo numérico de Kc','En equilibrio, [A] = 2 M, [B] = 1 M y [C] = 4 M para A + B ⇌ 2C. Halla Kc.','Kc = [C]2 / ([A][B]) = 42 / (2 × 1) = 16 / 2 = 8.
Resultado final: Kc = 8.',1,2,'Nivel 2: Cálculo numérico de Kc','3. — Equilibrio Químico y Equilibrio Ácido-Base','Q6-03-02',''),
('f9404a1f-21cb-4384-b94c-0cd6233dbc37','quimica',6,'Cálculo de pH a partir de [H+]','Si [H+] = 1 × 10−3 M, calcula pH = −log10[H+].','pH = −log10(10−3) = −(−3) = 3 (disolución ácida).
Resultado final: pH = 3 (ácida).',1,4,'Nivel 4: Cálculo de pH a partir de [H+]','3. — Equilibrio Químico y Equilibrio Ácido-Base','Q6-03-04',''),
('662be8b3-e433-45c7-a3f6-cd6941a6e063','quimica',6,'Relación pH + pOH = 14 (a 25 °C)','Si a 25 °C una disolución tiene pOH = 4, halla su pH.','pH = 14 − pOH = 14 − 4 = 10 (disolución básica).
Resultado final: pH = 10 (básica).',1,5,'Nivel 5: Relación pH + pOH = 14 (a 25 °C)','3. — Equilibrio Químico y Equilibrio Ácido-Base','Q6-03-05',''),
('e53b5866-73f6-423a-ad5f-4de27db3ad42','quimica',6,'Ácidos y bases — Brønsted-Lowry','Según Brønsted-Lowry, ¿qué es un ácido y qué es una base?','Ácido: donador de protones (H+); Base: aceptor de protones (H+).
Resultado final: Ácido dona H+; Base acepta H+.',1,6,'Nivel 6: Ácidos y bases — Brønsted-Lowry','3. — Equilibrio Químico y Equilibrio Ácido-Base','Q6-03-06',''),
('adc852e0-ff00-4e74-a67a-69373f3fbeaa','quimica',6,'Equilibrio dinámico','¿Por qué se llama equilibrio químico "dinámico"?','Porque las reacciones directa e inversa continúan ocurriendo a igual velocidad, manteniendo constantes las concentraciones macroscópicas.
Resultado final: vdirecta = vinversa con procesos activos.',1,1,'Nivel 1: Equilibrio dinámico','3. — Equilibrio Químico y Equilibrio Ácido-Base','Q6-03-07',''),
('542c4708-828d-409b-80f1-9c0b6f53d92b','quimica',6,'Solución amortiguadora (buffer)','¿Cuál es la función característica de una solución amortiguadora (buffer)?','Resistir cambios bruscos de pH al añadir cantidades moderadas de ácido o base.
Resultado final: Estabilizar el pH ante adiciones moderadas.',1,2,'Nivel 2: Solución amortiguadora (buffer)','3. — Equilibrio Químico y Equilibrio Ácido-Base','Q6-03-08',''),
('ba808900-dbef-49d5-91bf-445494cf07bc','quimica',6,'Titulación ácido-base — punto de equivalencia','En una titulación de HCl con NaOH (1:1), ¿qué significa alcanzar el punto de equivalencia?','Que la cantidad estequiométrica de base añadida equivale exactamente a la cantidad de ácido presente (nNaOH = nHCl).
Resultado final: Equivalencia estequiométrica entre titulante y analito.',1,3,'Nivel 3: Titulación ácido-base — punto de equivalencia','3. — Equilibrio Químico y Equilibrio Ácido-Base','Q6-03-09',''),
('2624c5d7-d8bb-446c-847b-4a6849384807','quimica',6,'Ácido fuerte vs. débil','¿Qué diferencia básica existe entre un ácido fuerte y uno débil en disolución acuosa diluida?','El ácido fuerte se ioniza/disocia prácticamente por completo; el débil solo se ioniza parcialmente en equilibrio.
Resultado final: Fuerte: ionización completa; Débil: parcial. Segundo Momento: Unidad 4 — Reacciones Redox y Celdas Galvánicas',1,4,'Nivel 4: Ácido fuerte vs. débil','3. — Equilibrio Químico y Equilibrio Ácido-Base','Q6-03-10',''),
('3b9fac98-82b2-4a83-8f0b-2bf83fd5b72d','quimica',6,'Oxidación vs. reducción','Define oxidación y reducción en términos de electrones y estado de oxidación.','Oxidación: pérdida de electrones (aumento de E.O.); Reducción: ganancia de electrones (disminución de E.O.).
Resultado final: Oxidación pierde e− (sube E.O.); Reducción gana e− (baja E.O.).',2,1,'Nivel 1: Oxidación vs. reducción','4. — Reacciones Redox y Celdas Galvánicas','Q6-04-01',''),
('e25d3690-59c6-4def-a0bd-f9ed89b80cf1','quimica',6,'Ánodo y cátodo en celda galvánica','¿Qué ocurre en el ánodo y qué en el cátodo de una celda galvánica?','En el ánodo ocurre la oxidación; en el cátodo ocurre la reducción.
Resultado final: Ánodo: oxidación; Cátodo: reducción.',2,2,'Nivel 2: Ánodo y cátodo en celda galvánica','4. — Reacciones Redox y Celdas Galvánicas','Q6-04-02',''),
('df817bc3-227c-48d5-8f2e-d89d35f92a34','quimica',6,'Agente oxidante y reductor','¿Cómo actúa un agente oxidante sobre otra especie?','Acepta electrones (oxida a la otra especie) y él mismo se reduce.
Resultado final: Oxida a otra especie y se reduce.',2,4,'Nivel 4: Agente oxidante y reductor','4. — Reacciones Redox y Celdas Galvánicas','Q6-04-04',''),
('5f0980b4-7aee-4721-8aed-5e430947e737','quimica',6,'Método ion-electrón — ajuste de oxígeno en medio ácido','En medio ácido, ¿con qué especie se balancean los átomos de oxígeno en una semirreacción?','Añadiendo moléculas de H2O al lado deficiente en oxígeno.
Resultado final: Añadiendo H2O.',2,5,'Nivel 5: Método ion-electrón — ajuste de oxígeno en medio ácido','4. — Reacciones Redox y Celdas Galvánicas','Q6-04-05',''),
('e5927639-2c96-433f-b609-6e0cda2cf0d4','quimica',6,'Ajuste de hidrógeno en medio ácido','Tras balancear O con H2O en medio ácido, ¿cómo se balancean los átomos de hidrógeno?','Añadiendo iones H+ al lado donde falten hidrógenos.
Resultado final: Añadiendo H+.',2,6,'Nivel 6: Ajuste de hidrógeno en medio ácido','4. — Reacciones Redox y Celdas Galvánicas','Q6-04-06',''),
('a7c78425-f07f-4bea-8eb6-47f792288d7e','quimica',6,'Espontaneidad y E°celda','En condiciones estándar, ¿qué indica un valor positivo de E°celda?','Que la reacción redox directa en la celda es espontánea en condiciones estándar.
Resultado final: Proceso redox espontáneo en condiciones estándar.',2,1,'Nivel 1: Espontaneidad y E°celda','4. — Reacciones Redox y Celdas Galvánicas','Q6-04-07',''),
('ff9fc029-a66b-4d8e-bb54-8459b0624f41','quimica',6,'Función del puente salino','¿Cuál es el papel del puente salino en una celda galvánica de dos semiceldas?','Cierra el circuito eléctrico permitiendo la migración de iones para mantener la neutralidad eléctrica en las semiceldas.
Resultado final: Mantiene neutralidad iónica y cierra circuito.',2,2,'Nivel 2: Función del puente salino','4. — Reacciones Redox y Celdas Galvánicas','Q6-04-08',''),
('efa93bf9-99e5-4bd7-957a-f7b00f555af1','quimica',6,'Ecuación de Nernst — noción','¿Para qué sirve la ecuación de Nernst en electroquímica?','Permite calcular el potencial de celda o semicelda fuera de condiciones estándar en función de temperatura y concentraciones/actividades.
Resultado final: Potencial fuera de condiciones estándar.',2,3,'Nivel 3: Ecuación de Nernst — noción','4. — Reacciones Redox y Celdas Galvánicas','Q6-04-09',''),
('cac1c3e2-6a68-4b20-8a31-0d13b7767245','quimica',6,'Sentido de electrones en circuito externo','En una celda galvánica, ¿hacia qué electrodo fluyen los electrones por el conductor externo?','Desde el ánodo (donde se liberan por oxidación) hacia el cátodo (donde se consumen por reducción).
Resultado final: Del ánodo hacia el cátodo. Segundo Momento: Unidad 5 — Electrólisis, Corrosión y Protección',2,4,'Nivel 4: Sentido de electrones en circuito externo','4. — Reacciones Redox y Celdas Galvánicas','Q6-04-10',''),
('33e44fbf-aeb8-40a0-8f8b-c0b2845202c9','quimica',6,'Carga eléctrica en electrólisis (Q = I · t)','Circula corriente constante de 2 A durante 300 s en una celda electrolítica. Halla carga Q.','Q = 2 A × 300 s = 600 C.
Resultado final: Q = 600 C.',2,1,'Nivel 1: Carga eléctrica en electrólisis (Q = I · t)','5. — Electrólisis, Corrosión y Protección','Q6-05-01',''),
('475b84b3-32c5-4424-9a0c-5a257865897c','quimica',6,'Primera Ley de Faraday — masa depositada (m = (M · I · t) / (n · F))','Si (M / (n·F)) ≈ 3,29 × 10−4 g/C para Cu2+ y pasa Q = 1.000 C, estima la masa depositada.','m ≈ (3,29 × 10−4 g/C) × 1.000 C = 0,329 g.
Resultado final: m ≈ 0,329 g de Cu.',2,2,'Nivel 2: Primera Ley de Faraday — masa depositada (m = (M · I · t) / (n · F))','5. — Electrólisis, Corrosión y Protección','Q6-05-02',''),
('4a3010bc-aad5-463a-bebd-4917e2ed6614','quimica',6,'Celda electrolítica vs. galvánica','¿Cuál es la diferencia fundamental respecto al uso/generación de energía eléctrica entre celda electrolítica y galvánica?','La celda galvánica produce energía eléctrica a partir de una reacción espontánea; la electrolítica consume energía eléctrica externa para forzar una reacción no espontánea.
Resultado final: Galvánica genera electricidad; Electrolítica la consume.',2,3,'Nivel 3: Celda electrolítica vs. galvánica','5. — Electrólisis, Corrosión y Protección','Q6-05-03',''),
('049f7b9f-9aad-4946-960a-326d4100e91e','quimica',6,'Corrosión metálica','¿Qué es la corrosión electroquímica de un metal como el hierro en presencia de humedad y oxígeno?','El deterioro degradativo del metal mediante procesos anódicos y catódicos facilitados por un electrolito/humedad y oxígeno.
Resultado final: Deterioro metálico por procesos electroquímicos.',2,4,'Nivel 4: Corrosión metálica','5. — Electrólisis, Corrosión y Protección','Q6-05-04',''),
('90700db0-4767-4f25-acac-d1b2570454d7','quimica',6,'Protección catódica','¿En qué consiste la protección catódica de una estructura metálica?','En convertir la estructura a proteger en cátodo (mediante ánodo de sacrificio más activo o corriente impresa) para suprimir su oxidación anódica.
Resultado final: Hacer cátodo a la estructura para evitar su oxidación.',2,5,'Nivel 5: Protección catódica','5. — Electrólisis, Corrosión y Protección','Q6-05-05',''),
('f64eb813-da33-4683-a6a3-e46ba4828a76','quimica',6,'Recubrimientos y anodizado','¿Cómo protegen recubrimientos o anodizado frente a la corrosión?','Crean una barrera física/química que aísla la superficie metálica del agua, oxígeno y agentes agresivos.
Resultado final: Actúan como barrera protectora frente al medio.',2,6,'Nivel 6: Recubrimientos y anodizado','5. — Electrólisis, Corrosión y Protección','Q6-05-06',''),
('1e1986f4-50b2-45e8-befa-efef8c8a0d3c','quimica',6,'Galvanoplastia','¿Qué aplicación técnica tiene la galvanoplastia?','Depositar recubrimientos metálicos delgados y adherentes sobre una pieza conductora mediante electrólisis.
Resultado final: Recubrimiento metálico electrolítico sobre piezas.',2,2,'Nivel 2: Galvanoplastia','5. — Electrólisis, Corrosión y Protección','Q6-05-08',''),
('e21f2003-784b-4209-aaee-aa27c3151388','quimica',6,'Ánodo de sacrificio','¿Qué característica debe tener un ánodo de sacrificio conectado a hierro/acero?','Debe ser un metal más anódico/reactivo (menor potencial de reducción, como zinc o magnesio) que se corroe preferentemente.
Resultado final: Metal más activo/anódico que el hierro (ej. Zn o Mg).',2,3,'Nivel 3: Ánodo de sacrificio','5. — Electrólisis, Corrosión y Protección','Q6-05-09',''),
('e8180871-36de-4257-b713-a0f246dce126','quimica',6,'Dependencia de masa electrolizada con corriente y tiempo','Si se duplica el tiempo t a igual corriente I y electrolito, ¿cómo cambia la masa depositada?','Como m ∝ Q = I·t, al duplicar t se duplica la masa depositada.
Resultado final: Se duplica (2m). Segundo Momento: Unidad 6 — Química Analítica y Control de Calidad',2,4,'Nivel 4: Dependencia de masa electrolizada con corriente y tiempo','5. — Electrólisis, Corrosión y Protección','Q6-05-10',''),
('63674c1a-203f-4bfd-9fab-32662448ba7b','quimica',6,'Partes por millón (ppm) en disolución acuosa diluida','Una muestra de 1 kg (1 L) de agua contiene 5 mg de soluto. Halla su concentración en ppm (mg/kg ≈ mg/L).','5 mg / 1 kg = 5 ppm.
Resultado final: 5 ppm.',2,1,'Nivel 1: Partes por millón (ppm) en disolución acuosa diluida','6. — Química Analítica y Control de Calidad','Q6-06-01',''),
('ebe2f3b5-907e-4305-8a3e-077039aa5e2b','quimica',6,'Normalidad para ácido monoprótico (N = M · eq)','¿Cuál es la normalidad de una disolución 0,5 M de HCl (1 equivalente H+ por mol)?','N = 0,5 mol/L × 1 eq/mol = 0,5 N.
Resultado final: 0,5 N.',2,2,'Nivel 2: Normalidad para ácido monoprótico (N = M · eq)','6. — Química Analítica y Control de Calidad','Q6-06-02',''),
('8333a8d8-d0c6-4f4c-9895-9982d53b671c','quimica',6,'Normalidad para H2SO4 en reacción ácido-base total','Para H2SO4 (2 H+ reemplazables), ¿cuál es la normalidad de una disolución 0,25 M?','N = 0,25 M × 2 eq/mol = 0,5 N.
Resultado final: 0,5 N.',2,3,'Nivel 3: Normalidad para H2SO4 en reacción ácido-base total','6. — Química Analítica y Control de Calidad','Q6-06-03',''),
('7cee6c2b-d487-42b8-9683-6952ecd60165','quimica',6,'Dilución de disoluciones (C1 · V1 = C2 · V2)','Se toman 20 mL de disolución 1,0 M y se diluyen a 100 mL. Halla la molaridad final C2.','1,0 × 20 = C2 × 100 → 20 = 100C2 → C2 = 0,2 M.
Resultado final: C2 = 0,2 M.',2,4,'Nivel 4: Dilución de disoluciones (C1 · V1 = C2 · V2)','6. — Química Analítica y Control de Calidad','Q6-06-04',''),
('2ecda3d4-f192-497e-b3fc-28541827f171','quimica',6,'Análisis gravimétrico vs. volumétrico','Distingue análisis gravimétrico de análisis volumétrico.','1. Gravimétrico: determina cantidad por medición precisa de masa (ej. precipitado seco); Volumétrico: mide volumen de reactivo valorante de concentración conocida.
Resultado final: Gravimétrico: masa; Volumétrico: volumen de valorante.',2,5,'Nivel 5: Análisis gravimétrico vs. volumétrico','6. — Química Analítica y Control de Calidad','Q6-06-05',''),
('1d3345bd-eecb-47fc-af39-0486d0657666','quimica',6,'Estandarización de disolución','¿Por qué se estandariza una disolución valorante?','Para determinar con precisión su concentración real frente a un patrón primario o estándar de referencia.
Resultado final: Determinar concentración exacta frente a patrón.',2,6,'Nivel 6: Estandarización de disolución','6. — Química Analítica y Control de Calidad','Q6-06-06',''),
('1b9ad69a-b6b3-4fb7-9b5b-1ae33b116502','quimica',6,'Hoja de Datos de Seguridad (FDS / MSDS)','¿Qué información esencial provee una Ficha/Hoja de Datos de Seguridad (FDS)?','Identificación del producto, peligros físicos/salud/ambientales, EPP, primeros auxilios, manipulación, almacenamiento y disposición de residuos.
Resultado final: Peligros, EPP, manejo, emergencias y residuos.',2,1,'Nivel 1: Hoja de Datos de Seguridad (FDS / MSDS)','6. — Química Analítica y Control de Calidad','Q6-06-07','')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('f337200a-84ac-4002-854f-fbf1fcf465e9','quimica',6,'Porcentaje en masa de analito en muestra','Una muestra de 5,0 g contiene 0,25 g de componente activo. Halla % en masa.','(0,25 / 5,0) × 100% = 5%.
Resultado final: 5% m/m.',2,2,'Nivel 2: Porcentaje en masa de analito en muestra','6. — Química Analítica y Control de Calidad','Q6-06-08',''),
('3147a3a2-e5dd-4652-8ce5-10e671a1c014','quimica',6,'Control de calidad','¿Cuál es el propósito del control de calidad en materias primas o formulaciones?','Verificar que el producto o insumo cumpla especificaciones técnicas y normativas exigidas antes de su uso o liberación.
Resultado final: Verificar cumplimiento de especificaciones técnicas.',2,3,'Nivel 3: Control de calidad','6. — Química Analítica y Control de Calidad','Q6-06-09',''),
('5f07440f-9c45-417d-b1d6-1dc3eea466ad','quimica',6,'Manejo seguro de residuos de laboratorio','¿Por qué no deben mezclarse indiscriminadamente residuos químicos incompatibles en un mismo recipiente?','Pueden generar reacciones violentas, gases tóxicos, calor o dificultar su tratamiento seguro.
Resultado final: Evitar reacciones peligrosas y facilitar tratamiento. Tercer Momento: Unidad 7 — Funciones Orgánicas y Reacciones Clave',2,4,'Nivel 4: Manejo seguro de residuos de laboratorio','6. — Química Analítica y Control de Calidad','Q6-06-10',''),
('e34a0f40-709c-45b1-b353-a99750718bad','quimica',6,'Identificación de grupo funcional','Identifica el grupo funcional principal en CH3CH2OH y en CH3COOH.','CH3CH2OH: grupo hidroxilo (−OH, alcohol); CH3COOH: grupo carboxilo (−COOH, ácido carboxílico).
Resultado final: Alcohol (−OH) y ácido carboxílico (−COOH).',3,1,'Nivel 1: Identificación de grupo funcional','7. — Funciones Orgánicas y Reacciones Clave','Q6-07-01',''),
('cc128b4d-8b31-4c0b-9e83-93a527e66f9b','quimica',6,'Esterificación','¿Qué productos se forman al reaccionar un ácido carboxílico con un alcohol?','Un éster y agua.
Resultado final: Éster y agua.',3,2,'Nivel 2: Esterificación','7. — Funciones Orgánicas y Reacciones Clave','Q6-07-02',''),
('22e8aca9-d6ab-4e1b-a9db-58464d3595c5','quimica',6,'Saponificación','¿Qué se obtiene al calentar una grasa/aceite con hidróxido de sodio (NaOH)?','Jabón sódico (sales de ácidos grasos) y glicerol.
Resultado final: Jabón sódico y glicerol.',3,3,'Nivel 3: Saponificación','7. — Funciones Orgánicas y Reacciones Clave','Q6-07-03',''),
('195fa051-e476-4983-bc32-b9a4e01c9e11','quimica',6,'Isomería geométrica (cis/trans)','¿En qué se diferencian los isómeros cis y trans de un alqueno disustituido?','En cis los grupos de referencia están del mismo lado del doble enlace; en trans están en lados opuestos.
Resultado final: Cis: mismo lado; Trans: lados opuestos.',3,4,'Nivel 4: Isomería geométrica (cis/trans)','7. — Funciones Orgánicas y Reacciones Clave','Q6-07-04',''),
('4ef804b6-8526-4edf-9d72-ec7cd45755bd','quimica',6,'Oxidación de alcohol secundario','¿Qué función orgánica se forma típicamente al oxidar un alcohol secundario?','Una cetona.
Resultado final: Cetona.',3,5,'Nivel 5: Oxidación de alcohol secundario','7. — Funciones Orgánicas y Reacciones Clave','Q6-07-05',''),
('ac36fff4-af07-405e-8932-fb8ad9324bf9','quimica',6,'Combustión de compuestos orgánicos','En combustión completa de un compuesto orgánico de C, H y O con O2, ¿cuáles son los productos habituales?','CO2 y H2O.
Resultado final: CO2 y H2O.',3,6,'Nivel 6: Combustión de compuestos orgánicos','7. — Funciones Orgánicas y Reacciones Clave','Q6-07-06',''),
('c773c6c6-9c08-4bce-bf27-2fa5718035a7','quimica',6,'Amidas a partir de derivados carboxílicos','¿Qué grupo caracteriza a una amida?','El grupo amida (−CON<), combinación de carbonilo y nitrógeno.
Resultado final: Grupo −CON<.',3,1,'Nivel 1: Amidas a partir de derivados carboxílicos','7. — Funciones Orgánicas y Reacciones Clave','Q6-07-07',''),
('5bb7ec70-4cba-47f8-a420-bdbbd9c4232f','quimica',6,'Aminas vs. amidas en nomenclatura/estructura','¿Cómo distinguir rápidamente una amina de una amida en una fórmula estructural?','La amida tiene el nitrógeno unido directamente a un carbono carbonílico (C=O); la amina no tiene C=O unido a ese N.
Resultado final: Amida tiene N unido a C=O; amina no.',3,2,'Nivel 2: Aminas vs. amidas en nomenclatura/estructura','7. — Funciones Orgánicas y Reacciones Clave','Q6-07-08',''),
('ef7ccaac-6da9-4c7e-bd3e-0830c9a81022','quimica',6,'Solventes y aromas técnicos','Menciona un uso técnico de éteres o cetonas y uno de ésteres.','Cetonas/éteres: disolventes industriales/de laboratorio; Ésteres: aromatizantes, esencias y disolventes.
Resultado final: Disolventes y esencias/aromas.',3,3,'Nivel 3: Solventes y aromas técnicos','7. — Funciones Orgánicas y Reacciones Clave','Q6-07-09',''),
('0b9037cc-8729-4bf2-8c74-1b9e98bbedb6','quimica',6,'Isómeros estructurales con C3H6O','¿Qué dos funciones distintas pueden compartir la fórmula C3H6O?','Un aldehído (propanal, CH3CH2CHO) y una cetona (propanona, CH3COCH3).
Resultado final: Propanal (aldehído) y propanona (cetona). Tercer Momento: Unidad 8 — Macromoléculas, Polímeros y Petroquímica',3,4,'Nivel 4: Isómeros estructurales con C3H6O','7. — Funciones Orgánicas y Reacciones Clave','Q6-07-10',''),
('54f686e5-0328-482d-bb00-ad095e09cec0','quimica',6,'Termoplásticos, termoestables y elastómeros','Distingue termoplásticos de termoestables al calentar.','Termoplásticos: se ablandan con calor y pueden refundirse/remoldearse; Termoestables: forman redes entrecruzadas rígidas y no se funden sin degradarse.
Resultado final: Termoplásticos funden/remoldean; Termoestables no funden.',3,1,'Nivel 1: Termoplásticos, termoestables y elastómeros','8. — Macromoléculas, Polímeros y Petroquímica','Q6-08-01',''),
('43f6aa96-5500-4628-9bb1-684577f985c6','quimica',6,'Polímeros naturales vs. sintéticos','Clasifica: celulosa, almidón, polietileno y proteínas.','Biopolímeros/naturales: celulosa, almidón y proteínas; Sintético: polietileno.
Resultado final: Naturales: celulosa, almidón, proteínas; Sintético: polietileno.',3,2,'Nivel 2: Polímeros naturales vs. sintéticos','8. — Macromoléculas, Polímeros y Petroquímica','Q6-08-02',''),
('66741a39-3c2b-4503-ac6f-98403b4942e3','quimica',6,'Refinación y derivados petroquímicos','¿Qué función cumple una refinería de petróleo?','Separa, convierte y mejora fracciones del crudo para obtener combustibles, lubricantes y materias primas petroquímicas.
Resultado final: Separar y transformar crudo en combustibles/materias primas.',3,3,'Nivel 3: Refinación y derivados petroquímicos','8. — Macromoléculas, Polímeros y Petroquímica','Q6-08-03',''),
('3881ed97-d35a-4cd5-b36f-082f294f9d2b','quimica',6,'Polimerización por condensación','¿Qué caracteriza a la polimerización por condensación?','Monómeros polifuncionales se enlazan liberando una molécula pequeña (como agua) en cada paso de condensación.
Resultado final: Unión de monómeros con liberación de molécula pequeña.',3,4,'Nivel 4: Polimerización por condensación','8. — Macromoléculas, Polímeros y Petroquímica','Q6-08-04',''),
('42407406-fb2c-4766-a99e-47ce5e965960','quimica',6,'Lípidos y biocombustibles','¿A partir de qué materias primas lipídicas se produce biodiésel mediante transesterificación?','De aceites vegetales o grasas animales (triglicéridos) reaccionando con un alcohol (como metanol o etanol).
Resultado final: Aceites/grasas (triglicéridos) con alcohol.',3,5,'Nivel 5: Lípidos y biocombustibles','8. — Macromoléculas, Polímeros y Petroquímica','Q6-08-05',''),
('08523935-d7db-43c6-9edd-791a6cc28666','quimica',6,'Aplicaciones de tuberías y envases poliméricos','¿Qué propiedades hacen útiles ciertos polímeros en tuberías y envases?','Resistencia química y a la corrosión, ligereza, facilidad de conformado y propiedades barrera/mecánicas adecuadas.
Resultado final: Resistencia química, ligereza y moldeabilidad.',3,6,'Nivel 6: Aplicaciones de tuberías y envases poliméricos','8. — Macromoléculas, Polímeros y Petroquímica','Q6-08-06',''),
('2c838cd0-0773-47fe-aca4-3d0610f6e935','quimica',6,'Carbohidratos estructurales y de reserva','¿Qué función cumple la celulosa en plantas frente al almidón?','La celulosa cumple función estructural en paredes celulares; el almidón actúa principalmente como reserva energética.
Resultado final: Celulosa: estructural; Almidón: reserva energética.',3,1,'Nivel 1: Carbohidratos estructurales y de reserva','8. — Macromoléculas, Polímeros y Petroquímica','Q6-08-07',''),
('4f116bac-070e-491b-8b55-d031e5adc5bc','quimica',6,'Polimerización por adición','¿Qué tipo de monómeros participan comúnmente en polimerizaciones radicalarias por adición?','Monómeros vinílicos / alquenos sustituidos con dobles enlaces carbono-carbono (C=C).
Resultado final: Monómeros con doble enlace C=C.',3,2,'Nivel 2: Polimerización por adición','8. — Macromoléculas, Polímeros y Petroquímica','Q6-08-08',''),
('276a1aa7-b7d6-46a5-992d-822c81f9cc07','quimica',6,'Mezcla/copolímero','¿Qué es un copolímero?','Un polímero formado por dos o más tipos distintos de unidades monoméricas.
Resultado final: Polímero de dos o más monómeros distintos.',3,3,'Nivel 3: Mezcla/copolímero','8. — Macromoléculas, Polímeros y Petroquímica','Q6-08-09',''),
('c3a825b6-7e22-4826-b15a-507614a37b23','quimica',6,'Reutilización y valorización de residuos plásticos','¿Por qué la clasificación por tipo de resina es clave para reciclar plásticos?','Porque mezclar resinas incompatibles degrada las propiedades mecánicas y térmicas del material reciclado.
Resultado final: Evita incompatibilidad y pérdida de propiedades. Tercer Momento: Unidad 9 — Química Ambiental y Proyectos Socioproductivos',3,4,'Nivel 4: Reutilización y valorización de residuos plásticos','8. — Macromoléculas, Polímeros y Petroquímica','Q6-08-10',''),
('641288c2-66e9-4178-af64-acaefbae0002','quimica',6,'Parámetros fisicoquímicos del agua','Menciona tres parámetros fisicoquímicos habituales en evaluación de calidad del agua.','pH, turbidez/sólidos suspendidos, conductividad, temperatura, oxígeno disuelto o demanda química/bioquímica de oxígeno.
Resultado final: pH, turbidez y oxígeno disuelto (entre otros).',3,1,'Nivel 1: Parámetros fisicoquímicos del agua','9. — Química Ambiental y Proyectos','Q6-09-01',''),
('01b78a10-9d92-4dfd-90cd-da02f5db04e9','quimica',6,'Tratamiento de efluentes','¿Qué busca el tratamiento de efluentes líquidos antes de su descarga?','Reducir sólidos, carga orgánica, aceites, metales pesados o extremos de pH para cumplir límites ambientales.
Resultado final: Reducir contaminantes y cumplir normas ambientales.',3,2,'Nivel 2: Tratamiento de efluentes','9. — Química Ambiental y Proyectos','Q6-09-02',''),
('79b55898-44b1-4dac-a763-5f43be3b9d6b','quimica',6,'Biorremediación','¿En qué consiste la biorremediación ambiental?','En el uso de microorganismos, hongos o plantas para degradar, transformar o inmovilizar contaminantes en suelos o aguas.
Resultado final: Uso de organismos vivos para degradar/mitigar contaminantes.',3,3,'Nivel 3: Biorremediación','9. — Química Ambiental y Proyectos','Q6-09-03',''),
('9887ad98-cbfa-49a3-89cb-6027d1e30a6e','quimica',6,'Química verde — economía atómica/prevención','¿Por qué se prioriza prevenir residuos antes que gestionarlos al final del proceso?','Es más eficaz, económico y seguro evitar la generación de sustancias peligrosas o residuos que tratarlos tras producirse.
Resultado final: Mayor eficacia, seguridad y menor impacto ambiental.',3,4,'Nivel 4: Química verde — economía atómica/prevención','9. — Química Ambiental y Proyectos','Q6-09-04',''),
('9b367099-417e-486c-8f55-53835f85804d','quimica',6,'Muestreo representativo de muestra','¿Por qué es crítico el muestreo adecuado antes de un análisis de laboratorio o control de proceso?','Porque un análisis químico solo es tan confiable como la representatividad y preservación de la muestra tomada.
Resultado final: Asegura representatividad y validez del análisis.',3,5,'Nivel 5: Muestreo representativo de muestra','9. — Química Ambiental y Proyectos','Q6-09-05',''),
('c43137be-cb3b-44c9-b37c-2564aabe3eb4','quimica',6,'Control de proceso en proyecto técnico','¿Qué significa monitorear una variable de proceso (como pH o temperatura) en un proyecto socioproductivo?','Medir periódicamente o en continuo la variable para verificar que se mantiene en el rango óptimo y corregir desviaciones.
Resultado final: Mantener variables en rango óptimo y corregir desvíos.',3,6,'Nivel 6: Control de proceso en proyecto técnico','9. — Química Ambiental y Proyectos','Q6-09-06',''),
('a5aa7c16-1197-4185-a337-c1e2bc997ec7','quimica',6,'Cálculo de concentración en muestra ambiental','Si 50 mL de agua contienen 0,5 mg de ion, ¿cuántos mg/L (ppm aprox.) representa?','50 mL = 0,05 L → 0,5 mg / 0,05 L = 10 mg/L.
Resultado final: 10 mg/L.',3,1,'Nivel 1: Cálculo de concentración en muestra ambiental','9. — Química Ambiental y Proyectos','Q6-09-07',''),
('dd928498-7f8c-4cb4-9daa-11baf6ef7f27','quimica',6,'Seguridad y residuos en pasantía','¿Qué debe verificarse antes de ejecutar un ensayo químico en pasantía o proyecto?','Disponibilidad de FDS, EPP adecuado, ventilación, equipos calibrados y destino/recipiente para residuos generados.
Resultado final: FDS, EPP, equipos y gestión de residuos.',3,2,'Nivel 2: Seguridad y residuos en pasantía','9. — Química Ambiental y Proyectos','Q6-09-08',''),
('efa91650-a616-42c6-9607-ff12bce2eee3','quimica',6,'Impacto social y comunitario','¿Qué caracteriza el enfoque socioproductivo de un proyecto de 6.to año técnico?','Articula la competencia técnica con el beneficio social, el cuidado ambiental y la solución práctica de necesidades reales.
Resultado final: Integración técnica, ambiental y beneficio comunitario.',3,3,'Nivel 3: Impacto social y comunitario','9. — Química Ambiental y Proyectos','Q6-09-09',''),
('2404e49f-b0b6-45a9-9b51-bed6fc6590e3','quimica',6,'Registro y trazabilidad de resultados','¿Por qué deben registrarse fecha, muestra, método e incertidumbres en un informe técnico?','Para garantizar trazabilidad, reproducibilidad y respaldo técnico de los resultados reportados.
Resultado final: Garantiza trazabilidad y reproducibilidad técnica.',3,4,'Nivel 4: Registro y trazabilidad de resultados','9. — Química Ambiental y Proyectos','Q6-09-10',''),
('30e2cd40-ee38-44c2-96b0-0bcc3b946b77','quimica',3,'Identificación de cambio físico vs. químico','Clasifica: derretir hielo, quemar papel, oxidar un clavo y cortar una hoja.','Cambios físicos (no cambia identidad química): derretir hielo y cortar una hoja.
Cambios químicos (se forman nuevas sustancias): quemar papel y oxidar un clavo.
Resultado final: Físicos: hielo, hoja; Químicos: papel, clavo.',1,1,'Nivel 1: Identificación de cambio físico vs. químico','3. — Cambios Físicos y Cambios Químicos','Q3-03-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/30e2cd40-ee38-44c2-96b0-0bcc3b946b77.jpeg?v=1797324300763'),
('9a9540bc-f5bd-4aca-b48c-e4bc4e1c3e17','quimica',3,'Sentido de la flecha en ecuación química','¿Qué indica la flecha (→) en una ecuación química?','Indica la transformación de reactivos en productos (sentido de la reacción).
Resultado final: Transformación de reactivos a productos.',3,4,'Nivel 4: Sentido de la flecha en ecuación química','7. — Ecuaciones Químicas y Tipos de Reacciones','Q3-07-10','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/9a9540bc-f5bd-4aca-b48c-e4bc4e1c3e17.jpeg?v=1797325668893'),
('d4fefbd3-d399-4c88-85df-73057beb1b92','fisica',3,'Notación científica: escritura estándar','Expresa 4,5 × 10⁴ m y 3,2 × 10⁻³ kg en notación decimal ordinaria.','Multiplicar por 10⁴ desplaza la coma 4 lugares a la derecha: 45.000 m.
Multiplicar por 10⁻³ desplaza la coma 3 lugares a la izquierda: 0,0032 kg.
Resultado final: 45.000 m y 0,0032 kg.',1,1,'Nivel 1: Notación científica: escritura estándar','1. Naturaleza de la Física y Medición','F3-01-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/d4fefbd3-d399-4c88-85df-73057beb1b92.jpeg?v=1797328231107'),
('85c10bf4-e6b6-49dd-93b1-62a878a1171a','fisica',3,'Magnitudes escalares vs. vectoriales','Clasifica en escalar o vectorial: masa, desplazamiento, temperatura y fuerza.','Escalares (quedan definidas con número y unidad): masa y temperatura.
Vectoriales (requieren además dirección y sentido): desplazamiento y fuerza.
Resultado final: Escalares: masa y temperatura; Vectoriales: desplazamiento y fuerza.',1,2,'Nivel 2: Magnitudes escalares vs. vectoriales','1. Naturaleza de la Física y Medición','F3-01-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/85c10bf4-e6b6-49dd-93b1-62a878a1171a.jpeg?v=1797328296638'),
('7216c465-7a88-412b-9d25-da81a8cbf25b','fisica',3,'Error absoluto, relativo y porcentual','Un valor teórico es 50,0 cm y una medición da 49,5 cm. Calcula error absoluto, relativo y porcentual.','Error absoluto: |50,0 - 49,5| = 0,5 cm.
Error relativo: 0,5 / 50,0 = 0,01; Error porcentual: 0,01 × 100% = 1%.
Resultado final: Ea = 0,5 cm; Er = 0,01; Error porcentual = 1%.',1,3,'Nivel 3: Error absoluto, relativo y porcentual','1. Naturaleza de la Física y Medición','F3-01-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/7216c465-7a88-412b-9d25-da81a8cbf25b.jpeg?v=1797328621626'),
('5ca5371d-f020-4586-b6e8-74a46ae30240','fisica',3,'Etapas del método científico','Ordena lógicamente: formulación de hipótesis, observación del fenómeno y experimentación/análisis.','Primero se observa el fenómeno, luego se plantea una hipótesis explicativa y se contrasta mediante experimentación y análisis.
Resultado final: Observación, 2) Hipótesis, 3) Experimentación y análisis.',1,6,'Nivel 6: Etapas del método científico','1. Naturaleza de la Física y Medición','F3-01-10','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/5ca5371d-f020-4586-b6e8-74a46ae30240.jpeg?v=1797328755511'),
('0cfe4e6c-6606-48cf-854c-6eec5e8db512','fisica',3,'Distancia recorrida vs. desplazamiento','Una persona camina 5 m al este y luego 5 m al oeste. Halla distancia recorrida y desplazamiento.','Distancia recorrida: 5 + 5 = 10 m.
Desplazamiento: x_final - x_inicial = 0 - 0 = 0 m.
Resultado final: Distancia = 10 m; desplazamiento = 0 m.',2,2,'Nivel 2: Distancia recorrida vs. desplazamiento','3. Conceptos Básicos y MRU','F3-03-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/0cfe4e6c-6606-48cf-854c-6eec5e8db512.jpeg?v=1797328923248'),
('602e6b9a-a2ec-484c-b2a7-5d8b9aa3f16d','fisica',3,'Desplazamiento en MRUV desde el reposo','Calcula la distancia recorrida en 4 s partiendo del reposo con a = 2 m/s² (x = v₀t + (1/2)at²).','x = 0 + 0,5 × 2 × (4²) = 1 × 16 = 16 m.
Resultado final: x = 16 m.',2,2,'Nivel 2: Desplazamiento en MRUV desde el reposo','4. Movimiento Rectilíneo Uniformemente Variado (MRUV)','F3-04-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/602e6b9a-a2ec-484c-b2a7-5d8b9aa3f16d.jpeg?v=1797329785955'),
('6cfe00eb-e01c-4dfc-9600-fd06fec0ca51','fisica',3,'Suma vectorial opuesta','Una fuerza de 15 N va hacia la derecha y otra de 9 N hacia la izquierda. Calcula la resultante.','Sentidos opuestos: restamos magnitudes: 15 - 9 = 6 N en el sentido de la mayor (derecha).
Resultado final: 6 N hacia la derecha.',1,2,'Nivel 2: Suma vectorial opuesta','2. Vectores en el Plano','F3-02-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/6cfe00eb-e01c-4dfc-9600-fd06fec0ca51.jpeg?v=1797363454753'),
('74821f2f-9523-4d9c-9e9a-aa4ad133b501','fisica',3,'Suma vectorial colineal (mismo sentido)','Dos fuerzas de 12 N y 8 N actúan hacia la derecha sobre un cuerpo. Halla la fuerza resultante.','Misma dirección y sentido: R = 12 + 8 = 20 N hacia la derecha.
Resultado final: 20 N hacia la derecha.',1,2,'Nivel 2: Suma vectorial colineal (mismo sentido)','2. Vectores en el Plano','F3-02-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/74821f2f-9523-4d9c-9e9a-aa4ad133b501.jpeg?v=1797363501930'),
('4436d755-1f1d-421d-bfd6-f57cdf523380','fisica',3,'Trabajo mecánico paralelo al desplazamiento','Una fuerza constante de 25 N desplaza un objeto 4 m en su misma dirección (θ = 0°, cos 0° = 1). Halla W = F · d · cos θ.','W = 25 × 4 × 1 = 100 J (joules).
Resultado final: W = 100 J.',3,1,'Nivel 1: Trabajo mecánico paralelo al desplazamiento','8. Introducción al Trabajo Mecánico y Energía','F3-08-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/4436d755-1f1d-421d-bfd6-f57cdf523380.jpeg?v=1797363562639'),
('e435f809-ab0b-4cd0-b26c-6848285d9106','fisica',3,'Componentes rectangulares de un vector','Un vector tiene magnitud F = 10 N y ángulo θ = 37° sobre el eje +x (cos 37° ≈ 0,8; sen 37° ≈ 0,6). Halla Fx y Fy.','Fx = F · cos(37°) = 10 × 0,8 = 8 N.
Fy = F · sen(37°) = 10 × 0,6 = 6 N.
Resultado final: Fx = 8 N y Fy = 6 N.',1,1,'Nivel 1: Componentes rectangulares de un vector','2. Vectores en el Plano','F3-02-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/e435f809-ab0b-4cd0-b26c-6848285d9106.jpeg?v=1797363611290'),
('927f07a8-0b1d-4123-b5d9-bf557de711a1','fisica',3,'Plano inclinado: componentes del peso','En un plano inclinado de 37° (sen 37° = 0,6; cos 37° = 0,8), un bloque pesa P = 100 N. Halla P∥ = P · sen θ y P⊥ = P · cos θ.','Paralela al plano: P∥ = 100 × 0,6 = 60 N.
Perpendicular al plano: P⊥ = 100 × 0,8 = 80 N.
Resultado final: P∥ = 60 N y P⊥ = 80 N.',3,3,'Nivel 3: Plano inclinado: componentes del peso','7. Fuerzas Comunes: Normal, Rozamiento y Tensión','F3-07-06','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/927f07a8-0b1d-4123-b5d9-bf557de711a1.jpeg?v=1797363814080'),
('168139f4-2142-4888-a72b-cc11de9a8813','fisica',3,'Encuentro en MRU','Dos móviles separados 300 m avanzan en sentidos opuestos en MRU con rapideces de 15 m/s y 10 m/s. Calcular el tiempo de encuentro.','Datos: d = 300 m, v1 = 15 m/s, v2 = 10 m/s (sentidos opuestos).
Fórmula: t = d / (v1 + v2).
v1 + v2 = 15 + 10 = 25 m/s.
t = 300 m / 25 m/s = 12 s.
Resultado: 12 s.',0,3,'Nivel Avanzado','Encuentro en MRU','FIS3-N3-15','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/168139f4-2142-4888-a72b-cc11de9a8813.jpeg?v=1797363868010'),
('e6f93be1-6954-432b-8c0e-fd620e463031','fisica',3,'Método gráfico del triángulo y polígono','Explica cómo se obtiene el vector suma de A y B con el método del triángulo.','Se coloca el origen de B en la punta (extremo) de A; el vector resultante va desde el origen de A hasta la punta de B.
Resultado final: Del origen del primer vector al extremo del segundo.',1,4,'Nivel 4: Método gráfico del triángulo y polígono','2. Vectores en el Plano','F3-02-07','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/3/e6f93be1-6954-432b-8c0e-fd620e463031.jpeg?v=1797363927489'),
('c8c68c96-fff7-4369-87e2-6801831d2ae7','matematicas',5,'Teorema del Resto','Halla el residuo al dividir P(x) = x⁴ - 2x² + 3x - 1 entre (x + 1).','Evaluamos en x = -1: P(-1) = (-1)⁴ - 2(-1)² + 3(-1) - 1 = 1 - 2 - 3 - 1 = -5.
Resultado final: Residuo = -5.',1,1,'Nivel 1: Teorema del Resto','1. Polinomios y Ecuaciones Algebraicas','U5-01-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/c8c68c96-fff7-4369-87e2-6801831d2ae7.jpeg?v=1797372007741'),
('ea8aa692-515c-45a5-80cf-b838446d9685','matematicas',5,'Raíces racionales y factorización completa','Factoriza completamente P(x) = x³ - 2x² - 5x + 6.','Probamos x = 1: 1 - 2 - 5 + 6 = 0 -> (x - 1) es factor.
Dividiendo por Ruffini queda x² - x - 6 = (x - 3)(x + 2).
Resultado final: (x - 1)(x - 3)(x + 2); raíces: -2, 1 y 3.',1,2,'Nivel 2: Raíces racionales y factorización completa','1. Polinomios y Ecuaciones Algebraicas','U5-01-04','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/ea8aa692-515c-45a5-80cf-b838446d9685.jpeg?v=1797372129275')
on conflict (source_id) do nothing;
insert into exercises(source_id,subject,level,title,statement,solution,momento,nivel,nivel_titulo,unidad,codigo,image_url) values
('2f609d92-7f74-4232-a427-c954daa70773','matematicas',5,'Inecuación polinómica (método de los signos)','Resuelve: (x - 2)(x + 3) > 0.','Puntos críticos: x = -3 y x = 2.
Signo del producto: (+) en (-∞, -3), (-) en (-3, 2) y (+) en (2, +∞).
Resultado final: (-∞, -3) ∪ (2, +∞).',1,4,'Nivel 4: Inecuación polinómica (método de los signos)','1. Polinomios y Ecuaciones Algebraicas','U5-01-07','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/2f609d92-7f74-4232-a427-c954daa70773.jpeg?v=1797372302767'),
('0ab720d9-cf75-4444-a9e8-450bddf3a7c4','matematicas',5,'Inecuación racional','Resuelve: (x - 1) / (x + 2) ≥ 0 (con x ≠ -2).','Raíz numerador: x = 1; asíntota/denominador: x = -2.
Es ≥ 0 en (-∞, -2) y en [1, +∞).
Resultado final: (-∞, -2) ∪ [1, +∞).',1,4,'Nivel 4: Inecuación racional','1. Polinomios y Ecuaciones Algebraicas','U5-01-08','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/0ab720d9-cf75-4444-a9e8-450bddf3a7c4.jpeg?v=1797372370327'),
('31f1d525-f0a0-4132-b2a7-57d0abcca6f5','matematicas',5,'Evaluación de rentabilidad polinómica','Si la utilidad es U(x) = -x² + 8x - 12, halla las unidades x donde U(x) = 0.','-x² + 8x - 12 = 0 -> (x - 2)(x - 6) = 0.
Resultado final: x = 2 y x = 6.',1,6,'Nivel 6: Evaluación de rentabilidad polinómica','1. Polinomios y Ecuaciones Algebraicas','U5-01-10','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/31f1d525-f0a0-4132-b2a7-57d0abcca6f5.jpeg?v=1797372478831'),
('2f4963de-b4bc-4b5a-b555-36e137c5f953','matematicas',5,'Pendiente vial','Una carretera sube 15 m verticalmente en un tramo horizontal de 300 m. Calcula su pendiente.','m = 15 / 300 = 0,05 (5%).
Resultado final: m = 0,05 (5%).',2,6,'Nivel 6: Pendiente vial','4. La Línea Recta en el Plano','U5-04-10','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/2f4963de-b4bc-4b5a-b555-36e137c5f953.jpeg?v=1797372541434'),
('44572f89-80b8-4599-81e6-3fc4f21a8b30','matematicas',5,'Hipérbola canónica y asíntotas','Dada x²/16 - y²/9 = 1, halla a, b y las pendientes de sus asíntotas (±b/a).','a = 4, b = 3.
Asíntotas: y = ±(3/4)x.
Resultado final: a = 4, b = 3; asíntotas y = ±(3/4)x.',2,5,'Nivel 5: Hipérbola canónica y asíntotas','5. Secciones Cónicas','U5-05-09','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/44572f89-80b8-4599-81e6-3fc4f21a8b30.jpeg?v=1797372595647'),
('ea9a5e03-a74b-4039-8f2f-fdb0791cdc8e','matematicas',5,'Recta que pasa por dos puntos','Halla la pendiente y ecuación de la recta que pasa por (0, 2) y (4, 10).','m = (10 - 2) / (4 - 0) = 8 / 4 = 2.
Con corte b = 2: y = 2x + 2.
Resultado final: m = 2; y = 2x + 2.',2,4,'Nivel 4: Recta que pasa por dos puntos','4. La Línea Recta en el Plano','U5-04-08','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/ea9a5e03-a74b-4039-8f2f-fdb0791cdc8e.jpeg?v=1797372708977'),
('a8aab951-6e28-49f2-83fd-6e3539779218','matematicas',5,'Determinante de orden 3','Calcula el determinante de [[1, 0, 2], [0, 1, 3], [0, 0, 4]].','Es triangular superior: el determinante es el producto de la diagonal principal: 1 × 1 × 4 = 4.
Resultado final: 4.',1,1,'Nivel 1: Determinante de orden 3','3. Determinantes y Sistemas Lineales (n × n)','U5-03-02','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/a8aab951-6e28-49f2-83fd-6e3539779218.jpeg?v=1798477381606'),
('40c33a3e-9c00-4a01-839b-f8cc7fc13930','matematicas',5,'Desarrollo por cofactores (Laplace)','Calcula det([[2, 1, 0], [0, 3, 1], [0, 0, 2]]) expandiendo por la primera columna.','2 × det([[3, 1], [0, 2]]) + 0 + 0 = 2 × (6 - 0) = 12.
Resultado final: 12.',1,2,'Nivel 2: Desarrollo por cofactores (Laplace)','3. Determinantes y Sistemas Lineales (n × n)','U5-03-03','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/40c33a3e-9c00-4a01-839b-f8cc7fc13930.jpeg?v=1798477451402'),
('716e849f-d9cf-4e6d-8575-a7c2f3b57aaf','matematicas',5,'Regla de Cramer en sistema 2 × 2','Resuelve 2x + y = 7 y x - y = 2 por Regla de Cramer.','Δ = det([[2, 1], [1, -1]]) = -2 - 1 = -3.
Δx = det([[7, 1], [2, -1]]) = -7 - 2 = -9 -> x = -9 / (-3) = 3.
Δy = det([[2, 7], [1, 2]]) = 4 - 7 = -3 -> y = -3 / (-3) = 1.
Resultado final: x = 3, y = 1.',1,3,'Nivel 3: Regla de Cramer en sistema 2 × 2','3. Determinantes y Sistemas Lineales (n × n)','U5-03-05','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/716e849f-d9cf-4e6d-8575-a7c2f3b57aaf.jpeg?v=1798477608766'),
('f3bccfff-6eba-4908-b7d8-b7e2c93da079','matematicas',5,'Matriz singular (determinante cero)','Verifica si [[2, 4], [1, 2]] tiene inversa.','det = (2)(2) - (4)(1) = 4 - 4 = 0.
Resultado final: No tiene inversa (det = 0; matriz singular).',1,4,'Nivel 4: Matriz singular (determinante cero)','3. Determinantes y Sistemas Lineales (n × n)','U5-03-08','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/f3bccfff-6eba-4908-b7d8-b7e2c93da079.jpeg?v=1798477807729'),
('835d4135-26bd-47b1-8fdb-ac07658f9b93','quimica',5,'Tetravalencia del carbono','¿Cuántos enlaces covalentes suele formar un átomo neutro de carbono en compuestos orgánicos estables?','Con 4 electrones de valencia (2s2 2p2), forma habitualmente 4 enlaces covalentes para completar su octeto.
Resultado final: 4 enlaces covalentes (tetravalencia).',1,1,'Nivel 1: Tetravalencia del carbono','1. — Naturaleza del Átomo de Carbono y Enlace','Q5-01-01','https://c--df9e6d0b-40f2-46d3-be38-7197e010f5e3-prod.lovable.cloud/storage/v1/object/public/tutor-documents/soluaprende-exercises/5/835d4135-26bd-47b1-8fdb-ac07658f9b93.jpeg?v=1798627167960'),
('b7f49554-c46e-48e9-83b9-bc575e01f32e','matematicas',1,'Suma algebraica','Sumar: 3a + 2b - c; 2a + 3b + c','Agrupando términos semejantes: (3a + 2a) + (2b + 3b) + (-c + c) = 5a + 5b',0,1,'Nivel 1','Suma algebraica','Ejercicio 15 - #1',''),
('4a130630-fe61-415e-85e4-6cc852deda2a','matematicas',2,'Productos notables','Desarrollar (x + 4)^2','Cuadrado del primero más el doble del primero por el segundo más el cuadrado del segundo: x^2 + 8x + 16',0,1,'Nivel 1','Productos notables','Ejercicio 62 - #1',''),
('084b444c-9f19-45ce-9b24-8fb4bc3439b2','matematicas',2,'Factorización','Factorizar: a^2 + ab','Factor común monomio a: a(a + b)',0,1,'Nivel 1','Factorización','Ejercicio 89 - #1','')
on conflict (source_id) do nothing;
