-- Rise Softly: one-time database setup.
-- Paste all of this into Supabase: SQL Editor > New query, then press Run.
-- It is safe to run more than once.

-- 1. Each person's saved info (alarm, sounds list, stretches, routine, streak)
create table if not exists public.profiles (
  id uuid primary key references auth.users on delete cascade,
  name text,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;

drop policy if exists "Read own profile" on public.profiles;
drop policy if exists "Create own profile" on public.profiles;
drop policy if exists "Update own profile" on public.profiles;
create policy "Read own profile" on public.profiles for select to authenticated using ((select auth.uid()) = id);
create policy "Create own profile" on public.profiles for insert to authenticated with check ((select auth.uid()) = id);
create policy "Update own profile" on public.profiles for update to authenticated using ((select auth.uid()) = id) with check ((select auth.uid()) = id);

-- 2. Private storage for the sounds people upload or record (each person only sees their own folder)
insert into storage.buckets (id, name, public, file_size_limit)
values ('sounds', 'sounds', false, 26214400)
on conflict (id) do update set public = false, file_size_limit = 26214400;

drop policy if exists "Read own sounds" on storage.objects;
drop policy if exists "Upload own sounds" on storage.objects;
drop policy if exists "Update own sounds" on storage.objects;
drop policy if exists "Delete own sounds" on storage.objects;
create policy "Read own sounds" on storage.objects for select to authenticated
  using (bucket_id = 'sounds' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "Upload own sounds" on storage.objects for insert to authenticated
  with check (bucket_id = 'sounds' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "Update own sounds" on storage.objects for update to authenticated
  using (bucket_id = 'sounds' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "Delete own sounds" on storage.objects for delete to authenticated
  using (bucket_id = 'sounds' and (storage.foldername(name))[1] = (select auth.uid())::text);

-- 3. Let people delete their own account
create or replace function public.delete_my_account()
returns void
language sql
security definer
set search_path = ''
as $$
  delete from auth.users where id = (select auth.uid());
$$;
revoke execute on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
