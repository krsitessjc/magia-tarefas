# Locadora dos Salvos — versão online

Filmes e séries da família (Angelo, Katty, Cristina, Kelly) pra assistir no CineVS.
Esta pasta é a fonte online do app: o APK Android abre esta página numa
WebView, então título novo publicado aqui aparece no celular sozinho, sem
instalar APK novo (igual Magia & Tarefas e Mercado de Casa).

- `index.html` — o app (busca `titles.json` e `estado.json` desta pasta,
  com reserva no raw.githubusercontent.com).
- `titles.json` — catálogo (203 títulos em 01/01/2027: Angelo 106, Katty 78,
  Cristina 19). Título novo entra aqui (varredura de sexta dos salvos do
  Instagram + importações), via commit neste repositório.
- `estado.json` — status/nota vindos do Space Muse, aplicados na abertura
  quando o aparelho ainda não tem marcação local.
- Status/nota marcados no app ficam no aparelho (localStorage) e são
  enviados ao Supabase (tabela `locadora_estado`, projeto mercado-de-casa)
  assim que ela existir — ver `supabase-locadora-estado.sql`. Com a tabela
  criada, status/nota sincronizam entre aparelhos e a varredura de sexta
  devolve as marcações pro Space. Sem a tabela, o app mostra
  "📱 status neste aparelho" e nada quebra.

- Botão **+** (adicionar manual): nome + dono (Angelo/Katty/Cristina/Kelly) +
  tipo (filme/série). Ao buscar, o próprio app procura capa e informações
  na hora — TVmaze pra série, Wikipedia PT pra filme, só com casamento de
  título confiável; ambíguo salva sem capa (placeholder) em vez de capa
  errada — e mostra a prévia pra confirmar. Título que já existe na lista
  da pessoa não duplica (o app avisa). O manual é gravado na tabela
  Supabase `locadora_manuais` (projeto mercado-de-casa; criar uma vez com
  `supabase-locadora-manuais.sql`) e aparece em qualquer aparelho; sem a
  tabela, fica guardado no aparelho ("salvo neste aparelho") e sobe
  sozinho na próxima abertura depois que a tabela existir. Na varredura
  de sexta, os manuais novos são importados pro Space Muse
  (`addtitle`, source manual) e entram no `titles.json` publicado via
  `sincronizar-locadora.py`, sem duplicar.

Hospedagem temporária: pasta `locadora/` do repositório magia-tarefas
(GitHub Pages já ativo), porque o conector do GitHub não cria repositório
novo. Quando existir o repositório próprio `locadora-dos-salvos` com Pages
ativo, mover esta pasta pra raiz dele e trocar a URL no APK numa v1.2 —
a página antiga pode redirecionar.

Capas (01/01/2027): as 203 capas são recortes dos prints do CineVS que o
Angelo enviou (JPGs fonte em `capas/`, embutidas como data URI no
`titles.json` porque o conector GitHub só publica texto). Auditoria achou
55 capas erradas de 169 buscadas na internet (ex.: Sobrenatural com capa
do Drácula), por isso capa existente nunca é substituída por busca
automática; busca só pra título novo sem capa, marcada `posterReview`.
