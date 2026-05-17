create table if not exists public.noticias (
  id uuid primary key default gen_random_uuid(),
  titulo text not null,
  resumo text not null default '',
  blocks jsonb not null default '[]'::jsonb,
  published_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.noticias enable row level security;

create policy "noticias_select_all" on public.noticias
  for select using (true);

create policy "noticias_insert_admin" on public.noticias
  for insert with check (
    exists (
      select 1 from public.profiles
      where id = auth.uid() and is_admin = true
    )
  );

create policy "noticias_update_admin" on public.noticias
  for update using (
    exists (
      select 1 from public.profiles
      where id = auth.uid() and is_admin = true
    )
  );

create policy "noticias_delete_admin" on public.noticias
  for delete using (
    exists (
      select 1 from public.profiles
      where id = auth.uid() and is_admin = true
    )
  );
