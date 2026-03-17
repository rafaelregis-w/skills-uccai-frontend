# 06 — JavaScript Audio e Detalhes: Steps 6m-6p + Referencias

#### 6m. Audio Ambiente — Floresta Hipnotica (Camada 5)

```js
// --- Camada 5: Audio — Floresta Hipnotica ---
// NUNCA autoplay (respeita politica do navegador)
// Inicia no primeiro clique ou scroll com fade-in de 2s
// Volume base: 0.25, reage ao scroll (mais alto em secoes dramaticas)
// Botao mute sempre visivel no header
// Loop infinito, ritmo repetitivo e imersivo

var audio = new Audio("audio/ambient.mp3");
audio.loop = true;
audio.volume = 0;
var audioStarted = false;
var audioMuted = false;

// === Upgrade #3: Som de Abertura — primeiro toque tem sino/vento especial ===
var openingSound = new Audio("audio/click-bell.mp3");
openingSound.volume = 0;

function playOpeningSound() {
  openingSound.play().catch(function() {});
  gsap.to(openingSound, { volume: 0.3, duration: 0.5 });
  gsap.to(openingSound, { volume: 0, duration: 1.5, delay: 1.0 });
}

function startAudio() {
  if (audioStarted) return;
  audioStarted = true;
  // Upgrade #3: Toca som de abertura antes do loop ambient
  playOpeningSound();
  audio.play().catch(function() {}); // falha silenciosa se navegador bloquear
  gsap.to(audio, { volume: 0.25, duration: 2 });
}

function initAudio() {
  // Inicia na primeira interacao (respeita politica de autoplay)
  document.addEventListener("click", startAudio, { once: true });
  document.addEventListener("scroll", startAudio, { once: true });

  // Botao mute
  var muteBtn = document.querySelector(".btn-mute");
  if (muteBtn) {
    muteBtn.addEventListener("click", function(e) {
      e.stopPropagation(); // nao dispara reacao de clique
      audioMuted = !audioMuted;
      gsap.to(audio, { volume: audioMuted ? 0 : 0.25, duration: 0.5 });
      muteBtn.textContent = audioMuted ? "\u{1F507}" : "\u{1F50A}";
    });
  }

  // === Upgrade #2: Audio Crescendo — volume segue a intensidade do scroll ===
  function updateAudioIntensity(progress) {
    if (audioMuted || !audioStarted) return;
    var intensity = window.scrollIntensity || 0.3;
    // Volume base 0.15, pico 0.35 (modulado por scrollIntensity)
    var targetVolume = 0.15 + intensity * 0.20;
    // Lacunas de silencio: volume cai para quase-mudo
    if (progress > 0.28 && progress < 0.33) targetVolume = 0.08;
    if (progress > 0.55 && progress < 0.60) targetVolume = 0.08;
    if (progress > 0.85 && progress < 0.90) targetVolume = 0.08;
    gsap.to(audio, { volume: targetVolume, duration: 0.5, overwrite: true });
  }

  // Volume reage ao scroll (integrado com scrollIntensity)
  ScrollTrigger.create({
    trigger: scrollContainer,
    start: "top top",
    end: "bottom bottom",
    scrub: true,
    onUpdate: function(self) {
      if (audioMuted || !audioStarted) return;
      var p = self.progress;
      // Upgrade #2: Usa curva de intensidade com lacunas de silencio
      updateAudioIntensity(p);
      // Secoes dramaticas ainda recebem boost extra
      var vol = 0.15 + (window.scrollIntensity || 0.3) * 0.20;
      if (p > 0.22 && p < 0.34) vol = Math.max(vol, 0.35); // banda de fogo
      if (p > 0.66 && p < 0.82) vol = Math.max(vol, 0.30); // stats
      if (p > 0.82) vol = Math.max(vol, 0.35);              // CTA/chamado
      // Lacunas de silencio sobrescrevem
      if ((p > 0.28 && p < 0.33) || (p > 0.55 && p < 0.60) || (p > 0.85 && p < 0.90)) {
        vol = 0.08;
      }
      gsap.to(audio, { volume: vol, duration: 0.5, overwrite: true });
    }
  });
}
```

#### 6n. Elementos Descobriveis (Camada 7)

```js
// --- Camada 7: Elementos Descobriveis ---
// Dicas visuais sutis (pulsacao dourada)
// Revelam conteudo no clique com animacao

function initDiscoverables() {
  document.querySelectorAll(".discoverable").forEach(function(el) {
    // Dica visual: pulsacao dourada sutil
    gsap.to(el, {
      boxShadow: "0 0 15px rgba(212,160,67,0.3)",
      repeat: -1, yoyo: true, duration: 2, ease: "sine.inOut"
    });

    el.addEventListener("click", function() {
      var targetId = el.dataset.reveal;
      var hidden = document.getElementById(targetId);
      if (!hidden || hidden.classList.contains("revealed")) return;

      hidden.classList.add("revealed");
      gsap.fromTo(hidden,
        { height: 0, opacity: 0, overflow: "hidden" },
        { height: "auto", opacity: 1, duration: 0.8, ease: "power3.out" }
      );
      // Para animacao de dica
      gsap.killTweensOf(el);
      el.style.boxShadow = "none";
    });
  });
}
```

#### 6o. Modal de Inscricao

```js
// --- Modal: formulario de inscricao ---

// === Upgrade #9: Modal Sagrado — coracao do jardim ===
function openModalSagrado() {
  var modal = document.getElementById("modal-inscricao");
  var overlay = document.getElementById("modal-overlay");
  overlay.classList.add("active");

  // Particulas convergem para o centro (flag global)
  window.modalOpen = true;

  // Campos aparecem um por um
  var fields = modal.querySelectorAll("input, textarea, .btn-cta, .cta-submit");
  gsap.fromTo(fields,
    { opacity: 0, y: 20 },
    { opacity: 1, y: 0, stagger: 0.15, duration: 0.6, delay: 0.3, ease: "power3.out" }
  );

  // Botao CTA com glow pulsante dourado
  var ctaBtn = modal.querySelector(".btn-cta, .cta-submit");
  if (ctaBtn) {
    gsap.to(ctaBtn, {
      boxShadow: "0 0 30px rgba(212,160,67,0.3)",
      repeat: -1, yoyo: true, duration: 2, ease: "sine.inOut"
    });
  }
}

function closeModalSagrado() {
  window.modalOpen = false;
  var overlay = document.getElementById("modal-overlay");
  var modal = document.getElementById("modal-inscricao");
  gsap.to(modal, { opacity: 0, duration: 0.4, onComplete: function() {
    overlay.classList.remove("active");
    modal.style.opacity = "";
    // Para animacao de glow do CTA
    var ctaBtn = modal.querySelector(".btn-cta, .cta-submit");
    if (ctaBtn) gsap.killTweensOf(ctaBtn);
  }});
}

function initModal() {
  var overlay = document.getElementById("modal-overlay");
  var modal = document.getElementById("modal-inscricao");
  var closeBtn = modal.querySelector(".modal-close");
  var form = document.getElementById("form-inscricao");

  // Todos os botoes de inscricao abrem o modal (Upgrade #9: usa abertura sagrada)
  document.querySelectorAll(".btn-inscrever, .btn-inscrever-cta").forEach(function(btn) {
    btn.addEventListener("click", function(e) {
      e.stopPropagation();
      openModalSagrado();
    });
  });

  // Fechar no botao X (Upgrade #9: usa fechamento sagrado)
  closeBtn.addEventListener("click", function() {
    closeModalSagrado();
  });

  // Fechar clicando no overlay (fora do modal)
  overlay.addEventListener("click", function(e) {
    if (e.target === overlay) {
      closeModalSagrado();
    }
  });

  // Mascara de WhatsApp (00) 00000-0000
  var whatsappInput = document.getElementById("whatsapp");
  if (whatsappInput) {
    whatsappInput.addEventListener("input", function(e) {
      var value = e.target.value.replace(/\D/g, "");
      if (value.length <= 2) {
        e.target.value = "(" + value;
      } else if (value.length <= 7) {
        e.target.value = "(" + value.substring(0, 2) + ") " + value.substring(2);
      } else {
        e.target.value = "(" + value.substring(0, 2) + ") " + value.substring(2, 7) + "-" + value.substring(7, 11);
      }
    });
  }

  // Submit visual (sem backend por enquanto)
  form.addEventListener("submit", function(e) {
    e.preventDefault();
    var submitBtn = form.querySelector(".cta-submit");
    submitBtn.textContent = "Inscricao recebida!";
    submitBtn.style.background = "var(--green-cantua)";
    submitBtn.disabled = true;
    // Fecha modal apos 2s
    setTimeout(function() {
      overlay.classList.remove("active");
      // Reseta formulario
      form.reset();
      submitBtn.textContent = "Quero receber a benzecao";
      submitBtn.style.background = "var(--gold-ritual)";
      submitBtn.disabled = false;
    }, 2000);
  });
}
```

#### 6p. Funcao Mestre — Inicializa Todas as Camadas

```js
// --- Inicializa todas as 7 camadas ---
function initAllLayers() {
  resizeCanvas();

  // Camada 1: Frames + cross-fade
  initFrameScroll();

  // Camada 2: Animacoes GSAP
  initSections();
  initCounters();
  initMarquee();
  initDarkOverlay();
  initHeroTransition();

  // Camada 3: Cursor folha dourada
  initCursor();

  // Camada 4: Particulas vaga-lumes
  initParticles();

  // Camada 5: Audio floresta hipnotica
  initAudio();

  // Camada 6: Cliques sementes de luz
  initClickReactions();

  // Camada 7: Elementos descobriveis
  initDiscoverables();

  // Modal de inscricao
  initModal();
}
```

---

## Detalhes das Interacoes

### Cursor — Folha Dourada (Folha Dourada)

| Propriedade | Valor |
|-------------|-------|
| Forma | SVG folha, 28x28px |
| Cor | --gold-ritual (#D4A043) |
| Rotacao | +-8 graus seguindo direcao do mouse |
| Brilho (glow) | Radial 200px, rgba(212,160,67,0.06) |
| Easing | 0.12 (suave, organico) |
| Mobile | Desativado (cursor nativo) |

### Particulas — Vaga-lumes Sagrados

| Propriedade | Valor |
|-------------|-------|
| Quantidade | 40 desktop / 15 mobile |
| Cores | Verde #5A9E78, #8BC4A0, Dourado #D4A043, #E8C87A |
| Direcao | Flutuam para cima (vy: -0.05 a -0.25) |
| Repulsao do cursor | Raio 120px, forca 0.003 |
| Opacidade | 0.03 a 0.20 (sutil) |
| Tamanho | 0.5 a 3.0px |

### Clique — Sementes de Luz

| Propriedade | Valor |
|-------------|-------|
| SVGs | Folha, flor, borboleta, passaro (aleatorio) |
| Crescimento | scale 0 -> 1.2 |
| Subida | 80-120px |
| Rotacao | +-30 graus |
| Duracao | 2.5s |
| Burst | 5-8 particulas douradas, dispersao radial, 1s |
| Sons | Sino, passaro, vento (alternam) |
| Seguranca | createElementNS, nunca innerHTML |

### Audio — Floresta Hipnotica

| Propriedade | Valor |
|-------------|-------|
| Autoplay | NUNCA — inicia na primeira interacao |
| Fade-in | 2s |
| Volume base | 0.25 |
| Volume banda de fogo | 0.35 |
| Volume CTA | 0.35 |
| Loop | Infinito |
| Mute | Botao sempre visivel no header |

---

## Referencia Rapida de Tipos de Animacao

| Tipo | Estado Inicial | Anima Para | Duracao | Ease |
|------|---------------|-----------|---------|------|
| `fade-up` | y:50, opacity:0 | y:0, opacity:1 | 0.9s | power3.out |
| `slide-left` | x:-80, opacity:0 | x:0, opacity:1 | 0.9s | power3.out |
| `slide-right` | x:80, opacity:0 | x:0, opacity:1 | 0.9s | power3.out |
| `scale-up` | scale:0.85, opacity:0 | scale:1, opacity:1 | 1.0s | power2.out |
| `rotate-in` | y:40, rotation:3, opacity:0 | y:0, rotation:0, opacity:1 | 0.9s | power3.out |
| `stagger-up` | y:60, opacity:0 | y:0, opacity:1 | 0.8s | power3.out |
| `clip-reveal` | clipPath:inset(100% 0 0 0) | clipPath:inset(0%) | 1.2s | power4.inOut |
| `blur-in` | filter:blur(12px), opacity:0, y:20 | clear, opacity:1, y:0 | 1.0s | power2.out |
| `split-chars` | por-caractere: y:40, rotateX:-90 | y:0, rotateX:0 | 0.6s | power3.out |

Todos usam stagger (0.03-0.15s). **Nunca repetir o mesmo tipo em secoes consecutivas.**

Distribuicao no HTML:
- Sobre: `slide-left`
- Banda de fogo: `clip-reveal`
- Features: `stagger-up`
- Depoimento: `blur-in`
- Stats: `stagger-up` (permitido pois nao e consecutivo com features)
- CTA: `scale-up`

---

## Anti-Padroes (O que NAO fazer)

### Herdados do skill base:
- **Emojis como elementos visuais** — sempre usar SVG. Emojis renderizam diferente por OS e parecem baratos
- **Audio autoplay** — navegadores bloqueiam. Iniciar na primeira interacao com fade-in
- **Cursor padrao do navegador** — substituir com SVG tematico no desktop, restaurar no mobile
- **Paleta monocromatica** — usar 5-7 cores com proporcoes e papeis definidos
- **Particulas de cor unica** — misturar 3-4 cores da paleta
- **Modo cover puro** (Math.max em 1.0) — corta no header. Usar IMAGE_SCALE 0.82-0.90
- **Modo contain puro** (Math.min) — deixa borda visivel. Usar cover com padding
- **FRAME_SPEED < 1.8** — parece lento. Usar 1.8-2.2
- **Hero < 20% do range de scroll** — primeira impressao precisa de espaco
- **Mesma animacao consecutiva** — nunca repetir tipo de entrada
- **Grids largos centralizados sobre canvas** — redesenhar como listas na zona lateral de 40%
- **Scroll < 800vh** para 6+ secoes — tudo parece apressado
- **Cards ciclando em secao fixada** — cada card precisa de tempo
- **Branco puro #FFFFFF** — sempre usar brancos quentes (#FDFCFA, #F7F4EF)
- **Transicoes abruptas entre videos** — usar cross-fade de 10 frames
- **Injecao de HTML via string** — usar metodos DOM (createElement, createElementNS)

### Especificos da Benzecao do Cantua:
- **Monocromatico** — so verde ou so escuro mata a energia. Todas as 5 cores devem estar presentes
- **Verde com violeta/roxo** — conflita, nao combina com a energia da Gi
- **Formulario no fundo como landing page** — botao fica no header, site e exploracao
- **Muitas cores de acento** — usar APENAS verde + dourado como cores ativas
- **Cursor padrao do navegador** — substituir com folha dourada SVG, desativar so no mobile
- **Audio autoplay** — respeitar politicas do navegador, iniciar na primeira interacao

---

## Resolucao de Problemas

### Herdados do skill base:
- **Frames nao carregam**: Servir via HTTP, nao funciona com `file://`
- **Scroll travando**: Aumentar valor do `scrub`, reduzir quantidade de frames
- **Flashes brancos**: Garantir que todos os frames carregaram antes de esconder loader
- **Canvas borrado**: Aplicar escala `devicePixelRatio` nas dimensoes
- **Conflitos com Lenis**: Garantir `lenis.on("scroll", ScrollTrigger.update)` conectado
- **Contadores nao animam**: Verificar atributo `data-value` e configuracoes de snap
- **Problemas de memoria no mobile**: Reduzir frames para <150, redimensionar para 1280px
- **Cursor pisca**: Garantir `pointer-events: none` no cursor e glow
- **Particulas distraem**: Reduzir quantidade, diminuir range de opacidade (0.03-0.12)
- **Audio nao inicia**: Primeira interacao deve ser gesto real do usuario (clique ou scroll)
- **Pulo entre videos**: Implementar cross-fade com 10 frames de sobreposicao
- **Reacoes de clique em botoes**: Usar `e.stopPropagation()` em botoes funcionais

### Especificos da Benzecao do Cantua:
- **Pulo entre os 3 videos**: Cross-fade de 10 frames nas fronteiras (VIDEO_BOUNDARIES)
- **Modal nao fecha**: Event listeners tanto no overlay QUANTO no botao X
- **Cores parecem erradas**: Verificar se cada secao segue a tabela de degrades acima
- **Botao inscrever nao abre modal**: Verificar se `.btn-inscrever` e `.btn-inscrever-cta` ambos tem listener
- **Mascara de WhatsApp falha**: Verificar regex de limpeza e formatacao no input handler
- **Feature cards desalinhados no mobile**: Garantir grid muda para 1 coluna em <768px
- **Stats sem cores**: Verificar classes `.stat-color-green`, `.stat-color-gold`, etc.

---

## Variacoes de Clip-Path

- Revelacao circular: `circle(0% at 50% 50%)` -> `circle(75% at 50% 50%)`
- Wipe da esquerda: `inset(0 100% 0 0)` -> `inset(0 0% 0 0)`
- Wipe de baixo: `inset(100% 0 0 0)` -> `inset(0% 0 0 0)`
- Poligono custom: `polygon(50% 0%, 50% 0%, 50% 100%, 50% 100%)` -> `polygon(0% 0%, 100% 0%, 100% 100%, 0% 100%)`
