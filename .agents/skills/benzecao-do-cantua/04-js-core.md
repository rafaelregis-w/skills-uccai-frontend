# 04 — JavaScript Core: Steps 6a-6i

### Passo 6: Construir js/app.js — 7 camadas de interacao do Jardim Sagrado

#### 6a. Lenis Smooth Scroll (OBRIGATORIO)

```js
// ========================================
// BENZECAO DO CANTUA — JARDIM SAGRADO DIGITAL
// 7 camadas de interacao imersiva
// ========================================

// === Performance — adapta camadas ao dispositivo ===
const deviceTier = (function() {
  const cores = navigator.hardwareConcurrency || 2;
  const memory = navigator.deviceMemory || 2;
  const isMobile = window.innerWidth < 768;
  if (isMobile && (cores <= 2 || memory <= 2)) return "low";
  if (isMobile || cores <= 4) return "medium";
  return "high";
})();

// Configuracoes por tier — outros modulos devem checar
// PERF.particles, PERF.clickReactions, PERF.customCursor
// antes de inicializar funcionalidades pesadas
const PERF = {
  low:    { particles: 0,  clickReactions: false, customCursor: false, maxFrames: 100 },
  medium: { particles: 15, clickReactions: false, customCursor: true,  maxFrames: 200 },
  high:   { particles: 40, clickReactions: true,  customCursor: true,  maxFrames: 300 }
}[deviceTier];

// --- Camada 0: Scroll suave via Lenis ---
const lenis = new Lenis({
  duration: 1.2,
  easing: (t) => Math.min(1, 1.001 - Math.pow(2, -10 * t)),
  smoothWheel: true
});
lenis.on("scroll", ScrollTrigger.update);
gsap.ticker.add((time) => lenis.raf(time * 1000));
gsap.ticker.lagSmoothing(0);
```
#### 6b. Preloader de Frames (Carregamento em 2 Fases)

```js
// --- Preloader: carrega frames dos 3 videos ---
const FRAME_COUNT = 225; // ajustar conforme extracao real
const frames = new Array(FRAME_COUNT);
let loadedCount = 0;

const loaderFill = document.getElementById("loader-fill");
const loaderPercent = document.getElementById("loader-percent");
const loader = document.getElementById("loader");

// Funcao para carregar um unico frame
function loadFrame(index) {
  return new Promise((resolve) => {
    const img = new Image();
    img.onload = () => {
      frames[index] = img;
      loadedCount++;
      const pct = Math.round((loadedCount / FRAME_COUNT) * 100);
      loaderFill.style.width = pct + "%";
      loaderPercent.textContent = pct + "%";
      resolve();
    };
    img.onerror = () => resolve(); // pula frames com erro
    // Formato: frame_0001.webp, frame_0002.webp, ...
    img.src = "frames/frame_" + String(index + 1).padStart(4, "0") + ".webp";
  });
}

// Fase 1: carrega primeiros 10 frames (primeira pintura rapida)
async function preloadFrames() {
  const phase1 = [];
  for (let i = 0; i < Math.min(10, FRAME_COUNT); i++) {
    phase1.push(loadFrame(i));
  }
  await Promise.all(phase1);

  // Fase 2: carrega restante em lotes de 10
  for (let batch = 10; batch < FRAME_COUNT; batch += 10) {
    const promises = [];
    for (let i = batch; i < Math.min(batch + 10, FRAME_COUNT); i++) {
      promises.push(loadFrame(i));
    }
    await Promise.all(promises);
  }

  // Loader se dissolve como ritual (nao some abruptamente)
  hideLoaderRitual();

  // Inicia todas as camadas
  initAllLayers();
}

// === Loader Ritual — nao e barra de progresso, e entrada no jardim ===
function initLoaderRitual() {
  const brand = document.getElementById("loader-brand");
  const text = "CANTUA";
  // Revelar letra por letra
  text.split("").forEach((char, i) => {
    const span = document.createElement("span");
    span.textContent = char;
    span.style.display = "inline-block";
    span.style.opacity = "0";
    span.style.transform = "translateY(20px)";
    brand.appendChild(span);
    gsap.to(span, { opacity: 1, y: 0, duration: 0.6, delay: 0.3 + i * 0.12, ease: "power3.out" });
  });
}

function hideLoaderRitual() {
  const loader = document.getElementById("loader");
  gsap.to("#loader-brand span", { opacity: 0, y: -20, stagger: 0.05, duration: 0.4, ease: "power2.in" });
  gsap.to(loader, { opacity: 0, duration: 0.8, delay: 0.5, ease: "power2.inOut",
    onComplete: () => { loader.style.display = "none"; }
  });
}

// Iniciar ritual do loader imediatamente
initLoaderRitual();
preloadFrames();
```
#### 6b-ii. Primeiro Toque — o jardim te recebe

```js
// === Primeiro Toque — burst dourado na primeira interacao ===
let firstInteractionDone = false;

function firstTouchRitual() {
  if (firstInteractionDone) return;
  firstInteractionDone = true;

  // Burst de particulas douradas do centro
  const cx = window.innerWidth / 2;
  const cy = window.innerHeight / 2;
  for (let i = 0; i < 20; i++) {
    const dot = document.createElement("div");
    dot.style.cssText = "position:fixed;width:6px;height:6px;border-radius:50%;background:var(--gold-ritual);pointer-events:none;z-index:9500;left:" + cx + "px;top:" + cy + "px;";
    document.body.appendChild(dot);
    const angle = (Math.PI * 2 / 20) * i;
    const dist = 100 + Math.random() * 150;
    gsap.to(dot, {
      x: Math.cos(angle) * dist,
      y: Math.sin(angle) * dist,
      opacity: 0, scale: 0,
      duration: 1.5 + Math.random() * 0.5,
      ease: "power2.out",
      onComplete: () => dot.remove()
    });
  }

  // Glow dourado central que pulsa e desaparece
  const glow = document.createElement("div");
  glow.style.cssText = "position:fixed;left:50%;top:50%;width:300px;height:300px;border-radius:50%;transform:translate(-50%,-50%);background:radial-gradient(circle,rgba(212,160,67,0.15),transparent 70%);pointer-events:none;z-index:9400;";
  document.body.appendChild(glow);
  gsap.to(glow, { opacity: 0, scale: 2, duration: 2, ease: "power2.out", onComplete: () => glow.remove() });
}

// Disparar no primeiro scroll ou clique
document.addEventListener("scroll", firstTouchRitual, { once: true });
document.addEventListener("click", firstTouchRitual, { once: true });
```

#### 6c. Canvas Renderer — Modo Cover com Padding

```js
// --- Camada 1: Renderizacao de frames no canvas ---
const canvas = document.getElementById("canvas");
const ctx = canvas.getContext("2d");
const canvasWrap = document.getElementById("canvas-wrap");
const scrollContainer = document.getElementById("scroll-container");
const heroSection = document.getElementById("hero");
const IMAGE_SCALE = 0.85; // 0.82-0.90 — sweet spot
let bgColor = "#1B3D2F"; // cor de fundo inicial (verde profundo)
let currentFrame = 0;

// Ajusta canvas para resolucao retina
function resizeCanvas() {
  const dpr = window.devicePixelRatio || 1;
  canvas.width = window.innerWidth * dpr;
  canvas.height = window.innerHeight * dpr;
  canvas.style.width = window.innerWidth + "px";
  canvas.style.height = window.innerHeight + "px";
  ctx.scale(dpr, dpr);
  // Forca redesenho do frame atual
  if (frames[currentFrame]) drawFrame(currentFrame);
}
window.addEventListener("resize", resizeCanvas);

// Amostra cor de fundo dos pixels das bordas do frame
function sampleBgColor(img) {
  const tempCanvas = document.createElement("canvas");
  tempCanvas.width = img.naturalWidth;
  tempCanvas.height = img.naturalHeight;
  const tempCtx = tempCanvas.getContext("2d");
  tempCtx.drawImage(img, 0, 0);
  const pixel = tempCtx.getImageData(2, 2, 1, 1).data;
  return "rgb(" + pixel[0] + "," + pixel[1] + "," + pixel[2] + ")";
}

// Desenha frame com padding (modo cover suavizado)
function drawFrame(index) {
  const img = frames[index];
  if (!img) return;
  const cw = canvas.width, ch = canvas.height;
  const iw = img.naturalWidth, ih = img.naturalHeight;
  const scale = Math.max(cw / iw, ch / ih) * IMAGE_SCALE;
  const dw = iw * scale, dh = ih * scale;
  const dx = (cw - dw) / 2, dy = (ch - dh) / 2;
  // Preenche fundo com cor amostrada
  ctx.fillStyle = bgColor;
  ctx.fillRect(0, 0, cw, ch);
  ctx.drawImage(img, dx, dy, dw, dh);
  // Amostra nova cor de fundo a cada 20 frames
  if (index % 20 === 0) bgColor = sampleBgColor(img);
}

// === Frame Interpolation — scroll parece video, nao slideshow ===
function drawFrameInterpolated(exactIndex) {
  const lower = Math.floor(exactIndex);
  const upper = Math.min(lower + 1, FRAME_COUNT - 1);
  const blend = exactIndex - lower;

  if (blend < 0.01 || lower === upper) {
    drawFrame(lower);
    return;
  }
  drawFrame(lower);
  if (frames[upper]) {
    ctx.globalAlpha = blend;
    const img = frames[upper];
    const scale = Math.max(canvas.width / img.naturalWidth, canvas.height / img.naturalHeight) * IMAGE_SCALE;
    const dw = img.naturalWidth * scale, dh = img.naturalHeight * scale;
    ctx.drawImage(img, (canvas.width - dw) / 2, (canvas.height - dh) / 2, dw, dh);
    ctx.globalAlpha = 1;
  }
}
```
#### 6d. Vinculacao Frame-ao-Scroll com Cross-Fade dos 3 Videos

```js
// --- Camada 1 (extensao): vinculacao scroll + cross-fade entre videos ---
// V1 = frames 0-74, V2 = 75-149, V3 = 150-224
const VIDEO_BOUNDARIES = [0, 75, 150];
const CROSSFADE_FRAMES = 10;
const FRAME_SPEED = 2.0; // 1.8-2.2
function drawFrameWithCrossfade(index) {
  for (let i = 1; i < VIDEO_BOUNDARIES.length; i++) {
    const boundary = VIDEO_BOUNDARIES[i];
    const fadeStart = boundary - CROSSFADE_FRAMES;
    if (index >= fadeStart && index < boundary && frames[index] && frames[boundary]) {
      const blendAlpha = (index - fadeStart) / CROSSFADE_FRAMES;
      // Desenha frame atual
      drawFrame(index);
      // Sobrepoe proximo video com opacidade crescente
      ctx.globalAlpha = blendAlpha;
      const nextImg = frames[boundary];
      const sc = Math.max(canvas.width / nextImg.naturalWidth, canvas.height / nextImg.naturalHeight) * IMAGE_SCALE;
      const dw = nextImg.naturalWidth * sc;
      const dh = nextImg.naturalHeight * sc;
      ctx.drawImage(nextImg, (canvas.width - dw) / 2, (canvas.height - dh) / 2, dw, dh);
      ctx.globalAlpha = 1;
      return;
    }
  }
  drawFrame(index);
}

function initFrameScroll() {
  ScrollTrigger.create({
    trigger: scrollContainer,
    start: "top top",
    end: "bottom bottom",
    scrub: true,
    onUpdate: (self) => {
      const accelerated = Math.min(self.progress * FRAME_SPEED, 1);
      // Float index para interpolacao suave
      const exactIndex = Math.min(accelerated * FRAME_COUNT, FRAME_COUNT - 1);
      const index = Math.floor(exactIndex);
      // Atualiza intensidade global
      window.scrollIntensity = getIntensityWithSilence(self.progress);
      if (index !== currentFrame) {
        currentFrame = index;
        requestAnimationFrame(() => {
          // Usa interpolacao nas fronteiras, crossfade entre videos
          if (exactIndex - index > 0.01) {
            drawFrameInterpolated(exactIndex);
          } else {
            drawFrameWithCrossfade(currentFrame);
          }
        });
      }
    }
  });
}
```

#### 6d-ii. Crescendo Emocional — intensidade cresce com o scroll

Outros modulos (particulas, audio, cursor glow) devem ler `window.scrollIntensity` para reagir a intensidade emocional da jornada. Valor varia de 0.15 (silencio) a 1.0 (pico).

```js
// === Crescendo Emocional — mapa de intensidade ===
function getIntensity(progress) {
  // 0-30%: calmo (0.3), 30-60%: crescendo (0.6), 60-90%: intenso (1.0), 90-100%: calmo novamente (0.4)
  if (progress < 0.3) return 0.3 + progress * 1.0;
  if (progress < 0.6) return 0.6 + (progress - 0.3) * 1.33;
  if (progress < 0.9) return 1.0;
  return 1.0 - (progress - 0.9) * 6.0;
}

// Nos gaps de silencio (28-33%, 55-60%, 85-90%), a intensidade cai
function getIntensityWithSilence(progress) {
  const silenceGaps = [[0.28, 0.33], [0.55, 0.60], [0.85, 0.90]];
  for (const [start, end] of silenceGaps) {
    if (progress >= start && progress <= end) {
      return 0.15; // intensidade minima durante silencio
    }
  }
  return getIntensity(progress);
}

// Expor globalmente para outros modulos
window.scrollIntensity = 0.3;
```
#### 6e. Sistema de Animacao das Secoes (9 tipos)

```js
// --- Camada 2: Animacoes GSAP por secao ---
function setupSectionAnimation(section) {
  const type = section.dataset.animation;
  const persist = section.dataset.persist === "true";
  const enter = parseFloat(section.dataset.enter) / 100;
  const leave = parseFloat(section.dataset.leave) / 100;
  const mid = (enter + leave) / 2;

  // Posiciona secao no ponto medio do range
  section.style.top = (mid * 100) + "%";
  section.style.transform = "translateY(-50%)";

  // Seleciona elementos animaveis
  const children = section.querySelectorAll(
    ".section-label, .section-heading, .section-body, .section-note, " +
    ".cta-button, .stat, .feature-card, blockquote, .gi-photo-about"
  );

  const tl = gsap.timeline({ paused: true });

  // 9 tipos de animacao — nunca repetir consecutivamente
  const anims = {
    "fade-up":    { y: 50, opacity: 0, stagger: 0.12, duration: 0.9, ease: "power3.out" },
    "slide-left": { x: -80, opacity: 0, stagger: 0.14, duration: 0.9, ease: "power3.out" },
    "slide-right":{ x: 80, opacity: 0, stagger: 0.14, duration: 0.9, ease: "power3.out" },
    "scale-up":   { scale: 0.85, opacity: 0, stagger: 0.12, duration: 1.0, ease: "power2.out" },
    "rotate-in":  { y: 40, rotation: 3, opacity: 0, stagger: 0.1, duration: 0.9, ease: "power3.out" },
    "stagger-up": { y: 60, opacity: 0, stagger: 0.15, duration: 0.8, ease: "power3.out" },
    "clip-reveal": { clipPath: "inset(100% 0 0 0)", opacity: 0, stagger: 0.15, duration: 1.2, ease: "power4.inOut" },
    "blur-in":    { filter: "blur(12px)", opacity: 0, y: 20, stagger: 0.12, duration: 1.0, ease: "power2.out" }
  };

  if (type === "split-chars") {
    const heading = section.querySelector(".section-heading");
    if (heading) {
      const text = heading.textContent;
      heading.textContent = "";
      const chars = text.split("").map(function(c) {
        const span = document.createElement("span");
        span.textContent = c;
        span.style.display = "inline-block";
        heading.appendChild(span);
        return span;
      });
      tl.from(chars, { y: 40, opacity: 0, rotateX: -90, stagger: 0.03, duration: 0.6, ease: "power3.out" });
    }
    tl.from(section.querySelectorAll(".section-label, .section-body"),
      { y: 30, opacity: 0, stagger: 0.12, duration: 0.8, ease: "power3.out" }, "-=0.3");
  } else if (anims[type]) {
    tl.from(children, anims[type]);
  }

  ScrollTrigger.create({
    trigger: scrollContainer, start: "top top", end: "bottom bottom", scrub: true,
    onUpdate: (self) => {
      const p = self.progress;
      if (p >= enter && p <= leave) {
        const fadeProgress = Math.min(1, (p - enter) / 0.02);
        section.style.opacity = fadeProgress;
        if (fadeProgress > 0.5 && tl.progress() === 0) tl.play();
      } else if (p > leave && persist) { section.style.opacity = 1; }
      else { section.style.opacity = 0; if (!persist && tl.progress() > 0) tl.reverse(); }
    }
  });
}

function initSections() {
  document.querySelectorAll(".scroll-section").forEach(setupSectionAnimation);
}
```
#### 6f. Animacoes de Contador (com cores individuais)

```js
// --- Contadores animados (cada um com cor diferente) ---
function initCounters() {
  document.querySelectorAll(".stat-number").forEach(function(el) {
    const target = parseFloat(el.dataset.value);
    const decimals = parseInt(el.dataset.decimals || "0");
    gsap.from(el, {
      textContent: 0,
      duration: 2,
      ease: "power1.out",
      snap: { textContent: decimals === 0 ? 1 : 0.01 },
      scrollTrigger: {
        trigger: el.closest(".scroll-section"),
        start: "top 70%",
        toggleActions: "play none none reverse"
      }
    });
  });
}
```
#### 6g. Marquee Horizontal com Palavras Fantasma

```js
// --- Marquee: texto gigante deslizando ---
function initMarquee() {
  var marqueeWrap = document.querySelector(".marquee-wrap");
  if (!marqueeWrap) return;
  gsap.to(marqueeWrap.querySelector(".marquee-text"), {
    xPercent: -25, ease: "none",
    scrollTrigger: { trigger: scrollContainer, start: "top top", end: "bottom bottom", scrub: true }
  });
  ScrollTrigger.create({
    trigger: scrollContainer, start: "top top", end: "bottom bottom", scrub: true,
    onUpdate: function(self) {
      var p = self.progress;
      if (p >= 0.32 && p <= 0.54) {
        marqueeWrap.style.opacity = Math.min(Math.min(1, (p - 0.32) / 0.03), Math.min(1, (0.54 - p) / 0.03));
      } else { marqueeWrap.style.opacity = 0; }
    }
  });
}
```
#### 6h. Overlay Escuro (para secao de estatisticas)

```js
// --- Overlay escuro: escurece fundo na secao de stats ---
function initDarkOverlay() {
  var overlay = document.getElementById("dark-overlay");
  var enter = 0.66, leave = 0.82, fadeRange = 0.04;
  ScrollTrigger.create({
    trigger: scrollContainer, start: "top top", end: "bottom bottom", scrub: true,
    onUpdate: function(self) {
      var p = self.progress, opacity = 0;
      if (p >= enter - fadeRange && p <= enter) opacity = (p - (enter - fadeRange)) / fadeRange;
      else if (p > enter && p < leave) opacity = 0.9;
      else if (p >= leave && p <= leave + fadeRange) opacity = 0.9 * (1 - (p - leave) / fadeRange);
      overlay.style.opacity = opacity;
    }
  });
}
```
#### 6i. Circle-Wipe Hero Reveal + Parallax

```js
// --- Transicao hero -> canvas com circulo expandindo ---
function initHeroTransition() {
  ScrollTrigger.create({
    trigger: scrollContainer, start: "top top", end: "bottom bottom", scrub: true,
    onUpdate: function(self) {
      var p = self.progress;
      heroSection.style.opacity = Math.max(0, 1 - p * 15);
      var wipeProgress = Math.min(1, Math.max(0, (p - 0.01) / 0.06));
      canvasWrap.style.clipPath = "circle(" + (wipeProgress * 75) + "% at 50% 50%)";
    }
  });
}

// === Hero — primeiros 3 segundos ===
function initHero() {
  // Parallax sutil na foto (mouse move)
  const heroImg = document.getElementById("hero-parallax");
  if (heroImg) {
    document.addEventListener("mousemove", (e) => {
      const x = (e.clientX / window.innerWidth - 0.5) * 15;
      const y = (e.clientY / window.innerHeight - 0.5) * 10;
      gsap.to(heroImg, { x, y, duration: 1.2, ease: "power2.out" });
    });
  }

  // Titulo palavra por palavra
  gsap.to(".hero-word", {
    opacity: 1, y: 0,
    stagger: 0.25,
    duration: 0.8,
    delay: 0.5,
    ease: "power3.out"
  });
}
```
