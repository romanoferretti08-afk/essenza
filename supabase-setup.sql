-- ESSENZA · Base de datos del showroom
-- Pegá todo este archivo en Supabase → SQL Editor → New query → Run.
-- Se puede correr más de una vez sin romper nada.

-- 1. Tablas ---------------------------------------------------------------

create table if not exists public.unidades (
  uf          text primary key,
  estado      text not null default 'disponible'
              check (estado in ('disponible', 'reservada', 'vendida')),
  orden       int  not null default 0,
  actualizado timestamptz not null default now()
);

create table if not exists public.ajustes (
  id          int primary key default 1 check (id = 1),
  whatsapp    text not null default '',
  email       text not null default '',
  actualizado timestamptz not null default now()
);

create table if not exists public.consultas (
  id        bigint generated always as identity primary key,
  creada    timestamptz not null default now(),
  nombre    text not null check (char_length(nombre) between 1 and 120),
  apellido  text not null default '' check (char_length(apellido) <= 120),
  telefono  text not null default '' check (char_length(telefono) <= 40),
  email     text not null default '' check (char_length(email) <= 160),
  mensaje   text not null default '' check (char_length(mensaje) <= 2000),
  uf        text not null default '' check (char_length(uf) <= 20),
  atendida  boolean not null default false
);

-- Fecha de última modificación automática
create or replace function public.tocar_actualizado() returns trigger
language plpgsql as $$ begin new.actualizado = now(); return new; end $$;

drop trigger if exists unidades_actualizado on public.unidades;
create trigger unidades_actualizado before update on public.unidades
  for each row execute function public.tocar_actualizado();

drop trigger if exists ajustes_actualizado on public.ajustes;
create trigger ajustes_actualizado before update on public.ajustes
  for each row execute function public.tocar_actualizado();

-- 2. Permisos ---------------------------------------------------------------
-- Visitantes de la web (anon): leen estados y contacto, y pueden enviar consultas.
-- Administradores (usuarios con sesión iniciada): editan todo y leen las consultas.

alter table public.unidades  enable row level security;
alter table public.ajustes   enable row level security;
alter table public.consultas enable row level security;

grant select on public.unidades, public.ajustes to anon, authenticated;
grant update on public.unidades, public.ajustes to authenticated;
grant insert on public.consultas to anon, authenticated;
grant select, update, delete on public.consultas to authenticated;

drop policy if exists "leer unidades" on public.unidades;
create policy "leer unidades" on public.unidades for select to anon, authenticated using (true);
drop policy if exists "admins editan unidades" on public.unidades;
create policy "admins editan unidades" on public.unidades for update to authenticated using (true) with check (true);

drop policy if exists "leer ajustes" on public.ajustes;
create policy "leer ajustes" on public.ajustes for select to anon, authenticated using (true);
drop policy if exists "admins editan ajustes" on public.ajustes;
create policy "admins editan ajustes" on public.ajustes for update to authenticated using (true) with check (true);

drop policy if exists "enviar consultas" on public.consultas;
create policy "enviar consultas" on public.consultas for insert to anon, authenticated with check (atendida = false);
drop policy if exists "admins leen consultas" on public.consultas;
create policy "admins leen consultas" on public.consultas for select to authenticated using (true);
drop policy if exists "admins actualizan consultas" on public.consultas;
create policy "admins actualizan consultas" on public.consultas for update to authenticated using (true) with check (true);
drop policy if exists "admins borran consultas" on public.consultas;
create policy "admins borran consultas" on public.consultas for delete to authenticated using (true);

-- 3. Datos iniciales -------------------------------------------------------

insert into public.ajustes (id) values (1) on conflict (id) do nothing;

insert into public.unidades (uf, orden) values
  ('PB A', 1), ('PB B', 2), ('PB C', 3),
  ('1°A', 4), ('1°B', 5), ('1°C', 6), ('1°D', 7), ('1°E', 8), ('1°F', 9),
  ('2°A', 10), ('2°B', 11), ('2°C', 12), ('2°D', 13), ('2°E', 14), ('2°F', 15)
on conflict (uf) do nothing;
