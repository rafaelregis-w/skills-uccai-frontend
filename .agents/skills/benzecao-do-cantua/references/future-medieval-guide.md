# Guia Estético — Future Medieval Sagrado

O estilo Future Medieval combina a linguagem visual de manuscritos iluminados
medievais (bordas ornamentais, tipografia cerimonial, dourado sobre pergaminho)
com layout digital moderno (glassmorphism, scroll-driven, motion design).

A paleta Ancestral Cerimonial (verde abismo + ouro envelhecido + terracota +
creme ritual) é o DNA desse estilo — já é medieval por natureza.

## Tipografia

### 3 níveis tipográficos

| Nível | Fonte | Uso | Peso |
|-------|-------|-----|------|
| Cerimonial | Cinzel Decorative | Títulos de ato ("Ato I:", "A Benzeção") | 700 |
| Editorial | Cormorant Garamond | Subtítulos, headlines de seção | 400-700 |
| Corpo | Outfit | Texto corrido, labels, form | 300-500 |

### Google Fonts CDN

```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Cinzel+Decorative:wght@700&family=Cormorant+Garamond:ital,wght@0,400;0,600;0,700;1,400&family=Outfit:wght@300;400;500;600&display=swap" rel="stylesheet">
```

### Regras tipográficas
- Cinzel Decorative SOMENTE em títulos curtos (máx ~5 palavras)
- Nunca Cinzel em corpo de texto (ilegível em tamanho pequeno)
- Cormorant Garamond em itálico para quotes espirituais
- Outfit para tudo que precisa ser lido rápido (CTAs, menus, labels)
- `letter-spacing: 0.08em` em Cinzel para mais presença
- `line-height: 1.1` em Cinzel, `1.4` em Cormorant, `1.6` em Outfit

### Iluminuras Digitais (Drop Caps)
Primeira letra de parágrafos importantes com tamanho maior e glow:

```css
.illuminated-cap::first-letter {
  font-family: var(--font-ceremonial);
  font-size: 3.5em;
  float: left;
  line-height: 0.8;
  padding-right: 0.1em;
  color: var(--gold-500);
  text-shadow:
    0 0 20px rgba(196, 148, 59, 0.4),
    0 0 40px rgba(196, 148, 59, 0.2);
}
```

## Bordas Ornamentais

Glass panels recebem bordas SVG ornamentais que evocam manuscritos iluminados.
Usar `assets/ornate-border.svg` como background-image ou border-image.

### Aplicação CSS

```css
.glass-panel--ornate {
  border: none;
  padding: 2rem;
  position: relative;
}

/* Cantos ornamentais */
.glass-panel--ornate::before,
.glass-panel--ornate::after {
  content: '';
  position: absolute;
  width: 48px;
  height: 48px;
  background: url('../.agents/skills/benzecao-do-cantua/assets/ornate-border.svg') no-repeat;
  background-size: contain;
  opacity: 0.7;
  filter: drop-shadow(0 0 4px rgba(196, 148, 59, 0.3));
}

.glass-panel--ornate::before { top: -4px; left: -4px; }
.glass-panel--ornate::after { bottom: -4px; right: -4px; transform: rotate(180deg); }
```

### Regras de bordas ornamentais
- Usar em NO MÁXIMO 3 elementos visíveis simultaneamente (senão fica pesado)
- Nunca em elementos pequenos (cards de stat, labels)
- Ideal para: glass panels principais, quote blocks, hero container
- Cor: sempre dourado (`--gold-500` ou `--gold-400`)
- Opacidade: 0.5-0.7 (nunca 1.0, deve ser sutil)

## Texturas Orgânicas

Paper grain overlay sutil — evoca pergaminho antigo sem pesar performance.

```css
/* Textura de papel envelhecido via noise CSS */
.paper-texture::after {
  content: '';
  position: absolute;
  inset: 0;
  pointer-events: none;
  opacity: 0.03;
  background-image: url("data:image/svg+xml,..."); /* noise SVG inline */
  mix-blend-mode: overlay;
}
```

**Alternativa leve:** usar `filter: contrast(1.02) brightness(0.98)` no glass panel
para dar textura sem imagem adicional.

### Regras de textura
- Opacidade MÁXIMA: 0.05 (quase invisível — sentida, não vista)
- Nunca sobrepor vídeo diretamente (apenas sobre glass panels)
- Desativar em `prefers-reduced-motion` e mobile

## Iconografia Sagrada

Ícones SVG temáticos para elementos da benzeção:

| Ícone | Uso | Asset |
|-------|-----|-------|
| Folha sagrada (arruda) | Cursor, decoração | `assets/cursor-leaf.svg` |
| Mandala | Portais entre seções | `assets/portal-mandala.svg` |
| Sementes de luz | Clique decorativo | `assets/seed-variations.svg` |
| Chama votiva | Stats, prova de fé | (criar se necessário) |
| Gota d'água | Cachoeira, purificação | (criar se necessário) |

Todos os ícones: cor `--gold-500` ou `--gold-400`, nunca multicoloridos.
Sempre `createElementNS` para criação dinâmica (nunca innerHTML).

## O Que NÃO Fazer

- **Nunca parecer template WordPress medieval** — nada de castelos, espadas, pergaminhos literais
- **Nunca usar blackletter em corpo de texto** — ilegível
- **Nunca mais que 3 bordas ornamentais visíveis** — fica carregado
- **Nunca texturas acima de 5% opacidade** — fica sujo
- **Nunca misturar Future Medieval com cyberpunk/neon** — são estéticas opostas
- **Nunca sacrificar legibilidade por ornamentação** — o texto é sagrado

## Exemplos de Transformação

### Antes (genérico)
```html
<h2>O que é a Benzeção</h2>
```

### Depois (Future Medieval)
```html
<h2 class="act-title">
  <span class="act-label" style="font-family:var(--font-ceremonial)">Ato II</span>
  <span class="act-name">O que é a Benzeção</span>
</h2>
```

Com CSS:
```css
.act-label {
  font-family: var(--font-ceremonial);
  font-size: 0.6em;
  letter-spacing: 0.12em;
  color: var(--gold-500);
  text-transform: uppercase;
  display: block;
  margin-bottom: 0.3em;
}
```
