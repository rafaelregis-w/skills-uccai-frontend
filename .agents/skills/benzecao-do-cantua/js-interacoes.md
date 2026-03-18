# JS Interações: Os 7 Sistemas Mágicos

**Assets usados:** `assets/seed-variations.svg` (sementes), `assets/cursor-leaf.svg` (cursor)

Cada sistema mágico conecta uma interação do visitante a um aspecto espiritual
da benzeção. Todos respeitam tiers de performance e degradam gracefully.

## Performance Tiers

Detectar capacidade do dispositivo antes de ativar sistemas:

```js
function getPerformanceTier() {
  const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  if (reducedMotion) return 'minimal';

  const hasHover = window.matchMedia('(hover: hover)').matches;
  const hasFinePointer = window.matchMedia('(pointer: fine)').matches;
  const cores = navigator.hardwareConcurrency || 2;
  const isMobile = !hasHover || !hasFinePointer;
  const width = window.innerWidth;

  if (isMobile && width <= 560) return 'low';
  if (isMobile || cores <= 4) return 'mid';
  return 'high';
}

const TIER = getPerformanceTier();
```

### O que ativa em cada tier

| Sistema | high | mid | low | minimal |
|---------|------|-----|-----|---------|
| 1. Trilha de Luz (cursor) | cursor + trail + aura | cursor + aura | off | off |
| 2. Vaga-lumes (partículas) | 40 | 15 | 6 | 0 |
| 3. Sementes de Luz (clique) | sim | sim | off | off |
| 4. Portais de Energia | animated | animated | static | static |
| 5. Revelação Canalizada | char/word split | word split only | fade simples | instant |
| 6. Cards Consagrados (3D) | tilt + glow | glow only | off | off |
| 7. Botão Magnético | magnetic + pulse | pulse only | pulse only | off |

## Sistema 1 — Trilha de Luz do Benzedor (Cursor)

A mão da benzedeira passando sobre a pessoa. Cursor SVG dourado com trail
de pontos que desvanecem e aura que expande no hover de elementos interativos.

**Apenas desktop** (`TIER === 'high'` ou `'mid'`).

```js
function initCursor() {
  if (TIER === 'low' || TIER === 'minimal') return;

  const dot = document.querySelector('.cursor-dot');
  const aura = document.querySelector('.cursor-aura');
  if (!dot || !aura) return;

  // GSAP quickTo — performance superior a requestAnimationFrame manual
  const dotX = gsap.quickTo(dot, 'left', { duration: 0.15, ease: 'power3' });
  const dotY = gsap.quickTo(dot, 'top', { duration: 0.15, ease: 'power3' });
  const auraX = gsap.quickTo(aura, 'left', { duration: 0.4, ease: 'power3' });
  const auraY = gsap.quickTo(aura, 'top', { duration: 0.4, ease: 'power3' });

  // Trail de 6 pontos (apenas tier high)
  const trailDots = [];
  if (TIER === 'high') {
    for (let i = 0; i < 6; i++) {
      const td = document.createElement('div');
      td.classList.add('cursor-trail-dot');
      td.style.opacity = 1 - (i * 0.15);
      td.style.width = `${6 - i}px`;
      td.style.height = `${6 - i}px`;
      document.querySelector('.cursor-container').appendChild(td);
      trailDots.push({
        el: td,
        x: gsap.quickTo(td, 'left', { duration: 0.2 + i * 0.08, ease: 'power2' }),
        y: gsap.quickTo(td, 'top', { duration: 0.2 + i * 0.08, ease: 'power2' })
      });
    }
  }

  window.addEventListener('mousemove', (e) => {
    dotX(e.clientX);
    dotY(e.clientY);
    auraX(e.clientX);
    auraY(e.clientY);

    trailDots.forEach(td => {
      td.x(e.clientX);
      td.y(e.clientY);
    });
  });

  // Aura expande no hover de interativos
  const interactives = 'a, button, [data-whatsapp-link], [data-open-modal], [data-magnetic]';
  document.querySelectorAll(interactives).forEach(el => {
    el.addEventListener('mouseenter', () => aura.classList.add('is-hovering'));
    el.addEventListener('mouseleave', () => aura.classList.remove('is-hovering'));
  });

  // Esconder cursor nativo
  document.body.style.cursor = 'none';
  document.querySelectorAll(interactives).forEach(el => {
    el.style.cursor = 'none';
  });
}
```

## Sistema 2 — Vaga-lumes Sagrados (Partículas)

O jardim sagrado ganha vida. Partículas flutuam com movimento senoidal suave,
piscando como vaga-lumes reais. Reagem à velocidade do scroll.

```js
function initParticles() {
  const count = { high: 40, mid: 15, low: 6, minimal: 0 }[TIER];
  if (count === 0) return;

  const canvas = document.querySelector('#particles-canvas');
  if (!canvas) return;
  const ctx = canvas.getContext('2d');

  // Resize canvas
  function resize() {
    canvas.width = window.innerWidth;
    canvas.height = window.innerHeight;
  }
  resize();
  window.addEventListener('resize', resize);

  // Cores da paleta Ancestral Cerimonial: ouro, ouro claro, terracota, creme
  const colors = [
    { r: 196, g: 148, b: 59 },   // #C4943B ouro envelhecido
    { r: 218, g: 185, b: 110 },  // #DAB96E ouro claro
    { r: 184, g: 96,  b: 42 },   // #B8602A terracota viva
    { r: 245, g: 237, b: 224 }   // #F5EDE0 creme ritual
  ];

  // Velocidade do scroll (via Lenis)
  let scrollVelocity = 0;
  if (typeof lenis !== 'undefined') {
    lenis.on('scroll', ({ velocity }) => { scrollVelocity = velocity; });
  }

  class Particle {
    constructor() {
      this.reset();
    }

    reset() {
      this.x = Math.random() * canvas.width;
      this.y = Math.random() * canvas.height;
      this.size = 1.5 + Math.random() * 3;
      this.color = colors[Math.floor(Math.random() * colors.length)];
      this.baseOpacity = 0.15 + Math.random() * 0.35;
      this.opacity = this.baseOpacity;
      this.phase = Math.random() * Math.PI * 2;  // fase senoidal única
      this.speedX = (Math.random() - 0.5) * 0.3;
      this.speedY = -0.1 - Math.random() * 0.3;  // sobe suavemente
      this.pulseSpeed = 0.01 + Math.random() * 0.02;
    }

    update() {
      // Flutuação senoidal (como vaga-lume real)
      this.phase += this.pulseSpeed;
      this.x += this.speedX + Math.sin(this.phase) * 0.3;
      this.y += this.speedY;

      // Piscar (vaga-lume)
      this.opacity = this.baseOpacity * (0.4 + 0.6 * Math.abs(Math.sin(this.phase)));

      // Reação ao scroll: acelera levemente durante scroll
      this.y -= Math.abs(scrollVelocity) * 0.02;

      // Wrap around
      if (this.y < -10) { this.y = canvas.height + 10; this.x = Math.random() * canvas.width; }
      if (this.x < -10) this.x = canvas.width + 10;
      if (this.x > canvas.width + 10) this.x = -10;
    }

    draw() {
      const { r, g, b } = this.color;
      ctx.beginPath();
      ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2);
      ctx.fillStyle = `rgba(${r}, ${g}, ${b}, ${this.opacity})`;
      ctx.fill();

      // Glow sutil (halo ao redor)
      if (this.size > 2) {
        ctx.beginPath();
        ctx.arc(this.x, this.y, this.size * 3, 0, Math.PI * 2);
        ctx.fillStyle = `rgba(${r}, ${g}, ${b}, ${this.opacity * 0.15})`;
        ctx.fill();
      }
    }
  }

  const particles = Array.from({ length: count }, () => new Particle());

  function animate() {
    ctx.clearRect(0, 0, canvas.width, canvas.height);
    particles.forEach(p => { p.update(); p.draw(); });
    // Decai scroll velocity gradualmente
    scrollVelocity *= 0.95;
    requestAnimationFrame(animate);
  }

  animate();
}
```

## Sistema 3 — Sementes de Luz (Clique)

Cada toque planta intenção no jardim. Mandalas SVG brotam onde o usuário clica.

```js
function initSeedClick() {
  if (TIER === 'low' || TIER === 'minimal') return;

  // 4 variações de mandala SVG
  const mandalaPaths = [
    'M12 2L14.5 9.5L22 12L14.5 14.5L12 22L9.5 14.5L2 12L9.5 9.5Z',
    'M12 2L15 9L22 12L15 15L12 22L9 15L2 12L9 9Z',
    'M12 4L14 10L20 12L14 14L12 20L10 14L4 12L10 10Z',
    'M12 0L13.5 10.5L24 12L13.5 13.5L12 24L10.5 13.5L0 12L10.5 10.5Z'
  ];

  document.addEventListener('click', (e) => {
    // Não plantar sementes em cliques de interação (links, botões, form)
    if (e.target.closest('a, button, input, textarea, select, [data-open-modal]')) return;

    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
    svg.setAttribute('viewBox', '0 0 24 24');
    svg.setAttribute('width', '24');
    svg.setAttribute('height', '24');
    svg.style.cssText = `
      position: fixed; left: ${e.clientX - 12}px; top: ${e.clientY - 12}px;
      pointer-events: none; z-index: 8998; opacity: 0.8;
      filter: drop-shadow(0 0 6px rgba(196, 148, 59, 0.6));
    `;

    const path = document.createElementNS('http://www.w3.org/2000/svg', 'path');
    path.setAttribute('d', mandalaPaths[Math.floor(Math.random() * mandalaPaths.length)]);
    path.setAttribute('fill', '#C4943B');
    svg.appendChild(path);
    document.body.appendChild(svg);

    // Animação visual: mandala brota e desvanece
    gsap.fromTo(svg,
      { scale: 0, opacity: 0.8, rotation: 0 },
      {
        scale: 1.5, opacity: 0, rotation: 90,
        duration: 1.5, ease: 'power2.out',
        onComplete: () => svg.remove()
      }
    );

    // Áudio: som sagrado aleatório (sino, pássaro ou vento)
    // playClickSound() definida em js-audio-detalhes.md
    if (typeof playClickSound === 'function') playClickSound();
  });
}
```

## Sistema 4 — Portais de Energia

Linhas douradas SVG que se desenham entre seções. Implementação do line draw
está em `js-core.md` (função `initPortals`). Aqui documentamos a variação
com convergência de partículas:

```js
// Alternativa: partículas convergem brevemente ao centro do portal
function portalParticleConverge(portalEl) {
  if (TIER === 'low' || TIER === 'minimal') return;

  const rect = portalEl.getBoundingClientRect();
  const centerX = rect.left + rect.width / 2;
  const centerY = rect.top + rect.height / 2;

  // Criar 12 pontos que convergem de posições aleatórias
  for (let i = 0; i < 12; i++) {
    const dot = document.createElement('div');
    dot.style.cssText = `
      position: fixed; width: 4px; height: 4px; border-radius: 50%;
      background: #C4943B; pointer-events: none; z-index: 50;
      left: ${centerX + (Math.random() - 0.5) * 200}px;
      top: ${centerY + (Math.random() - 0.5) * 100}px;
      filter: drop-shadow(0 0 4px rgba(196, 148, 59, 0.6));
    `;
    document.body.appendChild(dot);

    gsap.to(dot, {
      left: centerX, top: centerY,
      opacity: 0, duration: 0.8 + Math.random() * 0.4,
      ease: 'power2.in',
      delay: Math.random() * 0.3,
      onComplete: () => dot.remove()
    });
  }
}
```

## Sistema 5 — Revelação Canalizada (Text Split)

Implementação completa em `js-core.md` (funções `splitText` e `initTextSplits`).
Aqui documentamos apenas os detalhes de UX:

- **Headlines (h1, h2):** split por caractere, stagger 0.03s — parece estar sendo
  "escrito" por uma força espiritual
- **Subtítulos e quotes:** split por palavra, stagger 0.08s — ritmo de leitura meditativa
- **Quotes da Mãe Benedita:** split palavra + glow dourado (`data-glow`) que ativa após
  a revelação completar — a mensagem "acende" ao terminar de chegar
- **Reduced motion:** sem split, texto aparece instantaneamente

## Sistema 6 — Cards Consagrados (3D Tilt)

Cada formato de benzeção é um objeto sagrado. Cards inclinam em 3D seguindo
o mouse e têm border glow dourado.

```js
function initCards3D() {
  if (TIER !== 'high') return; // apenas desktop potente

  document.querySelectorAll('.card-3d__inner').forEach(card => {
    card.addEventListener('mousemove', (e) => {
      const rect = card.getBoundingClientRect();
      const x = (e.clientX - rect.left) / rect.width - 0.5;  // -0.5 a 0.5
      const y = (e.clientY - rect.top) / rect.height - 0.5;

      gsap.to(card, {
        rotateY: x * 10,     // máx 5° para cada lado
        rotateX: y * -10,
        duration: 0.4,
        ease: 'power2.out'
      });
    });

    card.addEventListener('mouseleave', () => {
      gsap.to(card, {
        rotateY: 0, rotateX: 0,
        duration: 0.6,
        ease: 'elastic.out(1, 0.5)'  // retorno elástico sutil
      });
    });
  });
}
```

O border glow (dourado percorrendo as bordas) é CSS puro via `conic-gradient`
com `@property --glow-angle` (definido em `estilo.md`).

## Sistema 7 — Botão Magnético da Benzeção

O chamado da benzeção atrai quem precisa. O botão CTA puxa o cursor
quando próximo e tem pulse de energia.

```js
function initMagneticButtons() {
  if (TIER === 'minimal') return;

  document.querySelectorAll('[data-magnetic]').forEach(btn => {
    if (TIER === 'high' || TIER === 'mid') {
      // Efeito magnético: botão se desloca na direção do mouse
      btn.addEventListener('mousemove', (e) => {
        const rect = btn.getBoundingClientRect();
        const x = e.clientX - rect.left - rect.width / 2;
        const y = e.clientY - rect.top - rect.height / 2;

        gsap.to(btn, {
          x: x * 0.3,   // 30% do deslocamento do mouse
          y: y * 0.3,
          duration: 0.4,
          ease: 'power2.out'
        });
      });

      btn.addEventListener('mouseleave', () => {
        gsap.to(btn, {
          x: 0, y: 0,
          duration: 0.6,
          ease: 'elastic.out(1, 0.4)'
        });
      });
    }
  });
}
```

O pulse de energia (radial wave no hover) é CSS puro via `::before` com
`@keyframes pulse-energy` (definido em `estilo.md`).

## Scroll Velocity Skew

Conteúdo distorce levemente durante scroll rápido (max ±2deg skewY),
retornando a 0 com ease elástico ao parar. Apenas `TIER === 'high'`.
Usa `lenis.on('scroll', ({ velocity }) => ...)` para ler velocidade e
`gsap.to(content, { skewY })` para aplicar. Timer de 150ms detecta parada.

## Inicialização dos Sistemas

```js
function initInteractions() {
  initCursor();
  initParticles();
  initSeedClick();
  initCards3D();
  initMagneticButtons();
  initVelocitySkew();
  // Portais são inicializados em initPortals() (js-core.md)
  // Text splits são inicializados em initTextSplits() (js-core.md)
}
```

---
**Navegação:** [← js-core.md](js-core.md) | [→ Próximo: js-audio-detalhes.md](js-audio-detalhes.md)
