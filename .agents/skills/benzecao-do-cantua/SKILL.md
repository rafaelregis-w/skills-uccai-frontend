---
name: benzecao-do-cantua
description: >
  Cria o site imersivo da Benzecao do Cantua. Use SEMPRE que o usuario pedir
  para construir, criar, montar ou atualizar o site da Benzecao, site da Gi,
  site do Cantua, site espiritual, site de benzecao, site scroll-driven com
  video, site com frames de video, landing page da Gi, site imersivo com
  animacoes, ou qualquer projeto relacionado ao Cantua, benzedeira Gi, ou
  jardim sagrado digital. Tambem acione quando mencionar "7 camadas",
  "frames de video em canvas", "cursor sagrado", ou "particulas vaga-lumes".
---

# Benzecao do Cantua — Jardim Sagrado Digital

Site imersivo scroll-driven para a **Benzecao do Cantua**, experiencia de cura espiritual conduzida por **Gi**, benzedeira brasileira. O conceito criativo e o de um **Jardim Sagrado Digital** — cada elemento do site faz parte de um jardim vivo e sagrado:

- **Cursor** = folha dourada que gira suavemente seguindo o mouse, deixando rastro de luz
- **Particulas** = vaga-lumes sagrados flutuando para cima como bencaos
- **Clique** = plantar uma semente de luz — um SVG (folha, flor, borboleta, passaro) cresce, brilha e dissolve
- **Scroll** = caminhar mais fundo no jardim, mais fundo na experiencia espiritual
- **Frames** = 3 videos da Gi contam a jornada: meditacao -> despertar -> convite
- **Audio** = tambores suaves + sons da natureza em loop hipnotico, volume reage ao scroll
- **Secoes escuras** = entrar em uma caverna/templo dentro do jardim
- **CTA** = o chamado no coracao do jardim — formulario de inscricao

Este skill e **autossuficiente** — contem TODAS as instrucoes necessarias para construir o site completo.

---

## Objetivo

Entregar um site funcional composto por:
- `index.html` — estrutura completa com loader ritual, hero, canvas, secoes, modal sagrado
- `css/style.css` — estilos premium com paleta verde+dourado, responsivo, acessivel
- `js/app.js` — 7 camadas de interacao (frames, GSAP, cursor, particulas, audio, cliques, descobriveis)
- `frames/` — 150-300 frames WebP extraidos dos 3 videos MP4 em `videos/`

O site deve ser servivel via `python -m http.server 8000`, funcionar em desktop e mobile, e fazer o visitante sentir que entrou num jardim sagrado vivo.

---

## IMPORTANTE: Ordem de Execucao Obrigatoria

Este skill esta dividido em 6 arquivos. Voce **DEVE ler TODOS os arquivos na ordem abaixo ANTES de comecar qualquer trabalho**. Nao pule nenhum arquivo. Cada arquivo contem instrucoes essenciais que dependem dos anteriores:

| # | Arquivo | Conteudo |
|---|---------|----------|
| 1 | [01-fundacao.md](01-fundacao.md) | Input, Checklist Premium (25 itens), Paleta de Cores, Estrutura das 8 Secoes, Distribuicao de Scroll com silencios dramaticos |
| 2 | [02-preparacao.md](02-preparacao.md) | Steps 1-4: Analise de video (ffprobe), extracao de frames (ffmpeg), scaffold, HTML completo com loader ritual e hero parallax |
| 3 | [03-estilo.md](03-estilo.md) | Step 5: CSS completo com breathing animations, modal sagrado, reduced motion |
| 4 | [04-js-core.md](04-js-core.md) | Steps 6a-6i: Device detection, loader ritual, first touch, Lenis, canvas com frame interpolation, crescendo emocional, animacoes, hero parallax |
| 5 | [05-js-interacoes.md](05-js-interacoes.md) | Steps 6j-6l: Cursor folha dourada com breathing, particulas reativas ao scroll e idle, cliques sementes de luz |
| 6 | [06-js-audio-detalhes.md](06-js-audio-detalhes.md) | Steps 6m-6p: Audio com crescendo, modal sagrado, descobriveis, init + referencias + anti-padroes + troubleshooting |

Somente apos ler TODOS os 6 arquivos, comece a construir seguindo os steps na ordem em que aparecem.

---

## Regras

### NUNCA faca
- NUNCA use `innerHTML` ou template literals HTML — use `document.createElementNS` para SVG e `createElement` para HTML
- NUNCA use branco puro `#FFFFFF` — sempre `#FDFCFA`
- NUNCA use cores laranja, azul ou vermelho — paleta e APENAS verde + dourado + creme + terra
- NUNCA faca audio autoplay — inicie na primeira interacao do usuario
- NUNCA repita o mesmo tipo de animacao em secoes consecutivas
- NUNCA prossiga sem ffmpeg/ffprobe instalados — avise o usuario

### SEMPRE faca
- SEMPRE use `#D4A043` (dourado) para CTA, titulos e destaques
- SEMPRE desative cursor customizado no mobile
- SEMPRE aplique cross-fade de 10 frames nas fronteiras entre videos
- SEMPRE implemente `prefers-reduced-motion` para acessibilidade
- SEMPRE sirva via HTTP (nunca `file://`)
- SEMPRE carregue frames em 2 fases (10 primeiros rapido, resto em background)

### Tratamento de erros
- Se os videos MP4 nao existirem em `videos/`, pergunte ao usuario onde estao
- Se ffmpeg falhar, mostre o erro e sugira reinstalar
- Se o dispositivo for fraco (< 2 cores), desative particulas e cursor customizado automaticamente
- Se o audio nao tocar (browser bloqueia), falhe silenciosamente — nao quebre o site

---

## Casos de Teste

Prompts que DEVEM acionar esta skill:

1. "Construa o site da Benzecao do Cantua usando os videos na pasta videos/"
2. "Cria o site da Gi com as 7 camadas de interacao"
3. "Monta o site scroll-driven do Cantua com os frames dos videos"

Resultado esperado: site funcional com `index.html`, `style.css`, `app.js` e pasta `frames/`, servivel via HTTP, com todas as 7 camadas ativas em desktop e versao simplificada no mobile.
