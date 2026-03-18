# Fundação

**Scripts úteis:** `scripts/check-assets.sh` (verificar se vídeos existem)

## Fonte de Verdade

- Produto e copy: `prd/produto.md`
- Conceito visual: **Future Medieval Sagrado**
- Conversão principal: **WhatsApp** ("QUERO BENZER")
- Conversão secundária: **modal** → monta mensagem → abre WhatsApp

## Essência do Produto

Mestra Gislaine Wahbe é uma benzedeira consagrada na cachoeira por sua avó Sinhá
ainda na infância, guiada pela preta velha Mãe Maria Benedita. Seu trabalho
espiritual atende famílias, bebês, grávidas e pessoas de todas as idades em
Goiânia e em todo o Brasil.

**Frase-símbolo:** _"Seja luz para o mundo e não espere que o mundo seja luz
para você"_ — Mãe Maria Benedita

**Tom:** acolhimento, sacralidade, poder feminino ancestral, esperança.
Nunca agressivo comercialmente. A venda acontece pela conexão espiritual.

## Paleta — Ancestral Cerimonial

| Grupo | Cor | Hex | Variável CSS | Papel |
|-------|-----|-----|-------------|-------|
| Base | Verde abismo | `#0A1610` | `--forest-950` | fundo profundo, intro veil |
| Base | Verde cerimonial | `#1A3328` | `--forest-800` | dominante (40%), header, painéis |
| Base | Verde sálvia | `#4A7A62` | `--forest-600` | apoio, transições, hover |
| Luz | Ouro envelhecido | `#C4943B` | `--gold-500` | acento de luz (15%): títulos, cursor, CTA |
| Luz | Ouro claro | `#DAB96E` | `--gold-400` | brilhos, glow, trail |
| Terra | Terracota viva | `#B8602A` | `--terra-500` | acento de calor (10%): cards, dividers |
| Terra | Mogno ritual | `#7A3D20` | `--terra-700` | profundidade quente, stats |
| Respiro | Creme ritual | `#F5EDE0` | `--white-ritual` | tipografia principal (25%) |
| Contraste | Raiz profunda | `#1E140D` | `--earth-900` | sombras, contraste (10%) |

**Regras:** Verde domina (40%); ouro = luz/energia; terracota = terra/calor;
ouro e terracota nunca competem; nunca #FFFFFF; nunca violeta/roxo/azul.

Ver detalhes completos em `references/palette-tokens.md`.

## Arco Emocional — 6 Atos com 6 Vídeos Scrubbed

Cada ato = 1 seção pinada + 1 vídeo scrubbed (Apple-style).
Total de scroll: 1000vh+ para respiro entre atos.

### Ato 1 — Hero (Contemplação)
**Pin:** 200vh | **Vídeo:** video1 (abertura contemplativa)
**Emoção:** Acolhimento, mistério, promessa
**Animações:** Título text split char (Cinzel Decorative) → subtítulo fade →
CTA magnético. Vídeo avança frame-a-frame com scroll (background único).

### Ato 2 — O Que É Benzeção (Curiosidade)
**Pin:** 150vh | **Vídeo:** video2 (plantas sagradas em close)
**Emoção:** Descoberta, interesse
**Animações:** Glass panel ornamental reveal lateral → texto illuminated cap →
parallax da planta. Portal mandala fecha.

### Ato 3 — Mestra Gi (Confiança)
**Pin:** 200vh | **Vídeo:** video3 (Gi em ritual/prece)
**Emoção:** Autoridade, respeito
**Animações:** Video3 scrubbed (Gi em ritual) como background →
stats counter (15+ anos, 500+ páginas) → quote Mãe Benedita com glow.
Portal mandala fecha.

### Ato 4 — Formatos (Decisão)
**Pin:** 150vh | **Vídeo:** video4 (famílias, bebês, grávidas)
**Emoção:** Clareza, escolha
**Animações:** Cards 3D stagger com border glow terracota no hover.
Portal mandala fecha.

### Ato 5 — Prova (Convicção)
**Pin:** 150vh | **Vídeo:** video5 (depoimentos, UCCAI)
**Emoção:** Segurança, certeza
**Animações:** Testimonials reveal → marquee → contadores animados.
Portal mandala fecha.

### Ato 6 — CTA Final (Ação)
**Pin:** 150vh | **Vídeo:** video6 (cachoeira, fechamento ritual)
**Emoção:** Urgência suave, chamado espiritual
**Animações:** CTA magnético ampliado → vaga-lumes convergem →
text split na frase final.

## Tipografia em Movimento

| Tipo | Animação | Fonte |
|------|----------|-------|
| Rótulo de ato ("Ato I") | Fade-in + letter-spacing | Cinzel Decorative |
| Headlines (h1, h2) | Split char, stagger 0.03s | Cormorant Garamond |
| Subtítulos | Split word, stagger 0.08s | Cormorant Garamond |
| Corpo | Fade-up simples | Outfit |
| Quotes espirituais | Split word + glow | Cormorant Garamond italic |
| Stats/números | Counter de 0 | Outfit |
| CTA | Magnético + pulse | Outfit |

## Assets

**Core (obrigatórios):**
- `videos/video1.mp4` a `video6.mp4` — 1 por ato, scrubbed (são o background visual)
- `audio/ambient.mp3` — Tambores + natureza (opcional)

**Opcionais (conteúdo editorial, nunca background):**
- `fotos/1gi.jpg` — Gi com cocar (pode usar dentro de glass panel no Ato 3)
- `fotos/2gi.jpg` — Gi em prece (pode usar dentro de glass panel)

Background visual = exclusivamente vídeos scrubbed. Fotos são conteúdo opcional.

---
**Navegação:** [← SKILL.md](SKILL.md) | [→ Próximo: preparacao.md](preparacao.md)
