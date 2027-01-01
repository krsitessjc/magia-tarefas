# Locadora dos Salvos — versão online

Filmes e séries da família (Angelo, Katty, Cristina) pra assistir no CineVS.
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

Hospedagem temporária: pasta `locadora/` do repositório magia-tarefas
(GitHub Pages já ativo), porque o conector do GitHub não cria repositório
novo. Quando existir o repositório próprio `locadora-dos-salvos` com Pages
ativo, mover esta pasta pra raiz dele e trocar a URL no APK numa v1.2 —
a página antiga pode redirecionar.
