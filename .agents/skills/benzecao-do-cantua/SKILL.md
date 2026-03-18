---
name: benzecao-do-cantua
description: >
  Cria o site imersivo da Benzeção do Cantuá — Future Medieval sagrado com
  6 vídeos scrubbed Apple-style (video.currentTime + ScrollTrigger), seções
  pinadas com choreografia, 7 sistemas mágicos, estética de manuscrito
  iluminado digital, conversão WhatsApp. Use esta skill sempre que o pedido
  envolver construir, melhorar, refatorar ou corrigir o site da Benzeção,
  da Mestra Gi, da landing espiritual ou do Jardim Sagrado Digital —
  mesmo que o usuário não mencione "skill".
---

# Benzeção do Cantuá — Grimório de Criação

## Visão

**Future Medieval Sagrado** — o ancestral encontra o digital.
O site parece um manuscrito iluminado que ganhou vida: bordas douradas
ornamentais, tipografia cerimonial (Cinzel Decorative), vídeos que avançam
frame-a-frame com o scroll (como apple.com), seções pinadas com choreografia
interna, e 7 sistemas mágicos de interação.

**Benchmark:**
- apple.com/iphone — scrubbed video, pinning, choreografia
- Manuscritos iluminados medievais — bordas, tipografia, dourado sobre pergaminho
- linear.app — glassmorphism elegante
- Awwwards winners — nível de polish esperado

## Os 7 Sistemas Mágicos

| # | Sistema | Elemento | Inspiração |
|---|---------|----------|------------|
| 1 | Trilha de Luz | Cursor + trail dourado | Mão da benzedeira |
| 2 | Vaga-lumes Sagrados | Partículas flutuantes | Jardim sagrado vivo |
| 3 | Sementes de Luz | Mandalas SVG no clique | Plantar intenção |
| 4 | Portais de Energia | Mandala SVG entre seções | Portais do ritual |
| 5 | Revelação Canalizada | Text split char/word | Mensagens de outro plano |
| 6 | Cards Consagrados | 3D tilt + border glow | Objetos sagrados |
| 7 | Botão Magnético | CTA com pull + pulse | Chamado da benzeção |

## Ordem de Leitura

Leia TODOS antes de editar código:

1. `SKILL.md` — visão, sistemas, estrutura, **resumo crítico**
2. `fundacao.md` — produto, paleta, arco emocional, 6 vídeos
3. `preparacao.md` — assets, HTML hooks, scrubbed video setup
4. `estilo.md` — CSS: Future Medieval, glassmorphism, animações
5. `js-core.md` — GSAP: scrubbed video, pins, timelines
6. `js-interacoes.md` — 7 sistemas mágicos
7. `js-audio-detalhes.md` — Jardim Sonoro, modal, WhatsApp, checklist

## Pre-Flight Check (OBRIGATÓRIO)

ANTES de escrever qualquer código, verificar TODOS os itens:

- [ ] Li SKILL.md completo (incluindo Resumo Crítico abaixo)
- [ ] Li fundacao.md (paleta, 6 atos, arco emocional)
- [ ] Li preparacao.md (HTML hooks, scaffold, vídeo setup)
- [ ] Li estilo.md (CSS Future Medieval, glassmorphism)
- [ ] Li js-core.md (GSAP scrubbed video, pins, timelines)
- [ ] Li js-interacoes.md (7 sistemas mágicos)
- [ ] Li js-audio-detalhes.md (Jardim Sonoro, modal)
- [ ] Rodei `bash .agents/skills/benzecao-do-cantua/scripts/audit-skill.sh`
- [ ] Sei quantos vídeos existem no disco
- [ ] Sei a paleta atual (9 cores, ver Resumo Crítico)

**Se QUALQUER item falhar → PARAR e resolver antes de prosseguir.**
Nunca codificar sem completar o pre-flight.

## Resumo Crítico (sempre em contexto)

Informações que NÃO PODEM estar erradas. Mesmo sem ler outros arquivos,
este resumo previne erros graves. Para detalhes, ler arquivo correspondente.

### Paleta Ancestral Cerimonial
| Hex | Nome | Uso |
|-----|------|-----|
| `#0A1610` | Verde abismo | Fundo profundo |
| `#1A3328` | Verde cerimonial | Dominante 40% |
| `#4A7A62` | Verde sálvia | Apoio, transições |
| `#C4943B` | Ouro envelhecido | Acento luz 15% |
| `#DAB96E` | Ouro claro | Brilhos, glow, trail |
| `#B8602A` | Terracota viva | Acento calor 10% |
| `#7A3D20` | Mogno ritual | Stats, overlays |
| `#F5EDE0` | Creme ritual | Tipografia 25% |
| `#1E140D` | Raiz profunda | Contraste 10% |

Nunca #FFFFFF. Nunca violeta/roxo/azul. Ouro = luz. Terracota = calor.

### Técnica de Vídeo
- 6 `<video>` scrubbed: `video.currentTime = scrollProgress * duration`
- Cada seção PINNED com ScrollTrigger (`scrub: 0.5`, `pin: true`)
- Vídeos NÃO autoplay — `pause()` no init, scroll controla currentTime
- Background = SOMENTE vídeos scrubbed (nunca imagem JPG como fundo)

### Estilo
- **Future Medieval**: Cinzel Decorative (títulos ato) + Cormorant Garamond + Outfit
- Glassmorphism pontual como vidro de vitral (nunca véu opaco)
- Bordas ornamentais SVG douradas (`assets/ornate-border.svg`)
- Iluminuras digitais (drop cap com glow dourado)

### Áudio — Jardim Sonoro (2 camadas)
- **Camada 1:** `ambient.mp3` loop, opt-in via botão "Som", Web Audio API, gain fade
- **Camada 2:** `click-bell/bird/wind.mp3` aleatório nos cliques (sementes de luz)
- Nunca autoplay audível. AudioContext no primeiro gesto.

### 7 Sistemas Mágicos (resumo)
1. Cursor + trail dourado (desktop only)
2. Partículas vaga-lumes (canvas, reagem ao scroll)
3. Sementes de luz + som sagrado no clique
4. Portais mandala SVG entre seções
5. Text split char/word (revelação canalizada)
6. Cards 3D tilt + border glow terracota
7. Botão magnético CTA "QUERO BENZER"

## Referências (carregar sob demanda)

| Precisa de... | Leia |
|---------------|------|
| Estilo Future Medieval | `references/future-medieval-guide.md` |
| Receitas GSAP | `references/gsap-patterns.md` |
| Técnica scrubbed video | `references/scroll-video-technique.md` |
| CSS scroll-driven nativo | `references/css-scroll-animations.md` |
| Design tokens / paleta | `references/palette-tokens.md` |
| Checklist de qualidade | `references/quality-checklist.md` |

## Assets Prontos

| Asset | Arquivo | Uso |
|-------|---------|-----|
| Borda ornamental | `assets/ornate-border.svg` | Glass panels (cantos) |
| Portal mandala | `assets/portal-mandala.svg` | Divisor entre seções |
| Sementes de luz | `assets/seed-variations.svg` | 6 variações para clique |
| Cursor folha | `assets/cursor-leaf.svg` | Cursor desktop |
| Template seção | `assets/template-section.html` | HTML de referência |

## Scripts de Validação

| Script | Comando | O que faz |
|--------|---------|-----------|
| `scripts/audit-skill.sh` | `bash scripts/audit-skill.sh` | **Auditoria completa**: skill vs código |
| `scripts/validate-colors.sh` | `bash scripts/validate-colors.sh` | Busca hex antigos |
| `scripts/check-assets.sh` | `bash scripts/check-assets.sh` | Verifica vídeos e fotos |
| `scripts/count-lines.sh` | `bash scripts/count-lines.sh` | Checa limite 500 linhas |

## Arquitetura

```
Intro veil → Header fixo (CTA WhatsApp + mute + menu)
  → 6 seções pinadas, cada uma com:
      → <video> scrubbed (currentTime = scrollProgress * duration)
      → Overlay gradiente
      → Conteúdo (text split, reveals, stats, CTAs)
      → Portal mandala entre seções
  → Footer → Modal (form → WhatsApp)
  → Camadas fixas: partículas canvas + cursor trail (desktop)
```

## Constraints

1. WhatsApp = CTA principal; modal = secundário, sempre leva ao WhatsApp
2. Áudio Jardim Sonoro: 2 camadas (ambient opt-in + cliques sagrados automáticos), nunca autoplay
3. SVG dinâmico usa `createElementNS` (nunca innerHTML)
4. Sem framework, sem bundler — vanilla + CDN (Lenis, GSAP)
5. 6 `<video>` nativos scrubbed (currentTime, não autoplay)
6. Background visual = exclusivamente vídeos scrubbed. Fotos são conteúdo editorial
   opcional dentro de glass panels, NUNCA backgrounds
6. Glassmorphism pontual, nunca véu opaco sobre vídeo
7. Mobile: sem cursor/trail, partículas reduzidas, pins simplificados
8. `prefers-reduced-motion`: vídeo parado no frame 0, sem animações
9. Máximo 500 linhas por arquivo; excesso → mover para `references/`

## Auto-melhoria

1. **Antes de entregar:** rodar `scripts/validate-colors.sh` + `scripts/check-assets.sh`
2. **Após construir:** rodar `scripts/count-lines.sh`
3. **Self-assessment:** Se não parecer Awwwards-worthy, refazer
4. **Gap na skill:** resolver → comentar `[SKILL-GAP]` → atualizar skill → informar
5. **Correção do usuário:** atualizar skill + references ANTES de concluir
