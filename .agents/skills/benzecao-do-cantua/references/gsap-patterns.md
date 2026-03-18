# Receitas GSAP ScrollTrigger

Padrões prontos para copiar e adaptar. Todos testados com Lenis.

## 1. Pin + Scrub (Seção fixa com timeline interna)

```js
const tl = gsap.timeline({
  scrollTrigger: {
    trigger: '.section',
    start: 'top top',
    end: '+=200%',
    pin: true,
    scrub: 1,
    anticipatePin: 1
  }
});

tl.from('.title', { opacity: 0, y: 40, duration: 0.3 })
  .from('.subtitle', { opacity: 0, y: 30, duration: 0.3 }, '-=0.1')
  .from('.cta', { opacity: 0, scale: 0.9, duration: 0.2 }, '-=0.05');
```

**Dicas:**
- `anticipatePin: 1` evita salto visual
- `end: '+=200%'` = pin por 200vh de scroll
- `-=0.1` = sobreposição suave entre animações

## 2. Scrubbed Video (currentTime via scroll)

```js
const video = document.querySelector('#video1');
video.pause();

ScrollTrigger.create({
  trigger: '.hero',
  start: 'top top',
  end: '+=200%',
  pin: true,
  scrub: 0.5,
  onUpdate: (self) => {
    const time = self.progress * video.duration;
    if (Math.abs(video.currentTime - time) > 0.03) {
      video.currentTime = time;
    }
  }
});
```

**Dicas:**
- `scrub: 0.5` para vídeo (menos lag que 1.2)
- Threshold de 0.03s evita micro-seeks desnecessários
- Esperar `loadedmetadata` antes de criar ScrollTrigger

## 3. Timeline Coordenada (foto + text + stats)

```js
const tl = gsap.timeline({
  scrollTrigger: {
    trigger: '.secao-mestra',
    start: 'top 60%',
    end: 'bottom 20%',
    scrub: 1
  }
});

tl.from('.act-title', { opacity: 0, y: 40, duration: 0.3 })
  .from('.stat-card', { opacity: 0, y: 40, stagger: 0.1, duration: 0.3 }, '-=0.1')
  .from('.mestra-quote', { opacity: 0, y: 20, duration: 0.3 }, '-=0.1');
```

## 4. Batch Reveals (performance)

```js
ScrollTrigger.batch('[data-reveal]', {
  start: 'top 85%',
  onEnter: (batch) => {
    batch.forEach((el, i) => {
      const type = el.dataset.reveal;
      const from = {
        up: { opacity: 0, y: 60 },
        left: { opacity: 0, x: -80 },
        right: { opacity: 0, x: 80 },
        scale: { opacity: 0, scale: 0.85 }
      }[type] || { opacity: 0, y: 60 };

      gsap.from(el, {
        ...from,
        duration: 0.8,
        delay: i * 0.12,
        ease: 'power2.out',
        onComplete: () => gsap.set(el, { opacity: 1, x: 0, y: 0, scale: 1 })
      });
    });
  },
  once: true
});
```

## 5. Text Split (chars e words)

```js
function splitText(el, type = 'char') {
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

Animação:
```js
const chars = splitText(el, 'char');
gsap.from(chars, {
  opacity: 0, y: 20, rotateX: -40,
  stagger: 0.03, duration: 0.4,
  ease: 'power2.out',
  scrollTrigger: { trigger: el, start: 'top 80%' }
});
```

## 6. Parallax Layers

```js
gsap.utils.toArray('[data-speed]').forEach(el => {
  const speed = (parseFloat(el.dataset.speed) - 1);
  gsap.to(el, {
    yPercent: speed * 50,
    ease: 'none',
    scrollTrigger: { trigger: el, start: 'top bottom', end: 'bottom top', scrub: true }
  });
});
```

## 7. Counter Animation

```js
gsap.from('.stat-value', {
  textContent: 0,
  duration: 2.5,
  ease: 'power1.out',
  snap: { textContent: 1 },
  scrollTrigger: { trigger: '.stats-grid', start: 'top 85%' },
  onUpdate: function() {
    this.targets()[0].textContent =
      Math.round(parseFloat(this.targets()[0].textContent)) + '+';
  }
});
```

## 8. Magnetic Button

```js
document.querySelectorAll('[data-magnetic]').forEach(btn => {
  btn.addEventListener('mousemove', (e) => {
    const rect = btn.getBoundingClientRect();
    const x = e.clientX - rect.left - rect.width / 2;
    const y = e.clientY - rect.top - rect.height / 2;
    gsap.to(btn, { x: x * 0.3, y: y * 0.3, duration: 0.4, ease: 'power2.out' });
  });

  btn.addEventListener('mouseleave', () => {
    gsap.to(btn, { x: 0, y: 0, duration: 0.6, ease: 'elastic.out(1, 0.4)' });
  });
});
```

## 9. Pin Spacer Fix (Lenis + GSAP)

Problema comum: Lenis e ScrollTrigger criam pin spacers que dessincronizam.

```js
// Sync obrigatório
lenis.on('scroll', ScrollTrigger.update);
gsap.ticker.add((time) => lenis.raf(time * 1000));
gsap.ticker.lagSmoothing(0);

// Refresh após tudo carregar
window.addEventListener('load', () => ScrollTrigger.refresh());

// Refresh debounced no resize
let rt;
window.addEventListener('resize', () => {
  clearTimeout(rt);
  rt = setTimeout(() => ScrollTrigger.refresh(), 250);
});
```

## 10. Portal SVG Line Draw

```js
document.querySelectorAll('[data-portal]').forEach(portal => {
  const paths = portal.querySelectorAll('path, line, circle');
  paths.forEach(path => {
    const length = path.getTotalLength ? path.getTotalLength() : 400;
    gsap.set(path, { strokeDasharray: length, strokeDashoffset: length });
    gsap.to(path, {
      strokeDashoffset: 0,
      duration: 1.5,
      ease: 'power2.inOut',
      scrollTrigger: { trigger: portal, start: 'top 75%' }
    });
  });
});
```
