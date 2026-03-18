# CSS Scroll-Driven Animations (Nativo)

Animações CSS que progridem com o scroll em vez de com o tempo.
Rodam **off main thread** — mais suaves que JS em dispositivos fracos.

## Suporte de Browser

| Browser | Suporte | Desde |
|---------|---------|-------|
| Chrome | Completo | 115+ |
| Edge | Completo | 115+ |
| Safari | Completo | 26+ (2025) |
| Firefox | Parcial/polyfill | — |

**Estratégia:** Usar CSS scroll-driven como progressive enhancement.
GSAP continua sendo o core para choreography complexa.

## Scroll Timeline (progresso do scroll do container)

```css
@keyframes fade-in {
  from { opacity: 0; transform: translateY(40px); }
  to { opacity: 1; transform: translateY(0); }
}

.reveal-scroll {
  animation: fade-in linear both;
  animation-timeline: scroll(nearest block);
  animation-range: entry 0% entry 50%;
}
```

`animation-range: entry 0% entry 50%` = anima enquanto o elemento
entra no viewport (de 0% a 50% visível).

## View Timeline (visibilidade do elemento)

```css
@keyframes grow-in {
  from { transform: scale(0.8); opacity: 0; }
  to { transform: scale(1); opacity: 1; }
}

.card-view {
  animation: grow-in linear both;
  animation-timeline: view();
  animation-range: entry 10% cover 40%;
}
```

`view()` observa quando o elemento está no viewport.

## Hero Text Grow (efeito premium)

O título do hero cresce e ganha opacidade conforme o scroll avança:

```css
@keyframes hero-reveal {
  0% {
    opacity: 0;
    transform: translateY(60px) scale(0.9);
    filter: blur(8px);
  }
  100% {
    opacity: 1;
    transform: translateY(0) scale(1);
    filter: blur(0);
  }
}

.hero__title {
  animation: hero-reveal linear both;
  animation-timeline: scroll(nearest block);
  animation-range: 0% 30%;
}
```

## Progress Indicator (barra de progresso do scroll)

```css
@keyframes progress {
  from { transform: scaleX(0); }
  to { transform: scaleX(1); }
}

.scroll-progress {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  background: var(--gold-500);
  transform-origin: left;
  animation: progress linear;
  animation-timeline: scroll(root);
  z-index: 9999;
}
```

## Card Stagger (sem JS)

```css
.format-card:nth-child(1) { animation-range: entry 0% cover 30%; }
.format-card:nth-child(2) { animation-range: entry 10% cover 40%; }
.format-card:nth-child(3) { animation-range: entry 20% cover 50%; }
.format-card:nth-child(4) { animation-range: entry 30% cover 60%; }
```

Cada card entra 10% depois do anterior — efeito stagger puro CSS.

## Parallax CSS (sem JS)

```css
@keyframes parallax-slow {
  from { transform: translateY(80px); }
  to { transform: translateY(-80px); }
}

.parallax-bg {
  animation: parallax-slow linear;
  animation-timeline: view();
}
```

## Combinando com GSAP

**Regra:** CSS para micro-animações (reveals, fades, parallax simples).
GSAP para choreography complexa (scrubbed video, pins, timelines coordenadas).

```
CSS scroll-driven:
  ✓ Card fade-in ao entrar no viewport
  ✓ Progress bar do scroll
  ✓ Parallax simples de imagens
  ✓ Hero text grow

GSAP ScrollTrigger:
  ✓ Scrubbed video playback
  ✓ Seções pinadas com timeline interna
  ✓ Text split com stagger
  ✓ Contadores animados
  ✓ Timelines coordenadas (foto + text + stats)
```

## Reduced Motion

```css
@media (prefers-reduced-motion: reduce) {
  * {
    animation-duration: 0.01ms !important;
    animation-delay: 0s !important;
    scroll-behavior: auto !important;
  }
}
```

## Fallback (browsers sem suporte)

```css
@supports not (animation-timeline: scroll()) {
  .reveal-scroll {
    opacity: 1;
    transform: none;
  }
}
```

Sem suporte CSS scroll-driven, o GSAP faz o trabalho todo (já está
implementado como core). O CSS é progressive enhancement.
