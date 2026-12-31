-- =====================================================================
-- Erkezköy Plise Perde — Gelir/Gider Uygulaması
-- Supabase şeması: tek yönetici / tek JSON veri satırı + RLS
-- Bu dosya Supabase SQL Editor'da bir kez çalıştırılır.
-- =====================================================================

-- Uygulama verileri: kullanıcıya özel JSON satırı
-- (sipariş, ödeme, gider, ay ve geçmiş tek JSON belgesinde tutulur)
create table if not exists public.app_data (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Satır düzeyinde güvenlik
alter table public.app_data enable row level security;

drop policy if exists "Users can view own app_data" on public.app_data;
create policy "Users can view own app_data" on public.app_data
  for select using (auth.uid() = user_id);

drop policy if exists "Users can insert own app_data" on public.app_data;
create policy "Users can insert own app_data" on public.app_data
  for insert with check (auth.uid() = user_id);

drop policy if exists "Users can update own app_data" on public.app_data;
create policy "Users can update own app_data" on public.app_data
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users can delete own app_data" on public.app_data;
create policy "Users can delete own app_data" on public.app_data
  for delete using (auth.uid() = user_id);

-- updated_at alanını otomatik güncelle
create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists app_data_set_updated_at on public.app_data;
create trigger app_data_set_updated_at
  before update on public.app_data
  for each row execute function public.set_updated_at();

-- Rol yetkileri (RLS politikalarıyla birlikte çalışır)
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on public.app_data to authenticated;
