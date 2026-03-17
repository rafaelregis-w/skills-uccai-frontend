# 02 — Preparacao: Steps 1-4

## Fluxo de Trabalho

**FFmpeg e FFprobe devem estar instalados e no PATH.**

### Passo 1: Analisar os 3 Videos

```bash
# Para cada arquivo de video:
ffprobe -v error -select_streams v:0 \
  -show_entries stream=width,height,duration,r_frame_rate,nb_frames \
  -of csv=p=0 "<CAMINHO_VIDEO_1>"

ffprobe -v error -select_streams v:0 \
  -show_entries stream=width,height,duration,r_frame_rate,nb_frames \
  -of csv=p=0 "<CAMINHO_VIDEO_2>"

ffprobe -v error -select_streams v:0 \
  -show_entries stream=width,height,duration,r_frame_rate,nb_frames \
  -of csv=p=0 "<CAMINHO_VIDEO_3>"
```

Determinar resolucao, duracao, taxa de frames, total de frames por video. Decidir:
- **Contagem alvo de frames**: 150-300 frames TOTAL entre os 3 videos
  - Video curto (<7s): extrair a 10-15fps
  - Video medio (7-15s): extrair a 8-12fps
  - Video longo (15s+): extrair a 5-8fps
- **Resolucao de saida**: manter proporcao, limitar largura em 1920px

### Passo 2: Extrair Frames dos 3 Videos

```bash
mkdir -p frames

# Extrair frames de cada video separadamente
ffmpeg -i "videos/video1.mp4" -vf "fps=<FPS>,scale=<W>:-1" -c:v libwebp -quality 80 "frames/v1_%04d.webp"
ffmpeg -i "videos/video2.mp4" -vf "fps=<FPS>,scale=<W>:-1" -c:v libwebp -quality 80 "frames/v2_%04d.webp"
ffmpeg -i "videos/video3.mp4" -vf "fps=<FPS>,scale=<W>:-1" -c:v libwebp -quality 80 "frames/v3_%04d.webp"

# Renomear para sequencia continua
counter=1
for f in frames/v1_*.webp frames/v2_*.webp frames/v3_*.webp; do
  mv "$f" "frames/frame_$(printf '%04d' $counter).webp"
  counter=$((counter + 1))
done
echo "Total de frames: $(ls frames/frame_*.webp | wc -l)"
```

**IMPORTANTE:** Registrar onde os frames de cada video comecam e terminam — necessario para distribuicao de scroll e cross-fade. Exemplo:
- Video 1: frames 1-75
- Video 2: frames 76-150
- Video 3: frames 151-225

### Passo 3: Scaffold (Estrutura do Projeto)

```
raiz-do-projeto/
  index.html
  css/style.css
  js/app.js
  videos/video1.mp4
  videos/video2.mp4
  videos/video3.mp4
  frames/frame_0001.webp ...
  audio/ambient.mp3          (audio ambiente — tambores + natureza)
  audio/click-bell.mp3       (opcional — som de sino para cliques)
  audio/click-bird.mp3       (opcional — som de passaro para cliques)
  audio/click-wind.mp3       (opcional — som de vento para cliques)
  img/gi-prece.jpg           (foto da Gi em prece — hero)
  img/gi-cocar.jpg           (foto da Gi com cocar — secao sobre)
```

Sem bundler. HTML/CSS/JS puro + bibliotecas via CDN.

### Passo 4: Construir index.html

Estrutura obrigatoria (nesta ordem):

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Benzecao do Cantua — Gi</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;0,500;0,600;0,700;1,300;1,400&family=Outfit:wght@300;400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

<a href="#scroll-container" class="skip-link">Pular para conteudo</a>

<!-- Loader Ritual — faz parte da experiencia, nao so barra de progresso -->
<div id="loader" style="position:fixed;inset:0;z-index:99999;background:var(--earth);display:flex;flex-direction:column;align-items:center;justify-content:center;">
  <canvas id="loader-particles" style="position:absolute;inset:0;"></canvas>
  <div class="loader-brand" id="loader-brand" style="font-family:var(--font-display);font-size:clamp(2rem,6vw,4rem);color:var(--gold-ritual);letter-spacing:0.3em;opacity:0;"></div>
  <div style="margin-top:2rem;position:relative;width:120px;height:2px;background:rgba(212,160,67,0.1);border-radius:1px;overflow:hidden;">
    <div id="loader-bar" style="height:100%;width:0%;background:var(--gold-ritual);border-radius:1px;transition:width 0.3s;"></div>
  </div>
  <div id="loader-percent" style="margin-top:0.8rem;font-family:var(--font-body);font-size:0.7rem;color:var(--gold-light);opacity:0.4;letter-spacing:0.2em;"></div>
</div>

<!-- 2. Cursor customizado — Folha Dourada (Camada 3) -->
<!--    Desativado no mobile via CSS -->
<div id="custom-cursor" style="position:fixed;pointer-events:none;z-index:10000;">
  <svg width="28" height="28" viewBox="0 0 28 28" fill="none">
    <path d="M14 2C14 2 4 10 4 18C4 22 8 26 14 26C20 26 24 22 24 18C24 10 14 2 14 2Z"
          fill="var(--gold-ritual)" opacity="0.85"/>
    <path d="M14 6V22M10 14C12 12 14 10 14 6"
          stroke="var(--white)" stroke-width="0.5" opacity="0.4"/>
  </svg>
</div>
<div id="cursor-glow" style="position:fixed;pointer-events:none;z-index:9999;
     width:200px;height:200px;border-radius:50%;transform:translate(-50%,-50%);
     background:radial-gradient(circle,rgba(212,160,67,0.06),transparent 70%);"></div>

<!-- 3. Particulas — Vaga-lumes Sagrados (Camada 4) -->
<canvas id="particles" style="position:fixed;top:0;left:0;width:100%;height:100%;
       pointer-events:none;z-index:50;"></canvas>

<!-- 4. Header fixo com botao de inscricao e mute -->
<header class="header">
  <div class="logo">Cantua</div>
  <nav>
    <a href="#about">A benzecao</a>
    <a href="#caminho">O caminho</a>
    <button class="btn-inscrever" aria-label="Inscrever-se na benzecao">Inscrever-se</button>
    <button class="btn-mute" aria-label="Alternar som">&#x1F50A;</button>
  </nav>
</header>

<!-- 5. Hero: secao standalone 100vh com foto da Gi em prece -->
<section class="hero-standalone" id="hero">
  <div class="hero-image-wrap" id="hero-parallax">
    <img src="img/gi-prece.jpg" alt="Gi em prece" class="hero-image" loading="eager">
  </div>
  <div class="hero-content">
    <span class="section-label">Benzecao do Cantua</span>
    <h1 class="hero-heading">
      <span class="hero-word">Benzecao</span>
      <span class="hero-word">do</span>
      <span class="hero-word">Cantua</span>
    </h1>
    <p class="hero-tagline">Uma jornada de fe, natureza e acolhimento</p>
    <div class="scroll-indicator">
      <span>Explore o jardim</span>
      <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
        <path d="M12 4v16m0 0l-6-6m6 6l6-6" stroke="var(--gold-ritual)" stroke-width="2"/>
      </svg>
    </div>
  </div>
</section>

<!-- 6. Canvas: onde os frames dos 3 videos sao renderizados -->
<div class="canvas-wrap" id="canvas-wrap">
  <canvas id="canvas"></canvas>
</div>

<!-- 7. Overlay escuro para secao de estatisticas -->
<div id="dark-overlay"></div>

<!-- 8. Marquee: texto gigante deslizando com o scroll -->
<div class="marquee-wrap" data-scroll-speed="-25">
  <div class="marquee-track">
    <div class="marquee-text">
      <span class="ghost-green">A</span>
      <span> NATUREZA </span>
      <span class="ghost-gold">CURA</span>
      <span> O QUE </span>
      <span class="ghost-green">A MENTE</span>
      <span> NAO </span>
      <span class="ghost-gold">ALCANCA</span>
      <span> &mdash; </span>
      <span class="ghost-gold">A</span>
      <span> NATUREZA </span>
      <span class="ghost-green">CURA</span>
      <span> O QUE </span>
      <span class="ghost-gold">A MENTE</span>
      <span> NAO </span>
      <span class="ghost-green">ALCANCA</span>
      <span> &mdash; </span>
      <span class="ghost-gold">A</span>
      <span> NATUREZA </span>
      <span class="ghost-gold">CURA</span>
      <span> O QUE </span>
      <span class="ghost-green">A MENTE</span>
      <span> NAO </span>
      <span class="ghost-gold">ALCANCA</span>
    </div>
  </div>
</div>

<!-- 9. Container de scroll: 900vh para 8 secoes -->
<div id="scroll-container">

  <!-- Secao Sobre — fundo branco, foto da Gi com cocar -->
  <section class="scroll-section section-content section-about align-left"
           id="about"
           data-enter="8" data-leave="22" data-animation="slide-left"
           style="background: var(--white);">
    <div class="section-inner">
      <span class="section-label">001 / A Benzecao</span>
      <h2 class="section-heading">Gi, benzedeira do Cantua</h2>
      <p class="section-body">
        Ha 7 anos, Gi encontrou na benzecao ancestral um caminho de cura
        que conecta corpo, mente e espirito atraves da natureza.
        No Cantua, cada ritual e uma ponte entre o sagrado e o cotidiano.
      </p>
      <div class="gi-photo-about">
        <img src="img/gi-cocar.jpg" alt="Gi com cocar no Cantua" loading="lazy">
      </div>
    </div>
  </section>

  <!-- Chamado Dourado — degrade terra/dourado -->
  <section class="scroll-section section-content section-fire align-right"
           data-enter="22" data-leave="34" data-animation="clip-reveal"
           style="background: linear-gradient(135deg, #2C1E14, #8B6914, #D4A043);">
    <div class="section-inner">
      <span class="section-label" style="color: var(--gold-mist);">002 / O Fogo</span>
      <h2 class="section-heading" style="color: var(--white);">O fogo que purifica</h2>
      <p class="section-body" style="color: var(--gold-mist);">
        A defumacao abre caminhos. O fogo transforma.
        Cada chama carrega a intencao de renovacao.
      </p>
    </div>
  </section>

  <!-- Features — 4 cards sobre fundo verde escuro -->
  <section class="scroll-section section-features"
           id="caminho"
           data-enter="36" data-leave="52" data-animation="stagger-up"
           style="background: linear-gradient(180deg, #1B3D2F, #2A5E42);">
    <div class="features-grid">
      <div class="feature-card feature-green">
        <div class="feature-icon" data-shape="leaf"></div>
        <h3>Abertura</h3>
        <p>Roda de acolhimento com ervas sagradas e defumacao</p>
      </div>
      <div class="feature-card feature-gold">
        <div class="feature-icon" data-shape="drop"></div>
        <h3>Banho de ervas</h3>
        <p>Purificacao com ervas colhidas no Cantua</p>
      </div>
      <div class="feature-card feature-gold">
        <div class="feature-icon" data-shape="hands"></div>
        <h3>Benzecao</h3>
        <p>Ritual ancestral de cura com rezas e imposicao de maos</p>
      </div>
      <div class="feature-card feature-green-leaf">
        <div class="feature-icon" data-shape="circle"></div>
        <h3>Fechamento</h3>
        <p>Meditacao guiada e conexao com a natureza</p>
      </div>
    </div>
  </section>

  <!-- Depoimento — degrade verde -->
  <section class="scroll-section section-content section-testimonial align-right"
           data-enter="54" data-leave="66" data-animation="blur-in"
           style="background: linear-gradient(180deg, #1B3D2F, #2A5E42, #3A6B55);">
    <div class="section-inner">
      <span class="section-label" style="color: var(--green-mist);">005 / Depoimento</span>
      <blockquote class="section-heading" style="color: var(--white);">
        &ldquo;Sai de la sentindo que voltei a respirar.&rdquo;
      </blockquote>
      <p class="section-body" style="color: var(--green-mist);">
        — Participante, novembro 2025
      </p>
    </div>
  </section>

  <!-- Estatisticas — fundo terra escuro -->
  <section class="scroll-section section-stats"
           data-enter="68" data-leave="80" data-animation="stagger-up"
           style="background: linear-gradient(180deg, #2C1E14, #1a1510);">
    <div class="stats-grid">
      <div class="stat">
        <span class="stat-number stat-color-green" data-value="340" data-decimals="0">0</span>
        <span class="stat-suffix">+</span>
        <span class="stat-label">vidas tocadas</span>
      </div>
      <div class="stat">
        <span class="stat-number stat-color-gold" data-value="12" data-decimals="0">0</span>
        <span class="stat-suffix"></span>
        <span class="stat-label">rituais por mes</span>
      </div>
      <div class="stat">
        <span class="stat-number stat-color-gold" data-value="7" data-decimals="0">0</span>
        <span class="stat-suffix"></span>
        <span class="stat-label">anos de pratica</span>
      </div>
      <div class="stat">
        <span class="stat-number stat-color-green-leaf" data-value="98" data-decimals="0">0</span>
        <span class="stat-suffix">%</span>
        <span class="stat-label">voltam</span>
      </div>
    </div>
  </section>

  <!-- CTA — persiste no final, fundo verde -->
  <section class="scroll-section section-cta"
           data-enter="82" data-leave="100" data-animation="scale-up"
           data-persist="true"
           style="background: linear-gradient(180deg, #2A5E42, #1B3D2F);">
    <div class="section-inner cta-inner">
      <span class="section-label" style="color: var(--gold-light);">O Chamado</span>
      <h2 class="section-heading" style="color: var(--white);">
        O jardim esta aberto.<br>Voce e bem-vinda.
      </h2>
      <p class="section-body" style="color: var(--green-soft);">
        Venha viver a experiencia da benzecao ancestral no coracao do Cantua.
      </p>
      <button class="cta-button btn-inscrever-cta">Quero receber a benzecao</button>
    </div>
  </section>

</div>

<!-- 10. Footer -->
<footer class="site-footer" style="background: linear-gradient(180deg, #2A5E42, #1B3D2F);">
  <div class="footer-content">
    <div class="footer-logo">Cantua</div>
    <p class="footer-text">Benzecao do Cantua &mdash; Cura, fe e natureza</p>
    <p class="footer-copy">&copy; 2026 Cantua. Todos os direitos reservados.</p>
  </div>
</footer>

<!-- 11. Modal de Inscricao -->
<div class="modal-overlay" id="modal-overlay">
  <div class="modal" id="modal-inscricao" role="dialog" aria-modal="true" aria-labelledby="modal-title">
    <button class="modal-close" aria-label="Fechar formulario">&times;</button>
    <h2 class="modal-title" id="modal-title">Inscreva-se na Benzecao</h2>
    <p class="modal-subtitle">Preencha seus dados e entraremos em contato</p>
    <form class="modal-form" id="form-inscricao">
      <div class="form-group">
        <label for="nome">Nome completo</label>
        <input type="text" id="nome" name="nome" required placeholder="Seu nome">
      </div>
      <div class="form-group">
        <label for="email">E-mail</label>
        <input type="email" id="email" name="email" required placeholder="seu@email.com">
      </div>
      <div class="form-group">
        <label for="whatsapp">WhatsApp</label>
        <input type="tel" id="whatsapp" name="whatsapp" required
               placeholder="(00) 00000-0000"
               pattern="\(\d{2}\)\s?\d{4,5}-\d{4}">
      </div>
      <div class="form-group">
        <label for="motivacao">O que te trouxe ate aqui?</label>
        <textarea id="motivacao" name="motivacao" rows="3"
                  placeholder="Conte um pouco sobre voce..."></textarea>
      </div>
      <button type="submit" class="cta-button cta-submit">Quero receber a benzecao</button>
    </form>
  </div>
</div>

<!-- Scripts CDN (nesta ordem) -->
<script src="https://cdn.jsdelivr.net/npm/lenis@1/dist/lenis.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/gsap@3/dist/gsap.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/gsap@3/dist/ScrollTrigger.min.js"></script>
<script src="js/app.js"></script>

</body>
</html>
```
