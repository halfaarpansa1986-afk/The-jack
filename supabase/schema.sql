-- THE JACK database setup for Supabase
-- Run this whole file in Supabase > SQL Editor > New query.

create extension if not exists pgcrypto;

create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text not null default 'Gaming News',
  excerpt text not null default '',
  body text not null default '',
  body_html text,
  image_url text,
  published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.posts enable row level security;

-- Public can read published articles only.
drop policy if exists "Public can read published posts" on public.posts;
create policy "Public can read published posts"
on public.posts for select
using (published = true);

-- Signed-in authenticated users can manage posts.
drop policy if exists "Authenticated users can insert posts" on public.posts;
create policy "Authenticated users can insert posts"
on public.posts for insert to authenticated
with check (true);

drop policy if exists "Authenticated users can update posts" on public.posts;
create policy "Authenticated users can update posts"
on public.posts for update to authenticated
using (true) with check (true);

drop policy if exists "Authenticated users can delete posts" on public.posts;
create policy "Authenticated users can delete posts"
on public.posts for delete to authenticated
using (true);

-- Public image bucket for article cover images.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('article-images', 'article-images', true, 5242880, array['image/jpeg','image/png','image/webp'])
on conflict (id) do nothing;

drop policy if exists "Public can view article images" on storage.objects;
create policy "Public can view article images"
on storage.objects for select
using (bucket_id = 'article-images');

drop policy if exists "Authenticated can upload article images" on storage.objects;
create policy "Authenticated can upload article images"
on storage.objects for insert to authenticated
with check (bucket_id = 'article-images');

drop policy if exists "Authenticated can update own article images" on storage.objects;
create policy "Authenticated can update own article images"
on storage.objects for update to authenticated
using (bucket_id = 'article-images')
with check (bucket_id = 'article-images');

drop policy if exists "Authenticated can delete article images" on storage.objects;
create policy "Authenticated can delete article images"
on storage.objects for delete to authenticated
using (bucket_id = 'article-images');
