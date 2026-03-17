# 01 — Fundacao: Input, Checklist, Cores, Secoes

---

## Entrada (Input)

O usuario fornece:

- **3 arquivos de video** (MP4, ~5-7s cada) seguindo a narrativa:
  - Video 1: Gi na natureza, de costas, meditando
  - Video 2: Gi se vira, abre os olhos, sorri
  - Video 3: Gi em prece olhando para a camera — convite
- **2 fotos da Gi** (JPG) para hero e secao sobre
- **1 arquivo de audio ambiente** (MP3) — tambores + sons da natureza
- Opcionalmente: sons de clique (sino, passaro, vento)

Se o usuario nao fornecer algo, perguntar brevemente ou usar padroes criativos coerentes com o tema.

---

## Checklist Premium (Inegociavel)

### Base (Camadas 1-2)

1. **Lenis smooth scroll** — scroll nativo parece "pagina web", Lenis parece "experiencia"
2. **9 tipos de animacao** — nunca repetir a mesma animacao de entrada consecutivamente
3. **Revelacoes escalonadas** — label -> titulo -> corpo -> CTA, nunca tudo de uma vez
4. **Sem cards glassmorphism** — texto em fundos limpos, hierarquia via tamanho/peso/cor
5. **Variedade de direcao** — secoes entram de direcoes diferentes (esquerda, direita, cima, escala, clip, blur)
6. **Overlay escuro para stats** — opacidade 0.88-0.92, contadores animam subindo, unica vez centralizado e OK
7. **Marquee horizontal** — pelo menos um texto gigante deslizando no scroll (10vw+)
8. **Animacoes de contador** — todos os numeros contam de 0, nunca aparecem estaticos
9. **Tipografia massiva** — hero 12rem+, titulos de secao 4rem+, marquee 10vw+
10. **CTA persiste** — `data-persist="true"` mantem secao final visivel, nunca desaparece
11. **Hero destaque + scroll generoso** — hero recebe 20%+ de range, 800vh+ total para 8 secoes
12. **Texto alinhado nas laterais** — todo texto nas zonas externas de 40% (`align-left`/`align-right`), exceto stats com overlay
13. **Circle-wipe hero** — hero standalone 100vh, canvas revela via `clip-path: circle()`
14. **Frame speed 1.8-2.2** — animacao dos videos completa em ~55% do scroll

### Imersao (Camadas 3-7)

15. **Cursor SVG customizado** — cursor tematico com glow radial, pointer-events:none, desativado no mobile
16. **Particulas flutuantes** — canvas dedicado, 40 desktop / 15 mobile, 4 cores misturadas
17. **Audio respeita autoplay** — nunca autoplay, inicia no primeiro clique/scroll, sempre botao mute
18. **Reacoes de clique sao SVG + particulas** — nunca emojis, sempre SVGs animados com burst
19. **Cross-fade multi-video** — com 3 videos, blend de 10 frames nas fronteiras
20. **Elementos descobriveis** — dicas interativas, revelam no clique com feedback de animacao
21. **Sistema de cores semantico** — 7 cores nomeadas com papeis e proporcoes definidas

### Especifico da Benzecao do Cantua

22. **Botao Inscrever no header** — sempre visivel, abre modal com formulario no proprio site
23. **Fotos da Gi presentes** — hero (foto 2, prece) e secao sobre (foto 1, cocar)
24. **Secoes alternadas** — metade escuro, metade claro, com degrades entre elas
25. **Elementos desbloqueáveis** — placeholders marcados para conteudo futuro

---

## Paleta de Cores (Baseada nos Chakras + Fotos da Gi)

### Tabela Principal

| Cor | Hex | Chakra | Papel | % |
|-----|-----|--------|-------|---|
| Verde cantua | #3A6B55 | Coracao — cura, amor | Dominante, fundos, secoes de cura | 40% |
| Dourado ritual | #D4A043 | Coroa — conexao divina | Acento UNICO: titulos, cursor, particulas, CTA | 15% |
| Branco ritual | #FDFCFA | Pureza, paz | Secoes de respiracao | 25% |
| Terra raiz | #2C1E14 | Ancestralidade | Secao stats, texto escuro, overlays | 10% |

### Variaveis CSS (TODAS as variacoes)

```css
:root {
  /* === Verdes — cor dominante, cura e natureza === */
  --green-deep: #1B3D2F;
  --green-forest: #2A5E42;
  --green-cantua: #3A6B55;
  --green-leaf: #5A9E78;
  --green-soft: #8BC4A0;
  --green-mist: #E8F5EE;

  /* === Dourados — acento unico, conexao divina === */
  --gold-deep: #8B6914;
  --gold-ritual: #D4A043;
  --gold-light: #E8C87A;
  --gold-mist: #FBF3E0;

  /* === Neutros === */
  --white: #FDFCFA;
  --white-warm: #F7F4EF;
  --earth: #2C1E14;
  --earth-light: #5C4333;

  /* === Tipografia === */
  --font-display: 'Cormorant Garamond', serif;
  --font-body: 'Outfit', sans-serif;
}
```

### Regras de Cor (Inegociaveis)

- **Verde domina (40%).** Dourado e o unico acento (15%)
- **Dourado #D4A043 para CTA, titulos, cursor e particulas**
- **Nunca #FFFFFF puro** — sempre #FDFCFA (branco quente)
- **Nunca misturar verde com violeta/roxo**
- **Degrades entre secoes**: verde-deep -> verde-soft, verde -> terra, terra -> dourado
- **Particulas usam 2 familias** de cor: verdes + dourados
- **Cada numero de estatistica** alterna entre verde-soft e gold-ritual

---

## Estrutura das Secoes (8 secoes)

| # | Secao | Fundo | Degrade |
|---|-------|-------|---------|
| 1 | Hero + foto da Gi (prece) | green-deep -> green-cantua | `linear-gradient(170deg, #1B3D2F, #2A5E42, #3A6B55, #5A9E78)` |
| 2 | Sobre (about) + foto da Gi (cocar) | branco #FDFCFA | Solido, acentos dourados |
| 3 | Chamado dourado | terra -> dourado | `linear-gradient(135deg, #2C1E14, #8B6914, #D4A043)` |
| 4 | Marquee | green-deep #1B3D2F | Solido, textos ghost dourados e verdes |
| 5 | Features (4 cards) | green-deep -> green-forest | `linear-gradient(180deg, #1B3D2F, #2A5E42)` |
| 6 | Depoimento (testimonial) | green-forest -> green-cantua | `linear-gradient(180deg, #1B3D2F, #2A5E42, #3A6B55)` |
| 7 | Estatisticas (stats) | terra #2C1E14 | `linear-gradient(180deg, #2C1E14, #1a1510)` |
| 8 | Footer | green-forest -> green-deep | `linear-gradient(180deg, #2A5E42, #1B3D2F)` |

---

## Distribuicao de Scroll (3 Videos)

| Range | Conteudo | Frames |
|-------|----------|--------|
| 0%-6% | Hero visivel, canvas revela via circle-wipe | — |
| 6%-28% | Video 1 (Gi meditando) + textos "Cura" e "Fe" nas laterais | frame_0001 ate V1_END |
| 28%-33% | **SILENCIO** — so video, sem texto. Particulas diminuem | transicao |
| 33%-55% | Video 2 (Gi abre os olhos, sorri) + textos "Natureza" e "Ancestralidade" | V1_END ate V2_END |
| 55%-60% | **SILENCIO** — so video, sem texto. Audio baixa | transicao |
| 60%-85% | Video 3 (Gi em prece, convidando) + textos "Acolhimento" e chamado + stats | V2_END ate LAST |
| 85%-90% | **SILENCIO FINAL** — momento de reflexao | ultimo frame |
| 90%-100% | CTA persiste (data-persist="true") | ultimo frame |

> **Nota:** Os gaps de SILENCIO sao intencionais — criam tensao dramatica. Nesses momentos, particulas diminuem opacidade, audio baixa sutilmente, e so o video ocupa a tela.
