-- Imagen en ejercicios y chat para universitarios. Se puede repetir sin problema.
alter table exercises add column if not exists image_data text;
alter table users add column if not exists adult boolean not null default false;
create table if not exists chat_usage (
  user_id int not null references users(id) on delete cascade,
  day date not null,
  n int not null default 0,
  primary key (user_id, day)
);
