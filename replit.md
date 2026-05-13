# Revalida — 2ª Fase

App de preparação para a 2ª fase do Revalida, com treinos de estações clínicas, checklists, rankings e gamificação.

## Run & Operate

- `pnpm --filter @workspace/revalida run dev` — rodar o frontend (porta dinâmica via PORT)
- `pnpm --filter @workspace/api-server run dev` — rodar o API server (porta 5000)
- `pnpm run typecheck` — typecheck completo em todos os pacotes
- `pnpm run build` — typecheck + build de todos os pacotes
- Required env: `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`

## Stack

- pnpm workspaces, Node.js 24, TypeScript 5.9
- Frontend: React + Vite + Tailwind CSS v4
- Auth + DB: Supabase (auth, realtime, storage)
- UI: shadcn/ui (Radix primitives)
- Routing: wouter
- Forms: react-hook-form + zod
- API: Express 5 (api-server)
- Build: Vite

## Where things live

- `artifacts/revalida/` — app principal (React/Vite)
- `artifacts/revalida/src/pages/` — todas as páginas
- `artifacts/revalida/src/pages/admin/` — painel administrativo
- `artifacts/revalida/src/pages/training/` — fluxo de treino de estações
- `artifacts/revalida/src/components/` — componentes compartilhados
- `artifacts/revalida/src/lib/` — serviços e utilitários (Supabase calls)
- `artifacts/revalida/src/contexts/` — contexts (Auth, Realtime, Training, Theme)
- `artifacts/revalida/supabase/` — migrações SQL
- `artifacts/api-server/` — Express API (ainda não usado pelo frontend)
- `lib/api-spec/openapi.yaml` — spec OpenAPI

## Architecture decisions

- Frontend se comunica diretamente com Supabase (sem passar pelo api-server).
- Autenticação gerenciada pelo Supabase Auth com sessão persistente.
- Realtime via Supabase Realtime para sincronização de sessões multiplayer.
- Gamificação e streaks armazenados em tabelas Supabase com RLS.
- Admin panel protegido por flag `is_admin` no perfil do usuário.

## Product

- Login/cadastro com Supabase Auth
- Tela inicial com streak e progresso
- Treino solo e multiplayer de estações OSCE/Revalida
- Checklists interativos por estação (médico e paciente)
- Rankings e conquistas (gamificação)
- Resumos e notas de estudo
- Plano de estudos
- Notícias
- Painel admin: builder de checklists, editor de resumos/notícias, gestão de usuários, observabilidade

## User preferences

- App em português (pt-BR)
- Supabase como backend principal

## Gotchas

- Variáveis de ambiente `VITE_SUPABASE_URL` e `VITE_SUPABASE_ANON_KEY` são obrigatórias.
- O frontend usa `BASE_PATH` do ambiente para roteamento correto (wouter base).
- O multiplayer usa Supabase Realtime channels — requer políticas RLS corretas no Supabase.

## Pointers

- See the `pnpm-workspace` skill for workspace structure, TypeScript setup, and package details
- Supabase migrations SQL: `artifacts/revalida/supabase/`
