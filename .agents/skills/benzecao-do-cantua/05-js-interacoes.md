# 05 — JavaScript Interacoes: Steps 6j-6l

#### 6j. Cursor Customizado — Folha Dourada (Camada 3)

```js
// --- Camada 3: Cursor Folha Dourada ---
// Folha SVG 28x28px, cor --gold-ritual
// Rotacao suave de +-8 graus seguindo direcao do mouse
// Brilho radial dourado 200px ao redor, opacidade 0.06
// Desativado no mobile (touch nao tem hover)

var cursorEl = document.getElementById("custom-cursor");
var glowEl = document.getElementById("cursor-glow");
var mx = 0, my = 0, cx = 0, cy = 0;

// Rastreia posicao real do mouse
document.addEventListener("mousemove", function(e) {
  mx = e.clientX;
  my = e.clientY;
  // Glow segue imediatamente
  glowEl.style.left = mx + "px";
  glowEl.style.top = my + "px";
});

// Cursor segue com easing (parece organico)
function animCursor() {
  cx += (mx - cx) * 0.12;
  cy += (my - cy) * 0.12;
  cursorEl.style.left = (cx - 14) + "px";
  cursorEl.style.top = (cy - 14) + "px";
  // Rotacao de +-8 graus baseada na direcao do movimento
  var angle = Math.atan2(my - cy, mx - cx) * (180 / Math.PI);
  var clampedAngle = Math.max(-8, Math.min(8, angle * 0.3));
  cursorEl.style.transform = "rotate(" + clampedAngle + "deg)";
  requestAnimationFrame(animCursor);
}

function initCursor() {
  // Upgrade #8: Verificar tier de performance
  if (typeof PERF !== "undefined" && PERF.customCursor === false) return;
  // So ativa no desktop
  if (window.innerWidth > 768) {
    animCursor();
    // === Upgrade #1: Respiracao — o cursor vive ===
    // O glow do cursor pulsa independente do scroll
    gsap.to(glowEl, {
      scale: 1.05,
      opacity: 0.09,
      duration: 4,
      repeat: -1,
      yoyo: true,
      ease: "sine.inOut"
    });
  }
}
```

#### 6k. Particulas — Vaga-lumes Sagrados (Camada 4)

```js
// --- Camada 4: Particulas — Vaga-lumes Sagrados ---
// 40 desktop / 15 mobile
// 2 familias de cor: verdes + dourados
// Flutuam para cima lentamente (vy: -0.05 a -0.25)
// Repelem suavemente do cursor (raio 120px)
// Opacidade baixa (0.03-0.20) — sutil, nao distrai
// Upgrade #2: Reagem a window.scrollIntensity (definida em 04-js-core.md)
// Upgrade #6: Detectam idle — atraidas ao cursor quando usuario para

var pCanvas = document.getElementById("particles");
var pCtx = pCanvas.getContext("2d");
var pw, ph;

function resizeParticles() {
  pw = pCanvas.width = window.innerWidth;
  ph = pCanvas.height = window.innerHeight;
}

// Cores das particulas — verdes + dourados
var particleColors = [
  "rgba(58,107,85,",    // verde cantua (#3A6B55)
  "rgba(90,158,120,",   // verde leaf (#5A9E78)
  "rgba(139,196,160,",  // verde soft (#8BC4A0)
  "rgba(212,160,67,"    // dourado ritual (#D4A043)
];

// Upgrade #8: Respeita tier de performance para contagem de particulas
var PARTICLE_COUNT_BASE = window.innerWidth < 768 ? 15 : 40;
var PARTICLE_COUNT = (typeof PERF !== "undefined" && typeof PERF.particles === "number")
  ? PERF.particles : PARTICLE_COUNT_BASE;
var particles = [];

// === Upgrade #6: Ambiente te Sente — resposta ao idle ===
var isIdle = false;
var idleTimer = null;
var IDLE_TIMEOUT = 5000;

function resetIdleTimer() {
  if (isIdle) {
    isIdle = false;
    // Transicao suave de volta ao normal — particulas retomam repulsao
  }
  clearTimeout(idleTimer);
  idleTimer = setTimeout(function() {
    isIdle = true;
  }, IDLE_TIMEOUT);
}

document.addEventListener("mousemove", resetIdleTimer);
document.addEventListener("scroll", resetIdleTimer);
resetIdleTimer();

// Classe Particula — vaga-lume sagrado
function Particle() { this.reset(); }
Particle.prototype.reset = function() {
  this.x = Math.random() * pw;
  this.y = Math.random() * ph;
  this.size = Math.random() * 2.5 + 0.5;
  this.vy = -Math.random() * 0.20 - 0.05; // flutua para cima como bencao
  this.vx = (Math.random() - 0.5) * 0.15; // deriva suave
  this.opacity = Math.random() * 0.17 + 0.03; // sutil
  this.life = 0;
  this.maxLife = Math.random() * 700 + 300;
  this.color = particleColors[Math.floor(Math.random() * particleColors.length)];
};
Particle.prototype.update = function() {
  // Upgrade #2: Velocidade reage a intensidade do scroll
  var intensity = window.scrollIntensity || 0.3;
  this.x += this.vx * intensity;
  this.y += this.vy * (0.5 + intensity * 0.5);
  this.life++;
  if (this.life > this.maxLife || this.y < -10) this.reset();
  // Upgrade #6: Idle inverte comportamento (atracao vs repulsao)
  var dx = mx - this.x, dy = my - this.y;
  var dist = Math.sqrt(dx * dx + dy * dy);
  if (dist < 120) {
    if (isIdle) {
      // Atraidas gentilmente para o cursor (jardim espera por voce)
      this.x += dx * 0.001;
      this.y += dy * 0.001;
    } else {
      // Repelidas do cursor (comportamento normal)
      this.x -= dx * 0.003;
      this.y -= dy * 0.003;
    }
  }
  // Upgrade #9 (Modal): Convergem para o centro se modal aberto
  if (window.modalOpen) {
    var centerX = pw * 0.5, centerY = ph * 0.5;
    this.x += (centerX - this.x) * 0.002;
    this.y += (centerY - this.y) * 0.002;
  }
};
Particle.prototype.draw = function() {
  // Upgrade #2: Opacidade reage a intensidade do scroll
  var intensity = window.scrollIntensity || 0.3;
  var dynamicOpacity = this.opacity * (0.3 + intensity * 0.7);
  pCtx.beginPath();
  pCtx.arc(this.x, this.y, this.size, 0, Math.PI * 2);
  pCtx.fillStyle = this.color + dynamicOpacity + ")";
  pCtx.fill();
};

function initParticles() {
  // Upgrade #8: Se PERF.particles === 0, nao inicializar particulas
  if (typeof PERF !== "undefined" && PERF.particles === 0) return;
  resizeParticles();
  window.addEventListener("resize", resizeParticles);
  for (var i = 0; i < PARTICLE_COUNT; i++) particles.push(new Particle());
  animateParticles();
}

function animateParticles() {
  pCtx.clearRect(0, 0, pw, ph);
  particles.forEach(function(p) { p.update(); p.draw(); });
  requestAnimationFrame(animateParticles);
}
```

#### 6l. Reacoes de Clique — Sementes de Luz (Camada 6)

**CRITICO: Todo SVG dinamico deve usar `createElementNS` e `setAttribute` — NUNCA innerHTML ou template literals HTML.**

```js
// --- Camada 6: Reacoes de Clique — Sementes de Luz ---
// Cada clique planta 1 SVG principal (folha, flor, borboleta, passaro)
// + burst de 5-8 particulas douradas
// SVG cresce de scale 0 -> 1, sobe 80-120px com rotacao suave, dissolve em 2.5s
// Particulas do burst dispersam radialmente e somem em 1s
// Sons opcionais: sino, farfalhar de folha, canto de passaro
// SEGURANCA: usar createElementNS para criacao de SVG, nunca injecao de string

// --- Fabricas de SVG tematicos (DOM seguro) ---

// Folha sagrada
function createLeafSVG() {
  var svgNS = "http://www.w3.org/2000/svg";
  var svg = document.createElementNS(svgNS, "svg");
  svg.setAttribute("width", "24");
  svg.setAttribute("height", "24");
  svg.setAttribute("viewBox", "0 0 24 24");
  var path = document.createElementNS(svgNS, "path");
  path.setAttribute("d", "M12 2C12 2 4 8 4 15C4 19 7 22 12 22C17 22 20 19 20 15C20 8 12 2 12 2Z");
  path.setAttribute("fill", "#5A9E78");
  path.setAttribute("opacity", "0.7");
  svg.appendChild(path);
  // Nervura da folha
  var vein = document.createElementNS(svgNS, "path");
  vein.setAttribute("d", "M12 5V19M9 12C11 10 12 7 12 5");
  vein.setAttribute("stroke", "#FDFCFA");
  vein.setAttribute("stroke-width", "0.5");
  vein.setAttribute("fill", "none");
  vein.setAttribute("opacity", "0.3");
  svg.appendChild(vein);
  return svg;
}

// Flor do Cantua
function createFlowerSVG() {
  var svgNS = "http://www.w3.org/2000/svg";
  var svg = document.createElementNS(svgNS, "svg");
  svg.setAttribute("width", "24");
  svg.setAttribute("height", "24");
  svg.setAttribute("viewBox", "0 0 24 24");
  // Centro da flor
  var center = document.createElementNS(svgNS, "circle");
  center.setAttribute("cx", "12");
  center.setAttribute("cy", "12");
  center.setAttribute("r", "4");
  center.setAttribute("fill", "#D4A043");
  svg.appendChild(center);
  // Petalas ao redor
  var petalPositions = [[12, 5], [18, 9], [16, 17], [8, 17], [6, 9]];
  petalPositions.forEach(function(pos) {
    var petal = document.createElementNS(svgNS, "circle");
    petal.setAttribute("cx", String(pos[0]));
    petal.setAttribute("cy", String(pos[1]));
    petal.setAttribute("r", "3");
    petal.setAttribute("fill", "#D4A043");
    petal.setAttribute("opacity", "0.6");
    svg.appendChild(petal);
  });
  return svg;
}

// Borboleta sagrada
function createButterflySVG() {
  var svgNS = "http://www.w3.org/2000/svg";
  var svg = document.createElementNS(svgNS, "svg");
  svg.setAttribute("width", "24");
  svg.setAttribute("height", "24");
  svg.setAttribute("viewBox", "0 0 24 24");
  // Asas (elipses)
  var wings = [
    [8, 9, 5, 6, "#5A9E78"],   // asa superior esquerda — verde leaf
    [16, 9, 5, 6, "#5A9E78"],  // asa superior direita — verde leaf
    [9, 17, 4, 4, "#D4A043"],  // asa inferior esquerda — dourado
    [15, 17, 4, 4, "#D4A043"]  // asa inferior direita — dourado
  ];
  wings.forEach(function(w) {
    var el = document.createElementNS(svgNS, "ellipse");
    el.setAttribute("cx", String(w[0]));
    el.setAttribute("cy", String(w[1]));
    el.setAttribute("rx", String(w[2]));
    el.setAttribute("ry", String(w[3]));
    el.setAttribute("fill", w[4]);
    el.setAttribute("opacity", "0.6");
    svg.appendChild(el);
  });
  // Corpo da borboleta
  var body = document.createElementNS(svgNS, "rect");
  body.setAttribute("x", "11");
  body.setAttribute("y", "6");
  body.setAttribute("width", "2");
  body.setAttribute("height", "14");
  body.setAttribute("rx", "1");
  body.setAttribute("fill", "#2C1E14");
  body.setAttribute("opacity", "0.5");
  svg.appendChild(body);
  return svg;
}

// Passaro em voo
function createBirdSVG() {
  var svgNS = "http://www.w3.org/2000/svg";
  var svg = document.createElementNS(svgNS, "svg");
  svg.setAttribute("width", "24");
  svg.setAttribute("height", "24");
  svg.setAttribute("viewBox", "0 0 24 24");
  var path = document.createElementNS(svgNS, "path");
  path.setAttribute("d", "M2 16C2 16 6 12 10 12C12 12 14 14 14 14L20 8C20 8 18 14 16 16C14 18 10 18 8 18C4 18 2 16 2 16Z");
  path.setAttribute("fill", "#5A9E78");
  path.setAttribute("opacity", "0.7");
  svg.appendChild(path);
  return svg;
}

var svgFactories = [createLeafSVG, createFlowerSVG, createButterflySVG, createBirdSVG];

// Sons de clique opcionais (alternados)
var clickSounds = [];
var clickSoundIndex = 0;
var clickSoundPaths = ["audio/click-bell.mp3", "audio/click-bird.mp3", "audio/click-wind.mp3"];

// Pre-carrega sons de clique se existirem
clickSoundPaths.forEach(function(path) {
  var snd = new Audio(path);
  snd.volume = 0.15;
  snd.preload = "auto";
  clickSounds.push(snd);
});

function playClickSound() {
  if (clickSounds.length === 0) return;
  var sound = clickSounds[clickSoundIndex % clickSounds.length];
  sound.currentTime = 0;
  sound.play().catch(function() {}); // falha silenciosa se bloqueado
  clickSoundIndex++;
}

function initClickReactions() {
  // Upgrade #8: Se PERF.clickReactions === false, nao registrar click listener
  if (typeof PERF !== "undefined" && PERF.clickReactions === false) return;
  document.addEventListener("click", function(e) {
    // Pula cliques em elementos interativos
    if (e.target.closest("button, a, input, textarea, .modal, .modal-overlay")) return;

    // 1. Gera SVG principal (semente de luz)
    var wrapper = document.createElement("div");
    wrapper.className = "click-reaction";
    wrapper.style.position = "fixed";
    wrapper.style.left = (e.clientX - 12) + "px";
    wrapper.style.top = (e.clientY - 12) + "px";
    wrapper.style.pointerEvents = "none";
    wrapper.style.zIndex = "9000";

    var svg = svgFactories[Math.floor(Math.random() * svgFactories.length)]();
    wrapper.appendChild(svg);
    document.body.appendChild(wrapper);

    // Anima: cresce, sobe 80-120px, roda suave, dissolve em 2.5s
    var riseDistance = -(80 + Math.random() * 40);
    gsap.fromTo(wrapper,
      { scale: 0, opacity: 1, rotation: Math.random() * 30 - 15 },
      {
        scale: 1.2, opacity: 0, y: riseDistance,
        rotation: Math.random() * 60 - 30,
        duration: 2.5, ease: "power2.out",
        onComplete: function() { wrapper.remove(); }
      }
    );

    // 2. Burst de 5-8 particulas douradas ao redor do clique
    var burstCount = 5 + Math.floor(Math.random() * 4);
    for (var i = 0; i < burstCount; i++) {
      var dot = document.createElement("div");
      dot.className = "click-particle";
      var angle = (Math.PI * 2 / burstCount) * i + Math.random() * 0.5;
      var dist = 30 + Math.random() * 20;
      dot.style.position = "fixed";
      dot.style.left = e.clientX + "px";
      dot.style.top = e.clientY + "px";
      dot.style.width = "4px";
      dot.style.height = "4px";
      dot.style.borderRadius = "50%";
      dot.style.pointerEvents = "none";
      dot.style.zIndex = "9000";
      dot.style.background = "#D4A043"; // dourado ritual
      document.body.appendChild(dot);
      gsap.to(dot, {
        x: Math.cos(angle) * dist,
        y: Math.sin(angle) * dist,
        opacity: 0, scale: 0,
        duration: 1, ease: "power2.out",
        onComplete: (function(d) { return function() { d.remove(); }; })(dot)
      });
    }

    // 3. Toca som de clique (alterna entre sino, passaro, vento)
    playClickSound();
  });
}
```
