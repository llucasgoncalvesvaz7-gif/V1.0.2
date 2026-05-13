-- ── app_settings ─────────────────────────────────────────────────────────────
-- Tabela de configurações globais da plataforma (editável pelo admin sem deploy)

create table if not exists public.app_settings (
  key         text primary key,
  value       text not null default '',
  updated_at  timestamptz not null default now()
);

-- Valores padrão
insert into public.app_settings (key, value) values
  ('whatsapp',      '5511999999999'),
  ('email_suporte', 'suporte@revalida.app')
on conflict (key) do nothing;

-- RLS
alter table public.app_settings enable row level security;

-- Qualquer usuário autenticado pode ler
create policy "app_settings_select_authenticated"
  on public.app_settings
  for select
  using (auth.role() = 'authenticated');

-- Apenas admins podem escrever
create policy "app_settings_write_admin"
  on public.app_settings
  for all
  using (
    exists (
      select 1 from public.profiles
      where id = auth.uid() and is_admin = true
    )
  );
