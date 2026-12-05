-- Kjør dette i Supabase Dashboard -> SQL Editor.
create table if not exists public.nordlys_site (
  id bigint primary key check (id = 1),
  content jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.nordlys_site enable row level security;
-- Alle kan lese publisert innhold.
drop policy if exists "Public can read Nordlys content" on public.nordlys_site;
create policy "Public can read Nordlys content"
on public.nordlys_site for select to anon, authenticated using (true);
-- Bare innloggede redaktører kan skrive. Slå AV public sign-ups i Auth settings
-- og opprett kun redaktørkontoer manuelt i Supabase Dashboard.
drop policy if exists "Editors can insert Nordlys content" on public.nordlys_site;
create policy "Editors can insert Nordlys content"
on public.nordlys_site for insert to authenticated with check (true);
drop policy if exists "Editors can update Nordlys content" on public.nordlys_site;
create policy "Editors can update Nordlys content"
on public.nordlys_site for update to authenticated using (true) with check (true);
