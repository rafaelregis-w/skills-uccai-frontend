# gemini.md

## Projeto

**Benzeção do Cantuá** — site imersivo scroll-driven para o trabalho espiritual da Gi (benzedeira). O conceito criativo é o **Jardim Sagrado Digital**: cada interação do visitante é parte de um jardim espiritual vivo (cursor=folha dourada, partículas=vaga-lumes, clique=semente de luz, scroll=caminhar pelo jardim).

O site transforma 3 vídeos curtos (~5-7s cada) da Gi em uma experiência interativa com 7 camadas simultâneas: renderização de frames em canvas, animações GSAP, cursor customizado, partículas flutuantes, áudio ambiente, reações de clique SVG, e elementos descobríveis.

## Instruções de Construção do Site

**OBRIGATÓRIO:** Antes de escrever qualquer código, você DEVE ler TODOS os arquivos da skill na ordem abaixo. Não pule nenhum. Não comece a construir antes de ler todos. Cada arquivo depende dos anteriores.

Todos os arquivos estão em `.agents/skills/benzecao-do-cantua/`:

```
Leia nesta ordem exata:
  1. SKILL.md              → Conceito geral + regras globais
  2. 01-fundacao.md         → Input, checklist, paleta de cores, seções, scroll
  3. 02-preparacao.md       → Análise de vídeo, extração de frames, scaffold, HTML
  4. 03-estilo.md           → CSS completo (degradês, cards, modal, mobile)
  5. 04-js-core.md          → JS: Lenis, canvas, scroll, animações, contadores, marquee, overlay, hero
  6. 05-js-interacoes.md    → JS: cursor folha dourada, partículas vaga-lumes, cliques sementes de luz
  7. 06-js-audio-detalhes.md → JS: áudio, descobríveis, modal + referências + anti-padrões
```

Somente após ler TODOS os 7 arquivos, comece a construir seguindo os steps na ordem em que aparecem.

## Workflow Principal

1. **Analisar vídeos** com `ffprobe` (resolução, duração, fps)
2. **Extrair frames** com `ffmpeg` (150-300 frames WebP no total, 3 vídeos → sequência contínua)
3. **Scaffold** — `index.html`, `css/style.css`, `js/app.js`, `frames/`, `audio/`, `img/`
4. **Construir HTML** com loader, cursor, partículas, header, hero, canvas, overlay, marquee, scroll container, modal
5. **Construir CSS** com paleta de chakras, degradês por seção, side-aligned text, mobile responsive
6. **Construir JS** com as 7 camadas (Lenis, canvas, GSAP, cursor, partículas, áudio, cliques, descobríveis)
7. **Servir** via `python -m http.server 8000` ou `npx serve .`

## Arquitetura do Site

```
Loader → Header (fixo, com botão Inscrever + Mute)
       → Hero (100vh standalone, foto Gi, degradê verde deep→leaf)
       → Circle-wipe (hero sai, canvas revela via clip-path circle)
       → Canvas (fixo, renderiza frames dos 3 vídeos no scroll)
       → Overlay escuro (aparece na seção de stats)
       → Marquee (texto gigante deslizando)
       → Scroll container (800vh+, seções com data-enter/data-leave/data-animation)
       → Modal inscrição (abre via botão no header)
```

Sobre o canvas: partículas, cursor e overlay são camadas fixas empilhadas sobre o canvas de frames.

## Paleta de Cores (Chakras)

| Cor | Hex | Uso |
|-----|-----|-----|
| Verde cantuá | #3A6B55 | Dominante (40%) |
| Dourado ritual | #D4A043 | Acento único: títulos, cursor, CTA (15%) |
| Branco ritual | #FDFCFA | Seções claras (25%) |
| Terra raiz | #2C1E14 | Stats, overlays (10%) |

**Regras inegociáveis:** verde domina; dourado é o único acento; nunca #FFFFFF puro; nunca verde com violeta/roxo.

## Restrições Técnicas

- **Frame speed**: 1.8-2.2 (abaixo de 1.8 fica lento)
- **IMAGE_SCALE**: 0.82-0.90 (nunca cover puro nem contain puro)
- **Hero**: 20%+ do scroll range
- **Scroll height**: 800vh+ para 6+ seções
- **Animações**: 9 tipos, nunca repetir consecutivamente
- **Texto**: sempre nos 40% laterais, nunca centralizado (exceto stats com overlay)
- **Contadores**: sempre animam de 0, nunca estáticos
- **Áudio**: nunca autoplay, inicia no primeiro clique/scroll
- **Cursor**: SVG customizado no desktop, cursor padrão no mobile
- **Partículas**: 40-60 desktop, 15-20 mobile, 3-4 cores misturadas
- **Cliques**: SVG via createElementNS (nunca innerHTML, nunca emojis)
- **Cross-fade**: 8-12 frames nas fronteiras entre vídeos

## Dependências

- **FFmpeg + FFprobe** — extração de frames (devem estar no PATH)
- **Lenis** (CDN) — smooth scroll
- **GSAP + ScrollTrigger** (CDN) — animações
- Sem bundler, sem npm, sem framework — vanilla HTML/CSS/JS

## Assets Atuais

- `fotos/1gi.jpg` — Gi com cocar de penas (para seção "sobre")
- `fotos/2gi.jpg` — Gi em prece junto à árvore (para hero)
- `videos/video1.mp4` — Primeiro vídeo (~5-7s) — colocar aqui o MP4
- `videos/video2.mp4` — Segundo vídeo (~5-7s) — colocar aqui o MP4
- `videos/video3.mp4` — Terceiro vídeo (~5-7s) — colocar aqui o MP4
- Áudio: ainda não fornecido (tambores + natureza em loop)

## Convenções

- Skills ficam em `.agents/skills/<nome>/`
- Cada skill tem SKILL.md como índice + arquivos numerados (01-, 02-, etc.)
- Máximo ~400 linhas por arquivo de skill
- Não criar versões traduzidas (SKILL-PT.md) — manter apenas 1 SKILL.md por skill
- Todo SVG dinâmico deve usar DOM methods (createElementNS), nunca innerHTML
