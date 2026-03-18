# Benzeção Sagrada do Cantuá

Skill + site imersivo para o trabalho espiritual da **Mestra Gislaine Wahbe** — benzedeira consagrada em Goiania e em todo o Brasil.

## O Que E

Uma **skill do Claude Code** que ensina a IA a construir uma pagina de vendas imersiva no estilo **Future Medieval Sagrado** com animacoes Apple-style (6 videos scrubbed frame-a-frame via scroll), 7 sistemas magicos de interacao e conversao via WhatsApp.

**Produto:** Benzecao para familias, bebes, gravidas e pessoas de todas as idades.
**CTA:** "QUERO BENZER" via WhatsApp.

## Estrutura da Skill

```
.agents/skills/benzecao-do-cantua/
├── SKILL.md                  ← Indice master (Pre-Flight + Resumo Critico)
├── fundacao.md               ← Produto, paleta, 6 atos com videos scrubbed
├── preparacao.md             ← Assets, HTML hooks, scaffold
├── estilo.md                 ← CSS: Future Medieval, glassmorphism
├── js-core.md                ← GSAP: scrubbed video, pins, timelines
├── js-interacoes.md          ← 7 sistemas magicos
├── js-audio-detalhes.md      ← Jardim Sonoro, modal, WhatsApp
├── references/
│   ├── future-medieval-guide.md
│   ├── gsap-patterns.md
│   ├── scroll-video-technique.md
│   ├── css-scroll-animations.md
│   ├── palette-tokens.md
│   └── quality-checklist.md
├── scripts/
│   ├── audit-skill.sh        ← Auditoria: skill vs codigo
│   ├── validate-colors.sh
│   ├── check-assets.sh
│   └── count-lines.sh
└── assets/
    ├── ornate-border.svg
    ├── portal-mandala.svg
    ├── seed-variations.svg
    ├── cursor-leaf.svg
    └── template-section.html
```

## Como Usar

### Para IAs (Claude, Gemini, Codex)

1. Ler `CLAUDE.md` (ou `gemini.md` / `codex.md`)
2. Ler TODOS os arquivos da skill na ordem definida no `SKILL.md`
3. Completar o **Pre-Flight Check** antes de codificar
4. Rodar `bash .agents/skills/benzecao-do-cantua/scripts/audit-skill.sh` antes e depois

### Para Desenvolvedores

1. Clone o repo
2. Coloque os videos em `videos/video1.mp4` a `video6.mp4` (nao commitados por tamanho)
3. Coloque os audios em `audio/` (nao commitados)
4. Abra `index.html` com `python -m http.server 8000`

## Paleta — Ancestral Cerimonial

| Cor | Hex | Uso |
|-----|-----|-----|
| Verde abismo | `#0A1610` | Fundo profundo |
| Verde cerimonial | `#1A3328` | Dominante 40% |
| Verde salvia | `#4A7A62` | Apoio |
| Ouro envelhecido | `#C4943B` | Acento luz 15% |
| Ouro claro | `#DAB96E` | Brilhos, glow |
| Terracota viva | `#B8602A` | Acento calor 10% |
| Mogno ritual | `#7A3D20` | Stats, overlays |
| Creme ritual | `#F5EDE0` | Tipografia 25% |
| Raiz profunda | `#1E140D` | Contraste 10% |

## Tecnica: 6 Videos Scrubbed (Apple-Style)

Cada ato do site e uma secao **pinada** com video que avanca frame-a-frame conforme o scroll:

```
video.currentTime = scrollProgress * video.duration
```

Usando GSAP ScrollTrigger com `scrub: 0.5` e `pin: true`.

## Os 7 Sistemas Magicos

| # | Sistema | Interacao | Inspiracao |
|---|---------|-----------|------------|
| 1 | Trilha de Luz | Cursor + trail dourado | Mao da benzedeira |
| 2 | Vaga-lumes | Particulas flutuantes | Jardim sagrado |
| 3 | Sementes de Luz | Mandalas SVG + som no clique | Plantar intencao |
| 4 | Portais de Energia | Mandala entre secoes | Portais do ritual |
| 5 | Revelacao Canalizada | Text split char/word | Mensagens de outro plano |
| 6 | Cards Consagrados | 3D tilt + border glow | Objetos sagrados |
| 7 | Botao Magnetico | CTA com pull + pulse | Chamado da benzecao |

## Audio — Jardim Sonoro

2 camadas independentes:
- **Ambient:** `ambient.mp3` em loop (opt-in via botao "Som")
- **Cliques sagrados:** `click-bell/bird/wind.mp3` aleatorio nos cliques

## Auto-melhoria

A skill se auto-corrige. Toda sessao:
1. Roda `audit-skill.sh` no inicio
2. Corrige divergencias automaticamente
3. Roda audit novamente no fim

## Assets Necessarios (nao commitados)

Estes arquivos sao grandes demais para git. Coloque manualmente:

```
videos/video1.mp4 ... video6.mp4   (6 videos, 5-7s cada)
audio/ambient.mp3                   (trilha ambiente)
audio/click-bell.mp3                (SFX sino)
audio/click-bird.mp3                (SFX passaro)
audio/click-wind.mp3                (SFX vento)
fotos/1gi.jpg                       (opcional)
fotos/2gi.jpg                       (opcional)
```

## Dependencias

- **Lenis** (CDN) — smooth scroll
- **GSAP + ScrollTrigger** (CDN) — animacoes scroll-driven
- **Google Fonts** — Cinzel Decorative + Cormorant Garamond + Outfit
- Sem npm, sem bundler — vanilla HTML/CSS/JS

## Licenca

Projeto privado. Benzeção Sagrada do Cantuá - Mestra Gislaine Wahbe.
