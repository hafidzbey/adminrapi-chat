-- 0001_init.sql — skema awal AdminRapi Chat (integrasi Supabase + Better Auth).
--
-- Status: KODE INTEGRASI SIAP, BELUM LIVE. Tidak ada project Supabase yang
-- terhubung ke repo ini. Jalankan hanya setelah membuat project dan
-- membaca docs/SUPABASE.md.
--
-- Prinsip:
--   1. Better Auth memiliki tabel identitasnya (user, session, account,
--      verification) dari migrasinya sendiri. File ini tidak membuat
--      tabel user kedua; tabel bisnis merujuk user.id lewat owner_id.
--   2. RLS aktif default-deny di semua tabel, policy owner-only sebagai
--      pertahanan berlapis untuk akses client dengan JWT sub = user id.
--   3. Akses utama lewat server (service role melewati RLS), jadi
--      otorisasi owner WAJIB dicek di server pada setiap query.
--   4. Bucket Storage untuk file user = privat, akses signed URL dari
--      server setelah cek otorisasi.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id text primary key,
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.catalog_items (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  name text not null, price_idr bigint, stock_note text, description text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists catalog_items_owner_idx
  on public.catalog_items (owner_id, created_at desc);

create table if not exists public.faq_entries (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  question text not null, answer text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists faq_entries_owner_idx
  on public.faq_entries (owner_id, created_at desc);

create table if not exists public.chat_drafts (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  buyer_question text not null, draft_reply text not null, used boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists chat_drafts_owner_idx
  on public.chat_drafts (owner_id, created_at desc);

alter table public.profiles enable row level security;

create policy "profiles owner select" on public.profiles
  for select using (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner insert" on public.profiles
  for insert with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner update" on public.profiles
  for update using (id = (auth.jwt() ->> 'sub'))
  with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner delete" on public.profiles
  for delete using (id = (auth.jwt() ->> 'sub'));

alter table public.catalog_items enable row level security;

create policy "catalog_items owner select" on public.catalog_items
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "catalog_items owner insert" on public.catalog_items
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "catalog_items owner update" on public.catalog_items
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "catalog_items owner delete" on public.catalog_items
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.faq_entries enable row level security;

create policy "faq_entries owner select" on public.faq_entries
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "faq_entries owner insert" on public.faq_entries
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "faq_entries owner update" on public.faq_entries
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "faq_entries owner delete" on public.faq_entries
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.chat_drafts enable row level security;

create policy "chat_drafts owner select" on public.chat_drafts
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "chat_drafts owner insert" on public.chat_drafts
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "chat_drafts owner update" on public.chat_drafts
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "chat_drafts owner delete" on public.chat_drafts
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

-- Tanpa JWT ber-klaim sub yang cocok, anon key polos tidak punya akses
-- (default-deny). Tabel Better Auth jangan diekspos ke anon/authenticated;
-- aktifkan RLS tanpa policy publik di tabel-tabel itu.
