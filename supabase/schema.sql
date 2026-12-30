-- Uygulama verileri: kullanıcıya özel JSON satırı
-- (sipariş, ödeme, gider ve ay bilgileri tek satırda tutulur)

create table if not exists public.app_data (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  data jsonb not null,
  created_at timestamptz not null default now()
);

alter table public.app_data enable row level security;

drop policy if exists "Users can view own app_data" on public.app_data;
create policy "Users can view own app_data" on public.app_data
  for select
  using (auth.uid() = user_id);

drop policy if exists "Users can insert own app_data" on public.app_data;
create policy "Users can insert own app_data" on public.app_data
  for insert
  with check (auth.uid() = user_id);

drop policy if exists "Users can update own app_data" on public.app_data;
create policy "Users can update own app_data" on public.app_data
  for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete own app_data" on public.app_data;
create policy "Users can delete own app_data" on public.app_data
  for delete
  using (auth.uid() = user_id);
