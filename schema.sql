-- Execute no SQL Editor do Supabase como administrador do projeto.
create extension if not exists pgcrypto;
create table if not exists public.profiles (id uuid primary key references auth.users(id) on delete cascade, role text not null default 'reader' check(role in ('reader','admin')));
create table if not exists public.folders (id uuid primary key default gen_random_uuid(), name text not null unique, created_at timestamptz not null default now());
create table if not exists public.files (id uuid primary key default gen_random_uuid(), folder_id uuid not null references public.folders(id), name text not null, storage_path text not null unique, size bigint not null check(size>=0), version integer not null check(version>0), group_id uuid not null, pinned boolean not null default false, deleted_at timestamptz, created_at timestamptz not null default now());
create index if not exists files_folder_date_idx on public.files(folder_id,created_at desc);
create index if not exists files_group_idx on public.files(group_id,version desc);
create or replace function public.is_apoio_admin() returns boolean language sql stable security definer set search_path=public as $$ select exists(select 1 from public.profiles where id=(select auth.uid()) and role='admin') $$;
revoke all on function public.is_apoio_admin() from public;
grant execute on function public.is_apoio_admin() to authenticated;
alter table public.profiles enable row level security;
alter table public.folders enable row level security;
alter table public.files enable row level security;
create policy "profile self read" on public.profiles for select to authenticated using(id=(select auth.uid()));
create policy "folders read" on public.folders for select to authenticated using(true);
create policy "folders admin insert" on public.folders for insert to authenticated with check(public.is_apoio_admin());
create policy "folders admin update" on public.folders for update to authenticated using(public.is_apoio_admin()) with check(public.is_apoio_admin());
create policy "files read" on public.files for select to authenticated using(deleted_at is null or public.is_apoio_admin());
create policy "files admin insert" on public.files for insert to authenticated with check(public.is_apoio_admin());
create policy "files admin update" on public.files for update to authenticated using(public.is_apoio_admin()) with check(public.is_apoio_admin());
insert into storage.buckets(id,name,public) values('apoio-files','apoio-files',false) on conflict(id) do update set public=false;
create policy "apoio storage read" on storage.objects for select to authenticated using(bucket_id='apoio-files' and exists(select 1 from public.files f where f.storage_path=name and (f.deleted_at is null or public.is_apoio_admin())));
create policy "apoio storage admin upload" on storage.objects for insert to authenticated with check(bucket_id='apoio-files' and public.is_apoio_admin());
-- IMPORTANTE: após criar o usuário em Authentication > Users, promova-o manualmente:
-- insert into public.profiles(id,role) values('UUID-DO-USUARIO','admin') on conflict(id) do update set role='admin';
-- Para leitores: insira role='reader'. Nunca exponha service_role no HTML.
