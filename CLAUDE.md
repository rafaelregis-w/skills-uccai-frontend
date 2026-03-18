# CLAUDE.md

## Produto

**Leia `prd/produto.md` para entender o produto completo.**

**Benzeção Sagrada do Cantuá** é o trabalho espiritual da **Mestra Gislaine Wahbe** — benzedeira consagrada na cachoeira por sua avó Sinhá ainda na infância. Ela realiza benzeções para famílias, bebês, grávidas e pessoas de todas as idades que buscam equilíbrio energético, purificação da alma e renovação espiritual.

**Quem é a Mestra Gi:**
- Benzedeira consagrada em Goiânia e em todo o Brasil
- Mentora espiritual guiada pela preta velha Mãe Maria Benedita
- Autora de 500+ páginas de mensagens espirituais
- Criadora de ferramentas como "Mapa Ascensional", "Mapa Matrix", "Mapa da Mulher"
- Formadora de outros benzedeiros pelo "Curso Benzeção do Cantuá"
- Trabalho de 15+ anos no espaço UCCAI Goiânia

**Frase-símbolo:** _"Seja luz para o mundo e não espere que o mundo seja luz para você"_ — Mãe Maria Benedita

**CTA principal:** "QUERO BENZER" via WhatsApp. Modal é fluxo secundário.

## Projeto (Site)

**Benzeção do Cantuá** — página de vendas imersiva no estilo **Future Medieval Sagrado**: manuscrito iluminado medieval que ganhou vida digital. Animações Apple-style com **6 vídeos scrubbed** (`video.currentTime` controlado pelo scroll), seções pinadas com choreografia interna, tipografia cerimonial (Cinzel Decorative), bordas ornamentais SVG douradas, glassmorphism como vidro de vitral, e 7 sistemas mágicos de interação.

### Os 7 Sistemas Mágicos

| # | Sistema | Interação | Inspiração espiritual |
|---|---------|-----------|----------------------|
| 1 | Trilha de Luz | Cursor + trail dourado | Mão da benzedeira |
| 2 | Vaga-lumes Sagrados | Partículas flutuantes | Jardim sagrado vivo |
| 3 | Sementes de Luz | Mandalas SVG + som sagrado no clique | Plantar intenção |
| 4 | Portais de Energia | Mandala SVG entre seções | Portais do ritual |
| 5 | Revelação Canalizada | Text split char/word | Mensagens de outro plano |
| 6 | Cards Consagrados | 3D tilt + border glow | Objetos sagrados |
| 7 | Botão Magnético | CTA com pull + pulse | Chamado da benzeção |

## Skill

A skill completa fica em `.agents/skills/benzecao-do-cantua/` com esta estrutura:

```
benzecao-do-cantua/
├── SKILL.md                        ← Índice master, visão, constraints
├── fundacao.md                  ← Produto, paleta, 6 atos com vídeos scrubbed
├── preparacao.md                ← Assets, HTML hooks, scrubbed video setup
├── estilo.md                    ← CSS: Future Medieval, glassmorphism, animações
├── js-core.md                   ← GSAP: scrubbed video, pins, timelines, reveals
├── js-interacoes.md             ← 7 sistemas mágicos com código
├── js-audio-detalhes.md         ← Jardim Sonoro (2 camadas), modal, WhatsApp
├── references/
│   ├── future-medieval-guide.md    ← Tipografia, bordas, iluminuras, texturas
│   ├── gsap-patterns.md            ← 10 receitas GSAP prontas
│   ├── scroll-video-technique.md   ← Técnica Apple: video.currentTime + scroll
│   ├── css-scroll-animations.md    ← CSS animation-timeline nativo
│   ├── palette-tokens.md           ← Design tokens + regras cromáticas
│   └── quality-checklist.md        ← Checklist visual + performance
├── scripts/
│   ├── validate-colors.sh          ← Busca hex antigos no projeto
│   ├── check-assets.sh             ← Verifica se 6 vídeos e fotos existem
│   └── count-lines.sh              ← Checa limite 500 linhas por arquivo
└── assets/
    ├── ornate-border.svg           ← Borda ornamental dourada (cantos)
    ├── portal-mandala.svg          ← Mandala para portais entre seções
    ├── seed-variations.svg         ← 6 variações de sementes de luz
    ├── cursor-leaf.svg             ← Folha dourada para cursor desktop
    └── template-section.html       ← Template HTML de seção com hooks
```

### Ordem de Leitura

**OBRIGATÓRIO:** Antes de escrever qualquer código, leia TODOS os arquivos da skill na ordem:

1. `SKILL.md` → Visão, estrutura, referências, scripts, assets
2. `fundacao.md` → Produto, paleta, 6 atos com vídeos scrubbed
3. `preparacao.md` → Assets, HTML hooks, scrubbed video setup
4. `estilo.md` → CSS: Future Medieval, glassmorphism, animações
5. `js-core.md` → GSAP: scrubbed video, pins, timelines, reveals
6. `js-interacoes.md` → 7 sistemas mágicos
7. `js-audio-detalhes.md` → Jardim Sonoro, modal, WhatsApp, scripts

Consultar `references/` sob demanda conforme indicado nos arquivos core.

## Auto-melhoria Obrigatória

A skill se auto-corrige. O Claude NÃO precisa de permissão do usuário para melhorar a skill — DEVE fazer isso automaticamente.

**TODA sessão que modificar código do site DEVE:**

1. **ANTES de começar:** Completar o **Pre-Flight Check** do SKILL.md (ler todos os arquivos na ordem, rodar audit). Se qualquer item falhar, PARAR e resolver.

2. **APÓS cada mudança significativa no código:** Verificar se a mudança contradiz alguma instrução da skill. Se sim, ATUALIZAR O ARQUIVO DA SKILL AUTOMATICAMENTE. Não perguntar — corrigir e informar o que mudou.

3. **ANTES de encerrar a sessão:** Rodar o audit novamente. Se divergências novas surgiram, CORRIGIR AUTOMATICAMENTE antes de considerar o trabalho completo.

4. **Quando resolver algo não documentado:** ADICIONAR AUTOMATICAMENTE a solução ao arquivo de skill relevante + comentar no código com `[SKILL-GAP]`.

5. **Quando encontrar erro na skill:** CORRIGIR AUTOMATICAMENTE o arquivo da skill. Não esperar o usuário pedir. Informar: "Corrigi [arquivo] porque [motivo]."

**A skill é a fonte de verdade viva. Código sem skill atualizada = trabalho incompleto.**

## Workflow

1. **Verificar assets** — `bash .agents/skills/benzecao-do-cantua/scripts/check-assets.sh`
2. **Scaffold** — `index.html`, `css/style.css`, `js/app.js`, `videos/`, `audio/`
3. **Construir HTML** — 6 seções `.act[data-video-scrub]` com template, portais, header, modal
4. **Construir CSS** — Future Medieval: Cinzel Decorative, bordas ornamentais, glassmorphism vitral
5. **Construir JS** — GSAP scrubbed video + Lenis + 7 sistemas mágicos + Jardim Sonoro
6. **Validar** — `bash scripts/validate-colors.sh && bash scripts/count-lines.sh`
7. **Servir** — `python -m http.server 8000` ou `npx serve .`

## Arquitetura

```
Intro veil → Header fixo (CTA WhatsApp + Som + menu)
  → Partículas canvas (vaga-lumes, fixed)
  → Cursor + trail (SVG folha dourada, desktop only)
  → main#experience
      → Ato 1 Hero (PINNED 200vh, video1 scrubbed, text split Cinzel)
      → Portal mandala
      → Ato 2 Benzeção (PINNED 150vh, video2 scrubbed, glass ornamental)
      → Portal mandala
      → Ato 3 Mestra Gi (PINNED 200vh, video3 scrubbed, stats + glow quote)
      → Portal mandala
      → Ato 4 Formatos (PINNED 150vh, video4 scrubbed, cards 3D terracota)
      → Portal mandala
      → Ato 5 Prova (PINNED 150vh, video5 scrubbed, testimonials + contadores)
      → Ato 6 CTA Final (PINNED 150vh, video6 scrubbed, magnético + convergência)
  → Footer → Modal (form → WhatsApp)
```

Cada ato: seção pinada + vídeo scrubbed (`video.currentTime = scrollProgress * duration`) + animações internas.

## Paleta — Ancestral Cerimonial

| Grupo | Cor | Hex | Uso |
|-------|-----|-----|-----|
| Base | Verde abismo | #0A1610 | Fundo profundo, intro veil |
| Base | Verde cerimonial | #1A3328 | Dominante (40%), header, painéis |
| Base | Verde sálvia | #4A7A62 | Apoio, transições, hover |
| Luz | Ouro envelhecido | #C4943B | Acento de luz (15%): títulos, cursor, CTA, portais |
| Luz | Ouro claro | #DAB96E | Brilhos, glow, trail |
| Terra | Terracota viva | #B8602A | Acento de calor (10%): cards, dividers, hover |
| Terra | Mogno ritual | #7A3D20 | Profundidade quente, stats |
| Respiro | Creme ritual | #F5EDE0 | Tipografia principal (25%) |
| Contraste | Raiz profunda | #1E140D | Sombras, contraste (10%) |

**Regras:** verde domina (40%); ouro = luz; terracota = calor; nunca #FFFFFF; nunca violeta/roxo/azul.

## Constraints

- **Vídeos**: 6x `<video>` scrubbed (video.currentTime = scrollProgress * duration)
- **Background**: exclusivamente vídeos scrubbed. Fotos são conteúdo editorial opcional
- **Estilo**: Future Medieval — Cinzel Decorative, bordas ornamentais SVG, iluminuras
- **GSAP**: ScrollTrigger com scrub 0.5 (vídeo), pin, timeline — nível Apple
- **Glassmorphism**: pontual como vidro de vitral, nunca véu opaco
- **Scroll**: 1000vh+ (6 seções pinadas com respiro)
- **Áudio**: Jardim Sonoro — 2 camadas (ambient opt-in + cliques sagrados automáticos), nunca autoplay
- **Cursor**: SVG folha + trail no desktop, padrão no mobile
- **SVG dinâmico**: createElementNS (nunca innerHTML)
- **Tiers**: high/mid/low/minimal — degradação graceful
- **Limite**: 500 linhas máx por arquivo de skill; excesso → references/

## Dependências

- **Lenis** (CDN) — smooth scroll
- **GSAP + ScrollTrigger** (CDN) — animações scroll-driven, scrubbed video
- **Google Fonts** — Cinzel Decorative + Cormorant Garamond + Outfit
- Sem bundler, sem npm, sem framework — vanilla HTML/CSS/JS

## Assets

**Core (background visual — obrigatórios):**
- `videos/video1.mp4` a `video6.mp4` — 6 vídeos (1 por ato, scrubbed)

**Áudio (Jardim Sonoro):**
- `audio/ambient.mp3` — Trilha ambiente: tambores + natureza (loop, opt-in)
- `audio/click-bell.mp3` — SFX: sino sagrado (clique aleatório)
- `audio/click-bird.mp3` — SFX: pássaro (clique aleatório)
- `audio/click-wind.mp3` — SFX: vento (clique aleatório)

**Opcionais (conteúdo editorial, nunca background):**
- `fotos/1gi.jpg` — Gi com cocar (pode usar em glass panel)
- `fotos/2gi.jpg` — Gi em prece (pode usar em glass panel)

**SVG assets da skill:** bordas ornamentais, portal mandala, sementes, cursor.

## Convenções

- Skills ficam em `.agents/skills/<nome>/` (padrão Claude Code)
- Cada skill tem SKILL.md como índice + arquivos numerados + references/ + scripts/ + assets/
- Máximo 500 linhas por arquivo; excesso vai para references/
- Não criar versões traduzidas — manter 1 SKILL.md por skill
- Todo SVG dinâmico usa DOM methods (createElementNS)
- Scripts de validação rodam da raiz do projeto
