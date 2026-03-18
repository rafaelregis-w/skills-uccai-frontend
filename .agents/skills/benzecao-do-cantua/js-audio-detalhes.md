# Áudio, Modal, Polish e Verificação

## Sistema de Áudio — Jardim Sonoro (2 camadas)

O áudio tem 2 camadas independentes que criam a sensação de jardim vivo:

- **Camada 1 — Ambient:** `ambient.mp3` em loop, opt-in via botão "Som"
- **Camada 2 — Cliques Sagrados:** `click-bell.mp3`, `click-bird.mp3`,
  `click-wind.mp3` tocam aleatoriamente quando o visitante planta uma
  semente de luz (clique no site)

Nunca autoplay. AudioContext criado no primeiro gesto do usuário.

### Assets de áudio

| Arquivo | Tipo | Uso |
|---------|------|-----|
| `audio/ambient.mp3` | Trilha (238KB) | Loop de fundo: tambores + natureza |
| `audio/click-bell.mp3` | SFX (5.7KB) | Sino sagrado — clique aleatório |
| `audio/click-bird.mp3` | SFX (4KB) | Pássaro — clique aleatório |
| `audio/click-wind.mp3` | SFX (8.9KB) | Vento — clique aleatório |

### Código completo

```js
// ===== JARDIM SONORO — 2 Camadas =====

let audioCtx = null;
let ambientGain = null;
let ambientSource = null;
let ambientBuffer = null;
let clickBuffers = [];
let clickGain = null;
let isAmbientPlaying = false;
let audioReady = false;

async function prepareAudio() {
  if (audioCtx) return;
  audioCtx = new (window.AudioContext || window.webkitAudioContext)();

  ambientGain = audioCtx.createGain();
  ambientGain.gain.value = 0;
  ambientGain.connect(audioCtx.destination);

  clickGain = audioCtx.createGain();
  clickGain.gain.value = 0.15;
  clickGain.connect(audioCtx.destination);

  try {
    const [ambient, bell, bird, wind] = await Promise.all([
      fetchAudio('audio/ambient.mp3'),
      fetchAudio('audio/click-bell.mp3'),
      fetchAudio('audio/click-bird.mp3'),
      fetchAudio('audio/click-wind.mp3')
    ]);
    ambientBuffer = ambient;
    clickBuffers = [bell, bird, wind];
    audioReady = true;
  } catch (e) {
    console.warn('Áudio não disponível:', e);
  }
}

async function fetchAudio(url) {
  const response = await fetch(url);
  const arrayBuffer = await response.arrayBuffer();
  return audioCtx.decodeAudioData(arrayBuffer);
}

// Camada 1: Ambient toggle (opt-in via botão "Som")
function toggleAmbient() {
  if (!audioReady || !ambientBuffer) return;

  if (isAmbientPlaying) {
    ambientGain.gain.linearRampToValueAtTime(0, audioCtx.currentTime + 1);
    const src = ambientSource;
    setTimeout(() => { try { src.stop(); } catch(e) {} }, 1100);
    isAmbientPlaying = false;
  } else {
    ambientSource = audioCtx.createBufferSource();
    ambientSource.buffer = ambientBuffer;
    ambientSource.loop = true;
    ambientSource.connect(ambientGain);
    ambientSource.start();
    ambientGain.gain.setValueAtTime(0, audioCtx.currentTime);
    ambientGain.gain.linearRampToValueAtTime(0.3, audioCtx.currentTime + 2);
    isAmbientPlaying = true;
  }
}

// Camada 2: Som sagrado aleatório (sino, pássaro ou vento)
// Chamada por initSeedClick() em js-interacoes.md
function playClickSound() {
  if (!audioReady || clickBuffers.length === 0) return;
  const buffer = clickBuffers[Math.floor(Math.random() * clickBuffers.length)];
  const source = audioCtx.createBufferSource();
  source.buffer = buffer;
  source.connect(clickGain);
  source.start();
}

function initAudio() {
  const toggleBtns = document.querySelectorAll('[data-audio-toggle]');

  // Preparar AudioContext no primeiro gesto
  const firstGesture = async () => {
    await prepareAudio();
    document.removeEventListener('click', firstGesture);
    document.removeEventListener('scroll', firstGesture);
  };
  document.addEventListener('click', firstGesture);
  document.addEventListener('scroll', firstGesture, { once: true });

  // Toggle ambient
  toggleBtns.forEach(btn => {
    btn.addEventListener('click', async () => {
      await prepareAudio();
      toggleAmbient();
      toggleBtns.forEach(b => {
        b.classList.toggle('is-playing', isAmbientPlaying);
        b.setAttribute('aria-pressed', String(isAmbientPlaying));
        b.setAttribute('aria-label',
          isAmbientPlaying ? 'Desativar som' : 'Ativar som ambiente');
      });
    });
  });
}
```

### Por que Web Audio API e não `<audio>`?

- `linearRampToValueAtTime` faz fades nativos sem timer/RAF
- GainNodes separados para ambient e cliques (volumes independentes)
- Buffers pré-carregados = zero latência nos cliques sagrados
- BufferSource one-shot = auto-destroi após terminar (sem memory leak)

## Sistema Modal

O modal é fluxo secundário de conversão: coleta dados → monta mensagem
→ abre WhatsApp. Ele já existe no HTML, oculto.

```js
function initModal() {
  const modal = document.querySelector('#modal');
  const backdrop = modal?.querySelector('.modal__backdrop');
  const form = modal?.querySelector('form');
  const closeBtn = modal?.querySelector('[data-close-modal]');
  if (!modal) return;

  // Abrir
  document.querySelectorAll('[data-open-modal]').forEach(trigger => {
    trigger.addEventListener('click', (e) => {
      e.preventDefault();
      modal.hidden = false;
      modal.setAttribute('aria-hidden', 'false');
      lockScroll(); // Lenis stop + body overflow hidden
      // Focus trap: focar no primeiro input
      requestAnimationFrame(() => {
        modal.querySelector('input, textarea')?.focus();
      });
      // Animação de entrada
      gsap.fromTo(modal, { opacity: 0 }, { opacity: 1, duration: 0.4 });
      gsap.fromTo('.modal-card', { y: 30, scale: 0.95 },
        { y: 0, scale: 1, duration: 0.5, ease: 'back.out(1.4)' });
    });
  });

  // Fechar
  function closeModal() {
    gsap.to(modal, {
      opacity: 0, duration: 0.3,
      onComplete: () => {
        modal.hidden = true;
        modal.setAttribute('aria-hidden', 'true');
        unlockScroll();
      }
    });
  }

  closeBtn?.addEventListener('click', closeModal);
  backdrop?.addEventListener('click', closeModal);
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' && !modal.hidden) closeModal();
  });

  // Focus trap
  modal.addEventListener('keydown', (e) => {
    if (e.key !== 'Tab') return;
    const focusable = modal.querySelectorAll(
      'input, textarea, select, button, a[href], [tabindex]:not([tabindex="-1"])'
    );
    const first = focusable[0];
    const last = focusable[focusable.length - 1];

    if (e.shiftKey && document.activeElement === first) {
      e.preventDefault();
      last.focus();
    } else if (!e.shiftKey && document.activeElement === last) {
      e.preventDefault();
      first.focus();
    }
  });

  // Submit → WhatsApp
  form?.addEventListener('submit', (e) => {
    e.preventDefault();
    const formData = new FormData(form);
    const nome = formData.get('nome') || '';
    const whatsapp = formData.get('whatsapp') || '';
    const motivo = formData.get('motivo') || '';

    openWhatsApp({ nome, whatsapp, motivo });
    closeModal();
  });
}
```

## WhatsApp URL Builder

```js
function openWhatsApp(formData = null) {
  let msg;
  if (formData && formData.nome) {
    msg = `Olá, sou ${formData.nome}`;
    if (formData.motivo) msg += `. Motivo: ${formData.motivo}`;
    if (formData.whatsapp) msg += `. Meu WhatsApp: ${formData.whatsapp}`;
  } else {
    msg = SITE_CONFIG.whatsappMessage;
  }

  const url = `https://wa.me/${SITE_CONFIG.whatsappNumber}?text=${encodeURIComponent(msg)}`;
  window.open(url, '_blank', 'noopener');
}

// Links diretos de WhatsApp
document.querySelectorAll('[data-whatsapp-link]').forEach(el => {
  el.addEventListener('click', (e) => {
    e.preventDefault();
    openWhatsApp();
  });
});
```

## Intro Veil

Implementação em `js-core.md` (função `initIntro`). Resumo:
- Some quando video1 carrega (`loadeddata`), ou `window.load`, ou timeout 4s
- Fade out via GSAP → remove do DOM → `ScrollTrigger.refresh()`

## Checklist de Qualidade

Antes de considerar o site pronto, verificar:

### Performance
- [ ] Hero renderiza em < 3s em conexão 4G
- [ ] Scroll mantém 60fps em Android mid-tier (testar com DevTools → Performance)
- [ ] Lighthouse Performance score > 70 (mobile)
- [ ] Nenhum layout shift visível (CLS < 0.1)

### Funcionalidade
- [ ] Todos os CTAs "QUERO BENZER" abrem WhatsApp corretamente
- [ ] Modal abre, fecha (X, backdrop, Escape), e submete para WhatsApp
- [ ] Menu mobile abre/fecha, body lock funciona, CTA visível
- [ ] Vídeos reproduzem em iOS Safari (testar `playsinline`, `muted`)
- [ ] Vídeos reproduzem em Chrome Android
- [ ] Crossfade dos vídeos acontece suavemente durante scroll
- [ ] Contadores animam de 0 ao entrar no viewport
- [ ] Text split revela caracteres/palavras progressivamente
- [ ] Portais de energia desenham a linha dourada
- [ ] Áudio toggle funciona (play/pause com fade)

### Interações (desktop)
- [ ] Cursor dourado segue o mouse com trail
- [ ] Aura expande no hover de CTAs
- [ ] Partículas flutuam como vaga-lumes
- [ ] Cards 3D inclinam no hover com retorno elástico
- [ ] Botão magnético puxa suavemente na direção do cursor
- [ ] Clique fora de elementos interativos planta semente de luz

### Acessibilidade
- [ ] `prefers-reduced-motion`: animações desativadas, conteúdo acessível
- [ ] Focus trap funcional no modal
- [ ] `aria-expanded` no menu mobile
- [ ] Skip-link funcional
- [ ] Contraste suficiente texto/fundo (WCAG AA mínimo)

### Mobile
- [ ] Header mostra CTA WhatsApp + menu hamburger
- [ ] Sem cursor custom, sem trail
- [ ] 6 partículas (tier low) — ver tabela em `js-interacoes.md`
- [ ] Pins simplificados (sem jank)
- [ ] Touch targets ≥ 44px

## Debug GSAP

Para desenvolvimento, ativar markers visuais:

```js
// Mostra start/end de cada ScrollTrigger
ScrollTrigger.defaults({ markers: true });
```

### Problemas Comuns

| Problema | Causa provável | Solução |
|----------|----------------|---------|
| Pin "pula" no início | Falta `anticipatePin: 1` | Adicionar ao ScrollTrigger |
| Scroll dessincronizado | Lenis e GSAP não conectados | Verificar `lenis.on('scroll', ScrollTrigger.update)` |
| Elementos não animam | ScrollTrigger criado antes do DOM | Mover init para `DOMContentLoaded` |
| Valores de scrub errados | `end` calculado errado | Usar `markers: true` para visualizar |
| Videos não dão play | Falta `muted` + `playsinline` | Ambos são obrigatórios para autoplay |
| Contadores NaN | `data-stat-index` não bate com config | Verificar índice no array `proofStats` |
| Modal não fecha Escape | Listener no document, não no modal | Mover para `document.addEventListener` |
| Menu + modal em conflito | Body lock compartilhado | Usar funções centralizadas `lockScroll/unlockScroll` |

## Protocolo de Auto-melhoria

Quando o modelo (Claude) encontrar uma situação não coberta por esta skill:

1. **Resolver** usando o padrão mais próximo como base
2. **Comentar** a decisão no código:
   ```js
   // [SKILL-GAP] Não havia instrução para X.
   // Decisão: usar Y porque Z. Sugerir update em js-interacoes.md.
   ```
3. **Informar** o usuário: "Essa situação não estava na skill. Implementei [X]
   usando [Y]. Sugiro adicionar isso ao arquivo [Z]."
4. **Atualizar a skill** se o usuário aprovar — antes de considerar a tarefa concluída

Correções que ficam só no código se perdem na próxima conversa.
Correções que ficam só na memória não ensinam o próximo agente.
A skill é a fonte de verdade viva.

## Scripts de Validação

Antes de considerar o site pronto, rodar da raiz do projeto:

```bash
bash .agents/skills/benzecao-do-cantua/scripts/validate-colors.sh
bash .agents/skills/benzecao-do-cantua/scripts/check-assets.sh
bash .agents/skills/benzecao-do-cantua/scripts/count-lines.sh
```

Checklist visual completa: `references/quality-checklist.md`

---
**Navegação:** [← js-interacoes.md](js-interacoes.md) | [→ Voltar: SKILL.md](SKILL.md)
