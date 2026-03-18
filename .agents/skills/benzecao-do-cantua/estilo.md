# Estilo: Future Medieval Sagrado

**Assets usados:** `assets/ornate-border.svg` (bordas), `assets/portal-mandala.svg` (portais)

## Direção Visual

**Future Medieval** = manuscrito iluminado que ganhou vida digital.

- Tipografia cerimonial (Cinzel Decorative) para rótulos de ato
- Bordas ornamentais SVG douradas nos glass panels (`assets/ornate-border.svg`)
- Iluminuras digitais (drop caps com glow dourado)
- Texturas orgânicas sutis (paper grain em opacity 0.03)
- Glassmorphism como vidro de vitral sobre vídeo

**Referência completa:** `references/future-medieval-guide.md`

## Tipografia

```css
:root {
  --font-ceremonial: "Cinzel Decorative", serif;  /* títulos de ato */
  --font-display: "Cormorant Garamond", serif;     /* headlines */
  --font-body: "Outfit", sans-serif;               /* corpo, CTAs */
}

.act-label {
  font-family: var(--font-ceremonial);
  font-size: clamp(0.7rem, 1.2vw, 1rem);
  letter-spacing: 0.12em;
  text-transform: uppercase;
  color: var(--gold-500);
}

.act-name {
  font-family: var(--font-display);
  font-size: clamp(2rem, 5vw, 4rem);
  font-weight: 700;
  line-height: 1.1;
  color: var(--white-ritual);
}
```

## Iluminuras Digitais (Drop Caps)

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

## Seções com Vídeo Scrubbed

```css
.act {
  position: relative;
  width: 100%;
  min-height: 100vh;
  overflow: hidden;
}

.act__video {
  position: absolute;
  inset: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
  z-index: 0;
}

.act__overlay {
  position: absolute;
  inset: 0;
  z-index: 1;
  background: linear-gradient(
    to bottom,
    rgba(10, 22, 16, 0.3) 0%,
    rgba(10, 22, 16, 0.1) 40%,
    rgba(10, 22, 16, 0.4) 100%
  );
  pointer-events: none;
}

.act__content {
  position: relative;
  z-index: 2;
  padding: clamp(2rem, 8vh, 6rem) var(--content-width-padding);
  display: flex;
  flex-direction: column;
  justify-content: center;
  min-height: 100vh;
}
```

## Glassmorphism — Vidro de Vitral

| Componente | Blur | Background | Border |
|------------|------|------------|--------|
| `.glass-panel` | 18px | `rgba(26,51,40, 0.35)` | `var(--border-gold)` |
| `.glass-panel--ornate` | 18px | `rgba(26,51,40, 0.35)` | SVG ornamental |
| `.site-header` | 14px | `rgba(10,22,16, 0.7)` | `var(--border-soft)` |
| `.modal-card` | 22px | `rgba(10,22,16, 0.85)` | `var(--border-gold)` |
| `.format-card` | 12px | `rgba(26,51,40, 0.4)` | `var(--border-terra)` |

```css
.glass-panel {
  backdrop-filter: blur(18px);
  -webkit-backdrop-filter: blur(18px);
  background: rgba(26, 51, 40, 0.35);
  border: var(--border-gold);
  border-radius: 12px;
  padding: clamp(1.5rem, 3vw, 2.5rem);
}
```

## Bordas Ornamentais

```css
.glass-panel--ornate {
  position: relative;
  border: none;
}

.glass-panel--ornate::before,
.glass-panel--ornate::after {
  content: '';
  position: absolute;
  width: 48px;
  height: 48px;
  background: url('../.agents/skills/benzecao-do-cantua/assets/ornate-border.svg') no-repeat;
  background-size: contain;
  opacity: 0.6;
  filter: drop-shadow(0 0 4px rgba(196, 148, 59, 0.3));
}

.glass-panel--ornate::before { top: -4px; left: -4px; }
.glass-panel--ornate::after { bottom: -4px; right: -4px; transform: rotate(180deg); }
```

Máximo 3 elementos com bordas ornamentais visíveis simultaneamente.

## Portal Divider

```css
.portal-divider {
  position: relative;
  height: 120px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.portal-svg {
  width: clamp(200px, 40vw, 400px);
  height: 60px;
}

.portal-line {
  stroke: var(--gold-500);
  stroke-dasharray: 400;
  stroke-dashoffset: 400;
  filter: drop-shadow(0 0 8px rgba(196, 148, 59, 0.5));
}
```

## Glow Text (quotes espirituais)

```css
[data-glow].is-glowing {
  text-shadow:
    0 0 20px rgba(196, 148, 59, 0.4),
    0 0 40px rgba(196, 148, 59, 0.2),
    0 0 80px rgba(196, 148, 59, 0.1);
}
```

## Cards 3D + Border Glow Terracota

```css
.card-3d { perspective: 800px; }

.card-3d__inner {
  transition: transform 0.4s ease;
  will-change: transform;
  border: var(--border-terra);
}

.card-3d__inner:hover {
  box-shadow: 0 0 20px rgba(184, 96, 42, 0.3);
}
```

## Botão Magnético

```css
.magnetic-btn {
  position: relative;
  background: var(--gold-500);
  color: var(--earth-900);
  font-family: var(--font-body);
  font-weight: 600;
  padding: 1em 2.5em;
  border-radius: 8px;
  transition: transform 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
}

.magnetic-btn::before {
  content: '';
  position: absolute;
  inset: -4px;
  border-radius: inherit;
  background: radial-gradient(circle, rgba(196,148,59,0.3), transparent 70%);
  opacity: 0;
  transition: opacity 0.3s;
}

.magnetic-btn:hover::before {
  opacity: 1;
  animation: pulse-energy 2s ease-in-out infinite;
}

@keyframes pulse-energy {
  0%, 100% { transform: scale(1); opacity: 0.6; }
  50% { transform: scale(1.15); opacity: 0.3; }
}
```

## CSS Scroll-Driven (Progressive Enhancement)

```css
/* Hero text grow — browsers que suportam */
@supports (animation-timeline: scroll()) {
  .hero__title {
    animation: hero-reveal linear both;
    animation-timeline: scroll(nearest block);
    animation-range: 0% 30%;
  }

  @keyframes hero-reveal {
    0% { opacity: 0; transform: translateY(60px) scale(0.9); filter: blur(8px); }
    100% { opacity: 1; transform: translateY(0) scale(1); filter: blur(0); }
  }
}
```

Ver mais padrões em `references/css-scroll-animations.md`.

## Responsividade

### Desktop (> 1080px) — tier high
Tudo ativo: 3D tilt, cursor trail, parallax, 40 partículas, pins 200vh,
bordas ornamentais, iluminuras.

### Tablet (841px – 1080px) — tier mid
- Grids → 1 coluna onde necessário
- Sem 3D tilt, cursor com aura (sem trail)
- 15 partículas, parallax reduzido
- Pins: 150vh (menor que desktop)

### Mobile (≤ 840px) — tier low
- Sem cursor, sem trail, 6 partículas
- Pins simplificados (100vh ou removidos se jank)
- Bordas ornamentais: apenas no hero
- Font sizes: `clamp()` para escala fluida

### Reduced Motion
- Vídeos: frame 0 estático (sem scrub)
- Sem partículas, sem cursor, sem glow
- Reveals: quasi-estáticos (opacity 0→1, duration 0.1s)
- Pins: removidos (scroll normal)

## Performance

- `will-change: transform` apenas em elementos animando ativamente
- `contain: layout style` em seções independentes
- Máximo 3 backdrop-filter visíveis simultaneamente
- `font-display: swap` para evitar FOIT
- `loading="lazy"` em imagens fora do hero

---
**Navegação:** [← preparacao.md](preparacao.md) | [→ Próximo: js-core.md](js-core.md)
