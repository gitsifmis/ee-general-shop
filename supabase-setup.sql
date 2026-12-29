-- E & E GENERAL SHOP cloud database
-- Run this whole script in Supabase Dashboard > SQL Editor > New query.

create table if not exists public.shop_records (
  owner_id uuid not null references auth.users(id) on delete cascade,
  store_name text not null default 'ee-general-shop',
  store text not null,
  record_id text not null,
  payload jsonb not null,
  record_updated_at bigint not null default (extract(epoch from now()) * 1000)::bigint,
  created_at timestamptz not null default now(),
  primary key (owner_id, store_name, store, record_id)
);

create index if not exists shop_records_owner_store_idx
  on public.shop_records (owner_id, store_name);

alter table public.shop_records enable row level security;

-- Each signed-in account can only read or change its own records.
drop policy if exists "Users can read their own shop records" on public.shop_records;
create policy "Users can read their own shop records"
  on public.shop_records for select
  to authenticated
  using (auth.uid() = owner_id);

drop policy if exists "Users can insert their own shop records" on public.shop_records;
create policy "Users can insert their own shop records"
  on public.shop_records for insert
  to authenticated
  with check (auth.uid() = owner_id);

drop policy if exists "Users can update their own shop records" on public.shop_records;
create policy "Users can update their own shop records"
  on public.shop_records for update
  to authenticated
  using (auth.uid() = owner_id)
  with check (auth.uid() = owner_id);

drop policy if exists "Users can delete their own shop records" on public.shop_records;
create policy "Users can delete their own shop records"
  on public.shop_records for delete
  to authenticated
  using (auth.uid() = owner_id);

-- Do not disable Row Level Security. Do not expose a service-role/secret key in the app.
