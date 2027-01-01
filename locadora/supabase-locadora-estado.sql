-- Locadora dos Salvos: sincronização de status/nota entre aparelhos.
-- Rodar UMA vez no SQL Editor do Supabase, projeto mercado-de-casa
-- (conta krsitessjc, login pelo botão ChatGPT). Não mexe em nenhuma
-- tabela existente (produtos/compras ficam intactas).
--
-- Risco assumido e documentado: leitura e escrita anon (chave publicável
-- que já está no app do Mercado). Quem tiver a chave pode alterar
-- status/nota de filmes — impacto baixo, sem dado pessoal, sem DELETE.
-- O catálogo em si fica no GitHub (titles.json), não aqui.

create table if not exists public.locadora_estado (
  id text primary key,
  status text check (status in ('quero','assistido')),
  rating int check (rating between 0 and 5),
  updated_at timestamptz not null default now()
);

alter table public.locadora_estado enable row level security;

drop policy if exists locadora_estado_select on public.locadora_estado;
create policy locadora_estado_select on public.locadora_estado
  for select to anon using (true);

drop policy if exists locadora_estado_insert on public.locadora_estado;
create policy locadora_estado_insert on public.locadora_estado
  for insert to anon with check (true);

drop policy if exists locadora_estado_update on public.locadora_estado;
create policy locadora_estado_update on public.locadora_estado
  for update to anon using (true) with check (true);
-- Sem policy de DELETE: anon não apaga nada.
