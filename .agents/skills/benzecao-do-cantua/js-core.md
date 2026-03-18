# JS Core: Scrubbed Video + GSAP ScrollTrigger

Este é o coração do site. Cada seção é pinada com vídeo scrubbed (Apple-style)
+ animações internas coordenadas.

**Referências:** `references/gsap-patterns.md` (receitas) | `references/scroll-video-technique.md` (técnica Apple)
**Próximos:** Após core, ler `js-interacoes.md` (7 sistemas) e `js-audio-detalhes.md` (Jardim Sonoro + modal)

## Config Central

```js
const SITE_CONFIG = {
  whatsappNumber: "5562999999999",
  whatsappMessage: "Olá, quero agendar minha benzeção!",
  nextDateLabel: "15 de Abril, 2025",
  proofStats: [
    { value: 15, suffix: "+", label: "anos de benzeção" },
    { value: 500, suffix: "+", label: "páginas canalizadas" },
    { value: 1000, suffix: "+", label: "famílias benzidas" }
  ],
  testimonials: [
    { text: "...", author: "..." }
  ]
};
```

## Lenis + GSAP Setup

```js
gsap.registerPlugin(ScrollTrigger);

const lenis = new Lenis({
  lerp: 0.1, smoothWheel: true,
  ...(window.matchMedia('(prefers-reduced-motion: reduce)').matches
    && { lerp: 1, smoothWheel: false })
});

// Sync Lenis ↔ GSAP (obrigatório)
lenis.on('scroll', ScrollTrigger.update);
gsap.ticker.add((time) => lenis.raf(time * 1000));
gsap.ticker.lagSmoothing(0);

// Refresh após load e resize
window.addEventListener('load', () => ScrollTrigger.refresh());
let rt;
window.addEventListener('resize', () => {
  clearTimeout(rt);
  rt = setTimeout(() => ScrollTrigger.refresh(), 250);
});
```

## Scrubbed Video — 6 Seções Pinadas

Cada seção `.act[data-video-scrub]` tem seu vídeo que avança/retrocede com scroll.
O vídeo NÃO dá play — `video.currentTime` é controlado pelo ScrollTrigger.

```js
function initScrubVideos() {
  const isReduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  document.querySelectorAll('[data-video-scrub]').forEach(section => {
    const video = section.querySelector('video');
    if (!video) return;

    video.pause();

    if (isReduced) {
      video.currentTime = 0;
      return; // sem scrub — mostra frame 0 estático
    }

    const setup = () => {
      if (!video.duration || isNaN(video.duration)) return;

      const pinDuration = section.classList.contains('hero') ? '+=200%' : '+=150%';

      ScrollTrigger.create({
        trigger: section,
        start: 'top top',
        end: pinDuration,
        pin: true,
        scrub: 0.5,
        anticipatePin: 1,
        onUpdate: (self) => {
          const time = self.progress * video.duration;
          if (Math.abs(video.currentTime - time) > 0.03) {
            video.currentTime = time;
          }
        }
      });
    };

    if (video.readyState >= 1) setup();
    else video.addEventListener('loadedmetadata', setup, { once: true });
  });
}
```

`scrub: 0.5` para vídeo (menos lag que 1.2 — vídeo precisa ser responsivo).
`anticipatePin: 1` evita salto visual na transição para fixed.
Threshold 0.03s evita micro-seeks desnecessários.

## Animações Internas por Seção

Cada seção pinada tem animações que acontecem DENTRO do pin. Usar timeline
com o mesmo ScrollTrigger:

```js
function initActAnimations() {
  document.querySelectorAll('.act').forEach(section => {
    const tl = gsap.timeline({
      scrollTrigger: {
        trigger: section,
        start: 'top top',
        end: section.classList.contains('hero') ? '+=200%' : '+=150%',
        scrub: 1
      }
    });

    // Text splits dentro da seção
    const charEls = section.querySelectorAll('[data-split="char"]');
    charEls.forEach(el => {
      const chars = splitText(el, 'char');
      tl.from(chars, {
        opacity: 0, y: 20, rotateX: -40,
        stagger: 0.03, duration: 0.15
      }, 0);
    });

    const wordEls = section.querySelectorAll('[data-split="word"]');
    wordEls.forEach(el => {
      const words = splitText(el, 'word');
      const hasGlow = el.hasAttribute('data-glow');
      tl.from(words, {
        opacity: 0, y: 30,
        stagger: 0.04, duration: 0.15,
        onComplete: () => { if (hasGlow) el.classList.add('is-glowing'); }
      }, 0.2);
    });

    // Reveals dentro da seção
    section.querySelectorAll('[data-reveal]').forEach(el => {
      const type = el.dataset.reveal;
      const from = {
        up: { opacity: 0, y: 60 },
        left: { opacity: 0, x: -80 },
        right: { opacity: 0, x: 80 },
        scale: { opacity: 0, scale: 0.85 }
      }[type] || { opacity: 0, y: 60 };

      tl.from(el, { ...from, duration: 0.2 }, 0.3);
    });
  });
}
```

## Text Split (Revelação Canalizada)

Usa DOM methods seguros (nunca innerHTML):

```js
function splitText(el, type = 'char') {
  if (!el) return [];
  const text = el.textContent;
  while (el.firstChild) el.removeChild(el.firstChild);

  if (type === 'char') {
    text.split('').forEach(c => {
      const span = document.createElement('span');
      span.classList.add('char');
      span.style.display = 'inline-block';
      span.textContent = c === ' ' ? '\u00A0' : c;
      el.appendChild(span);
    });
  } else {
    text.split(/\s+/).forEach((w, i, arr) => {
      const span = document.createElement('span');
      span.classList.add('word');
      span.style.display = 'inline-block';
      span.textContent = w;
      el.appendChild(span);
      if (i < arr.length - 1) el.appendChild(document.createTextNode(' '));
    });
  }

  return el.querySelectorAll(type === 'char' ? '.char' : '.word');
}
```

## Parallax em Camadas

```js
function initParallax() {
  const isMobile = window.innerWidth <= 840;
  const mult = isMobile ? 0.3 : 1;

  gsap.utils.toArray('[data-speed]').forEach(el => {
    const speed = (parseFloat(el.dataset.speed) - 1) * mult;
    gsap.to(el, {
      yPercent: speed * 50, ease: 'none',
      scrollTrigger: { trigger: el, start: 'top bottom', end: 'bottom top', scrub: true }
    });
  });
}
```

## Contadores Animados

```js
function initCounters() {
  document.querySelectorAll('[data-stat-index]').forEach(el => {
    const stat = SITE_CONFIG.proofStats[parseInt(el.dataset.statIndex)];
    if (!stat) return;

    if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
      el.textContent = stat.value + (stat.suffix || '');
      return;
    }

    gsap.from(el, {
      textContent: 0, duration: 2.5, ease: 'power1.out',
      snap: { textContent: 1 },
      scrollTrigger: { trigger: el, start: 'top 85%' },
      onUpdate: function() {
        el.textContent = Math.round(parseFloat(el.textContent)) + (stat.suffix || '');
      }
    });
  });
}
```

## Portais de Energia (Mandala SVG)

```js
function initPortals() {
  document.querySelectorAll('[data-portal]').forEach(portal => {
    const paths = portal.querySelectorAll('.portal-line');
    paths.forEach(path => {
      const length = path.getTotalLength ? path.getTotalLength() : 400;
      gsap.set(path, { strokeDasharray: length, strokeDashoffset: length });
      gsap.to(path, {
        strokeDashoffset: 0, duration: 1.5, ease: 'power2.inOut',
        scrollTrigger: { trigger: portal, start: 'top 75%' }
      });
    });
  });
}
```

## Intro Veil

```js
function initIntro() {
  const veil = document.querySelector('.intro-veil');
  const video1 = document.querySelector('#video1');
  if (!veil) return;
  const dismiss = () => {
    gsap.to(veil, {
      opacity: 0, duration: 0.8, ease: 'power2.inOut',
      onComplete: () => { veil.remove(); ScrollTrigger.refresh(); }
    });
  };
  video1?.addEventListener('loadedmetadata', dismiss, { once: true });
  window.addEventListener('load', dismiss, { once: true });
  setTimeout(dismiss, 4000);
}
```

## Lock/Unlock Scroll

```js
function lockScroll() { lenis.stop(); document.body.style.overflow = 'hidden'; }
function unlockScroll() { lenis.start(); document.body.style.overflow = ''; }
```

## Sequência Master de Inicialização

```js
document.addEventListener('DOMContentLoaded', () => {
  initIntro();
  initScrubVideos();
  initActAnimations();
  initParallax();
  initCounters();
  initPortals();
  initInteractions();  // js-interacoes.md
  initAudio();         // js-audio-detalhes.md
  initModal();         // js-audio-detalhes.md
});
```

## Performance

- `ScrollTrigger.config({ limitCallbacks: true })`
- `ScrollTrigger.batch` para reveals em massa
- Debounce resize 250ms → refresh
- Debug: `ScrollTrigger.defaults({ markers: true })`
- Testar em Android mid-tier (não só iPhone/Mac)

---
**Navegação:** [← estilo.md](estilo.md) | [→ Próximo: js-interacoes.md](js-interacoes.md)
