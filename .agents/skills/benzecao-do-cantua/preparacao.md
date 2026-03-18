# Preparação

## Passo 1: Verificar Assets

Rodar: `bash .agents/skills/benzecao-do-cantua/scripts/check-assets.sh`

Assets obrigatórios:
- `videos/video1.mp4` a `video6.mp4` (6 vídeos — são o background visual)

Assets opcionais:
- `fotos/1gi.jpg`, `fotos/2gi.jpg` (conteúdo editorial, nunca background)
- `audio/ambient.mp3`

## Passo 2: Preparar Vídeos para Scrubbed Playback

Scrubbed video (Apple-style) exige vídeos otimizados para seek rápido.

### Specs ideais
- **Codec:** H.264 Baseline profile (decode mais rápido, melhor seek)
- **Resolução:** 1920x1080 máx (1280x720 se performance é prioridade)
- **Duração:** 3-8s por vídeo (mais curto = mais suave no scrub)
- **GOP:** Keyframe a cada 15 frames (`-g 15`)
- **Áudio:** Removido do vídeo (`-an`)
- **Fast start:** `moov` atom no início (`-movflags +faststart`)

### Comando ffmpeg

```bash
ffmpeg -i input.mp4 -c:v libx264 -profile:v baseline \
  -g 15 -keyint_min 15 -sc_threshold 0 \
  -movflags +faststart -an -preset slow \
  -crf 23 videos/video1.mp4
```

Repetir para video2 a video6.

### Inspecionar vídeos

```bash
ffprobe -v error -select_streams v:0 \
  -show_entries stream=width,height,duration,r_frame_rate,codec_name \
  -of default=noprint_wrappers=1 videos/video1.mp4
```

Ver técnica completa em `references/scroll-video-technique.md`.

## Passo 3: Scaffold

```text
index.html
css/style.css
js/app.js
videos/video1.mp4 ... video6.mp4
fotos/1gi.jpg, 2gi.jpg  (opcionais — conteúdo editorial)
audio/ambient.mp3  (quando disponível)
```

## Passo 4: Estrutura HTML

Usar `assets/template-section.html` como referência para cada seção.

```text
<body>
  skip-link
  intro-veil                    (z: 9999)
  particles-canvas              (z: 1, fixed, pointer-events: none)
  cursor-container              (z: 9000, fixed, pointer-events: none)
    cursor-dot + cursor-aura + trail-dots
  site-header                   (z: 100, fixed)
    marca + CTA WhatsApp + mute btn + menu btn
  mobile-nav                    (z: 90, hidden)
  main#experience               (z: 10, relative)
    section.act#ato-1           (data-video-scrub, data-pin)
      video#video1              (scrubbed)
      .act__overlay
      .act__content             (hero: title, subtitle, CTA)
    .portal-divider             (data-portal)
    section.act#ato-2           (data-video-scrub, data-pin)
      video#video2
      .act__overlay
      .act__content             (o que é benzeção)
    .portal-divider
    section.act#ato-3           (data-video-scrub, data-pin)
      video#video3
      .act__content             (mestra gi)
    .portal-divider
    section.act#ato-4           (data-video-scrub, data-pin)
      video#video4
      .act__content             (formatos)
    .portal-divider
    section.act#ato-5           (data-video-scrub, data-pin)
      video#video5
      .act__content             (prova)
    section.act#ato-6           (data-video-scrub, data-pin)
      video#video6
      .act__content             (cta final)
  footer
  modal                         (z: 9998, hidden)
  scripts CDN
</body>
```

## Passo 5: Data Attributes (Hooks Mágicos)

### Hooks de Vídeo e Pinning
- `data-video-scrub` — seção com vídeo scrubbed (Apple-style)
- `data-pin` — seção pinada durante scroll

### Hooks de Animação
- `data-reveal="up|left|right|scale"` — tipo de entrada
- `data-split="char|word"` — text split para revelação canalizada
- `data-glow` — texto com glow dourado (quotes espirituais)
- `data-speed="0.3|0.5|0.8|1.2|1.5"` — velocidade parallax
- `data-portal` — divisor com portal mandala

### Hooks de Conversão
- `data-whatsapp-link` — abre WhatsApp
- `data-open-modal` — abre modal
- `data-close-modal` — fecha modal
- `data-next-date` — próxima data disponível
- `data-magnetic` — botão magnético

### Hooks de Dados
- `data-stat-index` — índice no array proofStats
- `data-testimonial-index` — índice no array testimonials

### Exemplo de seção completa

```html
<section class="act" id="ato-1" data-video-scrub data-pin>
  <video id="video1" src="videos/video1.mp4"
    playsinline muted preload="auto" class="act__video"></video>
  <div class="act__overlay"></div>
  <div class="act__content">
    <h2 class="act-title">
      <span class="act-label">Ato I</span>
      <span class="act-name" data-split="char">Benzeção Sagrada do Cantuá</span>
    </h2>
    <p class="subtitle" data-split="word" data-reveal="up">
      Busque superar suas limitações...
    </p>
    <a href="#" data-whatsapp-link data-magnetic class="btn-primary magnetic-btn">
      QUERO BENZER
    </a>
  </div>
</section>

<div class="portal-divider" data-portal>
  <!-- portal-mandala.svg inline -->
</div>
```

## Passo 6: CDN Dependencies

```html
<!-- Fontes Future Medieval -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Cinzel+Decorative:wght@700&family=Cormorant+Garamond:ital,wght@0,400;0,600;0,700;1,400&family=Outfit:wght@300;400;500;600&display=swap" rel="stylesheet">

<!-- Lenis — smooth scroll -->
<script src="https://unpkg.com/lenis@1/dist/lenis.min.js"></script>

<!-- GSAP + ScrollTrigger -->
<script src="https://cdn.jsdelivr.net/npm/gsap@3/dist/gsap.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/gsap@3/dist/ScrollTrigger.min.js"></script>

<!-- App -->
<script src="js/app.js" defer></script>
```

## Regras de Markup

- Cada seção `.act` contém seu próprio `<video>` (não global)
- Vídeos NÃO usam `autoplay` (são controlados via JS)
- Vídeos USAM `playsinline`, `muted`, `preload="auto"`
- Conteúdo em fluxo normal dentro de `.act__content`
- Modal existe no HTML desde o início, oculto
- CTA principal do header = link direto WhatsApp
- `aria-label` em interativos, `aria-expanded` no menu

---
**Navegação:** [← fundacao.md](fundacao.md) | [→ Próximo: estilo.md](estilo.md)
