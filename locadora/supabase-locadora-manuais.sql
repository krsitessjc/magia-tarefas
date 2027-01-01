-- Locadora dos Salvos: títulos adicionados manualmente no app (botão +).
-- Rodar UMA vez no SQL Editor do Supabase, projeto mercado-de-casa
-- (conta krsitessjc, login pelo botão ChatGPT). Não mexe em nenhuma
-- tabela existente (produtos/compras/locadora_estado ficam intactas).
--
-- Risco assumido e documentado: leitura e escrita anon (chave publicável
-- que já está no app). Quem tiver a chave pode inserir/alterar títulos
-- manuais da locadora — impacto baixo, sem dado pessoal, sem DELETE.
-- Enquanto a tabela não existir, o app guarda o título manual no
-- aparelho (localStorage) e avisa "salvo neste aparelho"; na próxima
-- abertura com a tabela criada, ele envia os pendentes sozinho.

create table if not exists public.locadora_manuais (
  id text primary key,
  title text not null,
  kind text check (kind in ('filme','serie')),
  owner text check (owner in ('angelo','katty','cristina','kelly')),
  poster_url text,
  year int,
  genre text,
  synopsis text,
  created_at timestamptz not null default now()
);

alter table public.locadora_manuais enable row level security;

drop policy if exists locadora_manuais_select on public.locadora_manuais;
create policy locadora_manuais_select on public.locadora_manuais
  for select to anon using (true);

drop policy if exists locadora_manuais_insert on public.locadora_manuais;
create policy locadora_manuais_insert on public.locadora_manuais
  for insert to anon with check (true);

drop policy if exists locadora_manuais_update on public.locadora_manuais;
create policy locadora_manuais_update on public.locadora_manuais
  for update to anon using (true) with check (true);
-- Sem policy de DELETE: anon não apaga nada.

grant select, insert, update on public.locadora_manuais to anon;
