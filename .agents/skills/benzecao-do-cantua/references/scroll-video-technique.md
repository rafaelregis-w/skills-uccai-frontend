# Técnica Apple — Scrubbed Video Playback

O efeito "câmera se movendo" da Apple é criado sincronizando `video.currentTime`
com a posição do scroll. O vídeo NÃO dá play — avança frame a frame conforme
o usuário scrolla.

## Como Funciona

```
Scroll Progress:  0%────────────50%───────────100%
Video Time:       0s─────────2.5s───────────5s
Visual:           [frame1]──[frame125]──[frame250]
```

O browser seek no vídeo para o frame correspondente ao progresso do scroll.
Scrollar para cima = vídeo retrocede. Scrollar para baixo = vídeo avança.

## Setup HTML

```html
<section class="act" data-video-scrub>
  <video
    id="video1"
    src="videos/video1.mp4"
    playsinline
    muted
    preload="auto"
    style="position:absolute; inset:0; width:100%; height:100%; object-fit:cover;"
  ></video>
  <div class="act__content">
    <!-- conteúdo sobre o vídeo -->
  </div>
</section>
```

**Atributos obrigatórios:**
- `playsinline` — iOS não abre fullscreen
- `muted` — necessário para autoplay/seek funcionar
- `preload="auto"` — browser carrega o vídeo inteiro (necessário para seek)
- **NÃO** usar `autoplay` — o vídeo será controlado via JS

## Implementação com GSAP ScrollTrigger

```js
function initScrubVideos() {
  document.querySelectorAll('[data-video-scrub]').forEach(section => {
    const video = section.querySelector('video');
    if (!video) return;

    // Pausar imediatamente (não autoplay)
    video.pause();

    // Garantir que o vídeo está carregado antes de criar ScrollTrigger
    const setup = () => {
      if (!video.duration || isNaN(video.duration)) return;

      ScrollTrigger.create({
        trigger: section,
        start: 'top top',
        end: '+=200%',       // pin por 200vh (mais scroll = mais frames por px)
        pin: true,
        scrub: 0.5,          // 0.5s de lag (mais suave que 1.2 para vídeo)
        anticipatePin: 1,
        onUpdate: (self) => {
          // Mapear progresso do scroll para currentTime do vídeo
          const time = self.progress * video.duration;
          // Só fazer seek se mudou significativamente (evita micro-seeks)
          if (Math.abs(video.currentTime - time) > 0.03) {
            video.currentTime = time;
          }
        }
      });
    };

    // Esperar vídeo carregar metadata
    if (video.readyState >= 1) {
      setup();
    } else {
      video.addEventListener('loadedmetadata', setup, { once: true });
    }
  });
}
```

## Performance

### Pre-buffer frames
O browser precisa ter os frames disponíveis para seek funcionar.
`preload="auto"` pede ao browser para baixar o vídeo inteiro.

### requestVideoFrameCallback (se disponível)
API mais precisa para saber quando o frame renderizou:

```js
if ('requestVideoFrameCallback' in HTMLVideoElement.prototype) {
  video.requestVideoFrameCallback(function onFrame(now, metadata) {
    // Frame renderizado — pode sincronizar UI
    video.requestVideoFrameCallback(onFrame);
  });
}
```

### Encoding otimizado
- **H.264 Baseline profile** — decode mais rápido, melhor seek
- **GOP curto** (Group of Pictures) — mais keyframes = seek mais rápido
  ```bash
  ffmpeg -i input.mp4 -c:v libx264 -profile:v baseline \
    -g 15 -keyint_min 15 -sc_threshold 0 \
    -movflags +faststart -an output.mp4
  ```
  `-g 15` = keyframe a cada 15 frames (0.5s a 30fps)

### Duração ideal dos vídeos
- **3-5s** por vídeo = mais frames por scroll pixel = scrub mais suave
- **5-8s** = menos frames por pixel mas mais conteúdo visual
- **Pin de 200vh** com vídeo de 5s = ~10 frames por viewport de scroll

## 6 Vídeos — 1 por Seção

```js
// Inicializar todos os 6 vídeos
const acts = document.querySelectorAll('.act[data-video-scrub]');
acts.forEach((act, index) => {
  const video = act.querySelector('video');
  video.pause();

  // Pre-load: forçar o browser a baixar
  video.load();
});
```

### Transição entre vídeos adjacentes
Quando o usuário sai de uma seção pinada e entra na próxima, os vídeos
trocam. O pin do GSAP já gerencia isso — cada seção entra quando a anterior
"despixa".

Para crossfade suave entre seções adjacentes, adicionar overlap:

```js
// Fade out o vídeo anterior conforme próxima seção se aproxima
ScrollTrigger.create({
  trigger: nextSection,
  start: 'top bottom',  // quando próxima seção chega ao bottom da viewport
  end: 'top top',        // até ela chegar ao top
  scrub: true,
  onUpdate: (self) => {
    // Fade out vídeo anterior
    prevVideo.style.opacity = 1 - self.progress;
  }
});
```

## Fallback (vídeo não carrega)

Se o vídeo não carregar, degradar para gradiente da paleta (nunca imagem estática):

```js
video.addEventListener('error', () => {
  // Esconder vídeo, mostrar gradiente da paleta como fallback
  video.style.display = 'none';
  section.style.background = 'linear-gradient(135deg, var(--forest-950), var(--forest-800))';
});
```

## Reduced Motion

Se `prefers-reduced-motion: reduce`, não fazer scrub. Mostrar primeiro
frame estático:

```js
if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
  video.currentTime = 0;
  video.pause();
  // Não criar ScrollTrigger — conteúdo scrolla normalmente sobre vídeo parado
  return;
}
```

## Mobile Considerations

- Scrubbed video funciona em mobile mas consome mais bateria
- Se tier === 'low', mostrar vídeo parado no frame 0 (`video.currentTime = 0`)
- Touch scroll no mobile pode ser menos suave que mousewheel
- `scrub: 0.3` no mobile (mais responsivo que 0.5)
