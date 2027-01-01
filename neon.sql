-- Después ejecuta neon_ejercicios_1, 2 y 3.
-- Pega todo este archivo en el SQL Editor de Neon y pulsa Run (una sola vez).
create table if not exists users (
  id serial primary key,
  name text not null,
  email text not null unique,
  password_hash text not null,
  level int not null check (level between 1 and 7),
  role text not null default 'alumno' check (role in ('alumno','profesor')),
  failed int not null default 0,
  locked_until timestamptz,
  created_at timestamptz not null default now()
);
create table if not exists exercises (
  id serial primary key,
  subject text not null check (subject in ('matematicas','fisica','quimica')),
  level int not null check (level between 1 and 7),
  title text not null,
  statement text not null,
  solution text not null default '',
  video_url text not null default ''
);
create table if not exists progress (
  user_id int not null references users(id) on delete cascade,
  exercise_id int not null references exercises(id) on delete cascade,
  primary key (user_id, exercise_id)
);

-- Preguntas de los alumnos al maestro. Se puede repetir sin problema.
create table if not exists questions (
  id serial primary key,
  user_id int not null references users(id) on delete cascade,
  exercise_id int references exercises(id) on delete set null,
  body text not null check (char_length(body) between 1 and 1000),
  answer text,
  created_at timestamptz not null default now(),
  answered_at timestamptz
);

alter table questions add column if not exists answer_image text;
alter table questions add column if not exists answer_video text not null default '';

-- (ver también neon_actualizacion.sql)
insert into exercises (subject, level, title, statement, solution, video_url)
select * from (values
('matematicas',1,'Operaciones combinadas','Calcula: 8 + 4 × 3 − 6 ÷ 2','1) Multiplica y divide: 4×3=12, 6÷2=3.
2) Suma y resta: 8+12−3 = 17.',''),
('matematicas',2,'Ecuación con enteros','Resuelve: 3x + 7 = −8','1) 3x = −8 − 7 = −15.
2) x = −5.',''),
('matematicas',3,'Ecuación de primer grado','Resuelve: 5x − 4 = 2x + 11','1) 5x − 2x = 11 + 4.
2) 3x = 15.
3) x = 5.',''),
('matematicas',4,'Ecuación de segundo grado','Resuelve: x² − 5x + 6 = 0','1) Factoriza: (x−2)(x−3)=0.
2) x = 2 o x = 3.',''),
('matematicas',5,'Logaritmos','Halla x: log₂(x) + log₂(4) = 5','1) log₂(4x) = 5.
2) 4x = 32.
3) x = 8.',''),
('matematicas',6,'Derivada de un polinomio','Deriva f(x) = 3x³ − 2x² + 5x − 1','Se deriva término a término: f''(x) = 9x² − 4x + 5.',''),
('matematicas',7,'Integral definida','Calcula ∫₀² (3x² + 1) dx','1) Primitiva: x³ + x.
2) Evalúa: (8+2) − 0 = 10.',''),
('fisica',1,'Rapidez media','Un ciclista recorre 120 m en 15 s. ¿Cuál es su rapidez?','v = d/t = 120/15 = 8 m/s.',''),
('fisica',2,'Densidad','Un cuerpo tiene 200 g de masa y 50 cm³ de volumen. Halla su densidad.','d = m/V = 200/50 = 4 g/cm³.',''),
('fisica',3,'Aceleración','Un auto pasa de 0 a 20 m/s en 5 s. Halla su aceleración.','a = (20 − 0)/5 = 4 m/s².',''),
('fisica',4,'Segunda ley de Newton','¿Qué fuerza neta acelera 10 kg a 3 m/s²?','F = m·a = 10×3 = 30 N.',''),
('fisica',5,'Ley de Ohm','Una resistencia de 6 Ω se conecta a 12 V. Halla la corriente.','I = V/R = 12/6 = 2 A.',''),
('fisica',6,'Energía cinética','Halla la energía cinética de 2 kg a 10 m/s.','Ec = ½·m·v² = ½×2×100 = 100 J.',''),
('fisica',7,'Caída libre','Un objeto cae desde el reposo durante 3 s (g = 9,8 m/s², sin aire). ¿Qué distancia recorre?','h = ½·g·t² = 4,9×9 = 44,1 m.',''),
('quimica',1,'Estados de la materia','¿Cómo se llama el paso de líquido a gas?','Vaporización (evaporación o ebullición).',''),
('quimica',2,'Elemento o compuesto','Clasifica: O₂ y H₂O','O₂ es un elemento (un solo tipo de átomo). H₂O es un compuesto.',''),
('quimica',3,'Partículas del átomo','El sodio tiene Z = 11 y A = 23. ¿Cuántos neutrones tiene?','n = A − Z = 23 − 11 = 12.',''),
('quimica',4,'Masa molar','Calcula la masa molar del agua (H = 1, O = 16).','2×1 + 16 = 18 g/mol.',''),
('quimica',5,'Tetravalencia del carbono','¿Cuántos enlaces covalentes suele formar un átomo neutro de carbono en compuestos orgánicos estables?','1) Z = 6.
2) 1s² 2s² 2p²: 4 electrones de valencia.
3) Comparte 4 para completar el octeto: 4 enlaces.','/videos/tetravalencia.mp4'),
('quimica',6,'Molaridad','Se disuelven 0,5 mol de soluto hasta 2 L de disolución. Halla la molaridad.','M = n/V = 0,5/2 = 0,25 mol/L.',''),
('quimica',7,'pH de un ácido fuerte','Halla el pH de HCl 0,01 mol/L a 25 °C.','[H⁺] = 10⁻² mol/L, por tanto pH = 2.','')
) as v
where not exists (select 1 from exercises);

-- Pistas y pasos de los ejemplos
alter table exercises add column if not exists hint text not null default '';
alter table exercises add column if not exists source_id text unique;
update exercises set hint='¿Qué operaciones se hacen primero?' where title='Operaciones combinadas' and hint='' and source_id is null;
update exercises set hint='Deja sola la x: empieza pasando el 7 al otro lado.' where title='Ecuación con enteros' and hint='' and source_id is null;
update exercises set hint='Reúne las x en un lado y los números en el otro.' where title='Ecuación de primer grado' and hint='' and source_id is null;
update exercises set hint='Busca dos números que multiplicados den 6 y sumados den 5.' where title='Ecuación de segundo grado' and hint='' and source_id is null;
update exercises set hint='La suma de logaritmos de igual base es el logaritmo del producto.' where title='Logaritmos' and hint='' and source_id is null;
update exercises set hint='Regla de la potencia: la derivada de xⁿ es n·xⁿ⁻¹.', solution='Deriva 3x³ y −2x²: 9x² y −4x.
Deriva 5x y −1: 5 y 0.
Junta los términos: 9x² − 4x + 5.' where title='Derivada de un polinomio' and hint='' and source_id is null;
update exercises set hint='Halla la primitiva y resta sus valores en 2 y en 0.' where title='Integral definida' and hint='' and source_id is null;
update exercises set hint='La rapidez relaciona la distancia con el tiempo.', solution='Usa v = d/t.
Sustituye: v = 120/15 = 8 m/s.' where title='Rapidez media' and hint='' and source_id is null;
update exercises set hint='La densidad es la masa que hay en cada unidad de volumen.', solution='Usa d = m/V.
Sustituye: d = 200/50 = 4 g/cm³.' where title='Densidad' and hint='' and source_id is null;
update exercises set hint='Mira cuánto cambia la velocidad en cada segundo.', solution='Cambio de velocidad: 20 − 0 = 20 m/s.
Divide entre el tiempo: 20/5 = 4 m/s².' where title='Aceleración' and hint='' and source_id is null;
update exercises set hint='Relaciona fuerza, masa y aceleración.', solution='Usa F = m·a.
Sustituye: F = 10×3 = 30 N.' where title='Segunda ley de Newton' and hint='' and source_id is null;
update exercises set hint='Relaciona voltaje, corriente y resistencia.', solution='Usa V = I·R y despeja: I = V/R.
Sustituye: I = 12/6 = 2 A.' where title='Ley de Ohm' and hint='' and source_id is null;
update exercises set hint='La velocidad va elevada al cuadrado.', solution='Usa Ec = ½·m·v².
Sustituye: ½×2×100 = 100 J.' where title='Energía cinética' and hint='' and source_id is null;
update exercises set hint='Parte del reposo, así que la velocidad inicial es cero.', solution='Usa h = ½·g·t².
Sustituye: 4,9×9 = 44,1 m.' where title='Caída libre' and hint='' and source_id is null;
update exercises set hint='Piensa en el agua cuando hierve.', solution='El líquido pasa a gas al recibir calor.
Se llama vaporización (evaporación o ebullición).' where title='Estados de la materia' and hint='' and source_id is null;
update exercises set hint='Cuenta cuántos tipos de átomos distintos hay.', solution='O₂ tiene un solo tipo de átomo: es un elemento.
H₂O tiene hidrógeno y oxígeno unidos: es un compuesto.' where title='Elemento o compuesto' and hint='' and source_id is null;
update exercises set hint='El número másico cuenta protones y neutrones.', solution='Z = 11 indica 11 protones.
Neutrones = A − Z = 23 − 11 = 12.' where title='Partículas del átomo' and hint='' and source_id is null;
update exercises set hint='Suma las masas de todos los átomos de H₂O.', solution='Dos hidrógenos: 2×1 = 2.
Suma el oxígeno: 2 + 16 = 18 g/mol.' where title='Masa molar' and hint='' and source_id is null;
update exercises set hint='Cuenta los electrones de valencia del carbono (Z = 6).' where title='Tetravalencia del carbono' and hint='' and source_id is null;
update exercises set hint='Molaridad es moles de soluto por litro de disolución.', solution='Usa M = n/V.
Sustituye: 0,5/2 = 0,25 mol/L.' where title='Molaridad' and hint='' and source_id is null;
update exercises set hint='Un ácido fuerte se disocia por completo.', solution='[H⁺] = 0,01 = 10⁻² mol/L.
pH = −log[H⁺] = 2.' where title='pH de un ácido fuerte' and hint='' and source_id is null;
