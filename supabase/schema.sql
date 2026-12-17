-- Rhyme book: database setup.
-- Run once in Supabase: Dashboard → SQL Editor → New query → paste this file → Run.
-- Safe to run again; it only adds what is missing.

-- Every record the app stores is one row: a collection name, a document id and its JSON data.
-- Collections: songs (id = random id; title, style, lyrics, updated) and favs (id = the word; word, rhymeFor, at).
-- The table has its own name, so it can share a Supabase project with another app.
create table if not exists public.rhyme_docs (
  user_id    uuid        not null default auth.uid() references auth.users on delete cascade,
  coll       text        not null check (coll in ('songs', 'favs')),
  id         text        not null,
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, coll, id)
);

-- Newer Supabase projects don't give the API roles access to new tables automatically.
-- Signed-in users get table access here; the policies below still limit them to their own rows.
-- Signed-out visitors (anon) get none.
grant select, insert, update, delete on public.rhyme_docs to authenticated;
revoke all on public.rhyme_docs from anon;

-- Row level security: a signed-in user only ever sees and changes their own rows.
alter table public.rhyme_docs enable row level security;

drop policy if exists "rhyme_docs: read own"   on public.rhyme_docs;
drop policy if exists "rhyme_docs: insert own" on public.rhyme_docs;
drop policy if exists "rhyme_docs: update own" on public.rhyme_docs;
drop policy if exists "rhyme_docs: delete own" on public.rhyme_docs;
create policy "rhyme_docs: read own"   on public.rhyme_docs for select using (auth.uid() = user_id);
create policy "rhyme_docs: insert own" on public.rhyme_docs for insert with check (auth.uid() = user_id);
create policy "rhyme_docs: update own" on public.rhyme_docs for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "rhyme_docs: delete own" on public.rhyme_docs for delete using (auth.uid() = user_id);
