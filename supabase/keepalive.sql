-- Table technique utilisée par GitHub Actions pour maintenir une activité régulière
-- sur le projet Supabase Free. Elle ne contient aucune donnée personnelle.
create table if not exists public.keepalive (
  id integer primary key
);

insert into public.keepalive (id)
values (1)
on conflict (id) do nothing;

alter table public.keepalive enable row level security;

drop policy if exists "Allow anonymous keepalive read" on public.keepalive;
create policy "Allow anonymous keepalive read"
  on public.keepalive
  for select
  to anon
  using (true);

grant usage on schema public to anon;
grant select on table public.keepalive to anon;
