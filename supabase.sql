-- Rulează o singură dată în Supabase: SQL Editor → New query → Run.
-- Adaugă doar un tabel și un spațiu de fișiere noi; nu atinge datele site-ului de șah.

create table if not exists public.materii_docs (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  path text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, path)
);

alter table public.materii_docs enable row level security;
revoke all on public.materii_docs from anon;
grant select, insert, update, delete on public.materii_docs to authenticated;

-- fiecare vede și modifică numai datele lui
drop policy if exists "materii: datele proprii" on public.materii_docs;
create policy "materii: datele proprii" on public.materii_docs
  for all to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

-- spațiu privat pentru PDF-uri și poze, cel mult 50 MB pe fișier
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('materii', 'materii', false, 52428800, array['application/pdf', 'image/png', 'image/jpeg', 'image/webp'])
on conflict (id) do nothing;

drop policy if exists "materii: fisierele proprii" on storage.objects;
create policy "materii: fisierele proprii" on storage.objects
  for all to authenticated
  using (bucket_id = 'materii' and (storage.foldername(name))[1] = (select auth.uid())::text)
  with check (bucket_id = 'materii' and (storage.foldername(name))[1] = (select auth.uid())::text);
