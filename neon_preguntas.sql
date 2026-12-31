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
