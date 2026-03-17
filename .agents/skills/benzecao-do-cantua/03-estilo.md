# 03 — Estilo: Step 5 CSS

### Passo 5: Construir css/style.css

```css
/* === BENZECAO DO CANTUA — JARDIM SAGRADO DIGITAL === */
/* --- Variaveis de cor (chakras) --- */
:root {
  --green-deep: #1B3D2F;
  --green-forest: #2A5E42;
  --green-cantua: #3A6B55;
  --green-leaf: #5A9E78;
  --green-soft: #8BC4A0;
  --green-mist: #E8F5EE;
  --gold-deep: #8B6914;
  --gold-ritual: #D4A043;
  --gold-light: #E8C87A;
  --gold-mist: #FBF3E0;
  --white: #FDFCFA;
  --white-warm: #F7F4EF;
  --earth: #2C1E14;
  --earth-light: #5C4333;
  --font-display: 'Cormorant Garamond', serif;
  --font-body: 'Outfit', sans-serif;
}
/* --- Reset e base --- */
*, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }
html { font-size: 16px; }
body { font-family: var(--font-body); color: var(--earth); background: var(--green-deep); overflow-x: hidden; }
/* --- Cursor customizado (desktop apenas) --- */
@media (min-width: 769px) {
  body { cursor: none; }
}
@media (max-width: 768px) {
  #custom-cursor, #cursor-glow { display: none !important; }
  body { cursor: auto; }
}
/* --- Loader Ritual --- */
#loader {
  position: fixed; inset: 0; z-index: 99999;
  display: flex; flex-direction: column;
  align-items: center; justify-content: center;
  background: var(--green-deep);
  transition: opacity 0.8s ease-out;
}
#loader.loaded {
  opacity: 0;
  pointer-events: none;
}
.loader-brand {
  font-family: var(--font-display);
  font-size: 3rem; color: var(--gold-ritual);
  letter-spacing: 0.15em; margin-bottom: 2rem;
  text-transform: uppercase;
}
.loader-brand span {
  display: inline-block;
  opacity: 0;
  transform: translateY(20px);
}
#loader-bar {
  width: 200px; height: 2px;
  background: rgba(212,160,67,0.15); border-radius: 1px;
}
#loader-fill {
  height: 100%; width: 0%;
  background: var(--gold-ritual); border-radius: 1px;
  transition: width 0.1s ease;
}
#loader-percent {
  font-family: var(--font-body);
  color: var(--gold-light); margin-top: 1rem;
  font-size: 0.85rem; letter-spacing: 0.1em;
}
/* --- Header --- */
.header {
  position: fixed; top: 0; left: 0; width: 100%; z-index: 1000;
  display: flex; align-items: center; justify-content: space-between;
  padding: 1.2rem 3vw;
  background: linear-gradient(180deg, rgba(27,61,47,0.9), transparent);
}
.logo {
  font-family: var(--font-display);
  font-size: 1.5rem; color: var(--gold-ritual);
  letter-spacing: 0.1em; font-weight: 500;
}
.header nav { display: flex; align-items: center; gap: 1.5rem; }
.header nav a {
  font-family: var(--font-body); font-size: 0.85rem;
  color: var(--green-soft); text-decoration: none;
  letter-spacing: 0.05em; transition: color 0.3s;
}
.header nav a:hover { color: var(--gold-ritual); }
.btn-inscrever {
  font-family: var(--font-body); font-size: 0.85rem;
  padding: 0.5rem 1.2rem; border: 1px solid var(--gold-ritual);
  background: transparent; color: var(--gold-ritual);
  border-radius: 4px; cursor: pointer; letter-spacing: 0.05em;
  transition: background 0.3s, color 0.3s;
}
.btn-inscrever:hover { background: var(--gold-ritual); color: var(--green-deep); }
.btn-mute {
  background: none; border: none; font-size: 1.2rem;
  cursor: pointer; padding: 0.3rem;
}
/* --- Hero --- */
.hero-standalone {
  position: relative; width: 100%; height: 100vh;
  display: flex; align-items: center; justify-content: center;
  background: linear-gradient(170deg, #1B3D2F, #2A5E42, #3A6B55, #5A9E78);
  z-index: 100; overflow: hidden;
}
.hero-bg-image {
  position: absolute; inset: 0;
  background-size: cover; background-position: center;
  opacity: 0.3; z-index: 1;
}
.hero-content {
  position: relative; z-index: 2; text-align: center;
  padding: 0 5vw;
}
.hero-heading {
  font-family: var(--font-display);
  font-size: clamp(3rem, 12vw, 12rem);
  color: var(--white); line-height: 0.95;
  font-weight: 300; margin-bottom: 1.5rem;
}
.hero-heading span { display: inline-block; }
.hero-image-wrap {
  position: absolute;
  inset: 0;
  overflow: hidden;
}
.hero-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
  will-change: transform;
}
.hero-word {
  display: inline-block;
  opacity: 0;
  transform: translateY(30px);
}
/* Skip link for accessibility */
.skip-link {
  position: absolute;
  top: -100%;
  left: 50%;
  transform: translateX(-50%);
  background: var(--gold-ritual);
  color: var(--earth);
  padding: 0.5rem 1rem;
  z-index: 100000;
  border-radius: 0 0 4px 4px;
}
.skip-link:focus {
  top: 0;
}
.hero-tagline {
  font-family: var(--font-body);
  font-size: clamp(0.9rem, 1.5vw, 1.1rem);
  color: var(--green-soft); letter-spacing: 0.1em;
}
.scroll-indicator {
  position: absolute; bottom: 3rem; left: 50%;
  transform: translateX(-50%); text-align: center;
  color: var(--gold-light); font-size: 0.75rem;
  letter-spacing: 0.15em;
}
.scroll-indicator svg { margin-top: 0.5rem; animation: float 2s ease-in-out infinite; }
@keyframes float { 0%,100% { transform: translateY(0); } 50% { transform: translateY(8px); } }

/* === Breathing — o site e vivo === */
@keyframes breathe {
  0%, 100% { transform: scale(1); opacity: 0.06; }
  50% { transform: scale(1.05); opacity: 0.09; }
}
@keyframes pulse-glow {
  0%, 100% { box-shadow: 0 0 20px rgba(212,160,67,0.05); }
  50% { box-shadow: 0 0 40px rgba(212,160,67,0.12); }
}
@keyframes drift {
  0%, 100% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
}
#cursor-glow {
  animation: breathe 4s ease-in-out infinite;
}
.section-dark-bg {
  background-size: 200% 200%;
  animation: drift 20s ease-in-out infinite;
}

/* --- Canvas --- */
.canvas-wrap {
  position: fixed; inset: 0; z-index: 10;
  clip-path: circle(0% at 50% 50%);
}
#canvas { width: 100%; height: 100%; display: block; }
/* --- Overlay escuro --- */
#dark-overlay {
  position: fixed; inset: 0; z-index: 40;
  background: var(--earth); opacity: 0;
  pointer-events: none; transition: opacity 0.1s;
}
/* --- Marquee --- */
.marquee-wrap {
  position: fixed; top: 50%; left: 0; width: 100%;
  transform: translateY(-50%); z-index: 45;
  pointer-events: none; overflow: hidden;
  opacity: 0;
}
.marquee-track { display: flex; white-space: nowrap; }
.marquee-text {
  font-family: var(--font-display);
  font-size: clamp(4rem, 10vw, 10rem);
  color: var(--white); font-weight: 300;
  letter-spacing: 0.02em; opacity: 0.12;
  white-space: nowrap;
}
/* Palavras fantasma — aparecoes suaves de cor */
.ghost-green { color: var(--green-soft); opacity: 0.08; }
.ghost-gold { color: var(--gold-light); opacity: 0.06; }
.ghost-green { color: var(--green-soft); opacity: 0.06; }
/* --- Container de scroll --- */
#scroll-container { position: relative; height: 900vh; }
/* --- Secoes de scroll --- */
.scroll-section {
  position: absolute; width: 100%;
  display: flex; align-items: center;
  min-height: 100vh; opacity: 0;
  z-index: 60;
}

/* Zonas de texto alinhadas nas laterais */
.align-left { padding-left: 5vw; padding-right: 55vw; }
.align-right { padding-left: 55vw; padding-right: 5vw; }
.align-left .section-inner,
.align-right .section-inner { max-width: 40vw; }
/* --- Tipografia das secoes --- */
.section-label {
  font-family: var(--font-body);
  font-size: 0.75rem; letter-spacing: 0.15em;
  text-transform: uppercase; color: var(--gold-ritual);
  display: block; margin-bottom: 1rem;
}
.section-heading {
  font-family: var(--font-display);
  font-size: clamp(2rem, 4vw, 4rem);
  line-height: 1.1; font-weight: 400;
  color: var(--earth); margin-bottom: 1rem;
}
.section-body {
  font-family: var(--font-body);
  font-size: clamp(0.9rem, 1.1vw, 1rem);
  line-height: 1.7; color: var(--earth-light);
}

/* Secoes com fundo escuro — texto claro */
.section-fire .section-heading,
.section-cta .section-heading { color: var(--white); }
.section-fire .section-body { color: var(--gold-mist); }
/* --- Foto da Gi na secao sobre --- */
.gi-photo-about {
  margin-top: 2rem; border-radius: 8px; overflow: hidden;
}
.gi-photo-about img {
  width: 100%; height: auto; display: block;
  border-radius: 8px;
}
/* --- Feature Cards --- */
.section-features {
  padding: 0 5vw; justify-content: center;
}
.features-grid {
  display: grid; grid-template-columns: repeat(2, 1fr);
  gap: 2rem; max-width: 800px; width: 100%;
}
.feature-card {
  padding: 2rem; border-radius: 8px;
  background: rgba(255,255,255,0.04);
  border: 1px solid rgba(255,255,255,0.06);
  transition: transform 0.3s, border-color 0.3s;
}
.feature-card:hover {
  transform: translateY(-4px);
}
.feature-card h3 {
  font-family: var(--font-display);
  font-size: 1.5rem; margin-bottom: 0.5rem;
  font-weight: 500;
}
.feature-card p {
  font-family: var(--font-body);
  font-size: 0.9rem; line-height: 1.6;
  color: rgba(255,255,255,0.7);
}
/* Cores individuais dos cards */
.feature-green h3 { color: var(--green-soft); }
.feature-green { border-color: rgba(90,158,120,0.2); }
.feature-green:hover { border-color: rgba(90,158,120,0.4); }
.feature-gold h3 { color: var(--gold-light); }
.feature-gold { border-color: rgba(212,160,67,0.2); }
.feature-gold:hover { border-color: rgba(212,160,67,0.4); }
.feature-gold h3 { color: var(--gold-light); }
.feature-gold { border-color: rgba(212,160,67,0.2); }
.feature-gold:hover { border-color: rgba(212,160,67,0.4); }
.feature-green-leaf h3 { color: var(--green-leaf); }
.feature-green-leaf { border-color: rgba(90,158,120,0.2); }
.feature-green-leaf:hover { border-color: rgba(90,158,120,0.4); }
/* --- Estatisticas --- */
.section-stats { justify-content: center; text-align: center; }
.stats-grid {
  display: grid; grid-template-columns: repeat(4, 1fr);
  gap: 2rem; max-width: 900px; width: 100%;
  padding: 0 5vw;
}
.stat { text-align: center; }
.stat-number {
  font-family: var(--font-display);
  font-size: clamp(2.5rem, 5vw, 4rem);
  font-weight: 600; display: block;
}
.stat-suffix {
  font-family: var(--font-display);
  font-size: 1.5rem; font-weight: 300;
}
.stat-label {
  font-family: var(--font-body);
  font-size: 0.8rem; color: rgba(255,255,255,0.5);
  display: block; margin-top: 0.5rem;
  letter-spacing: 0.05em;
}
/* Cores individuais dos numeros */
.stat-color-green { color: var(--green-leaf); }
.stat-color-gold { color: var(--gold-ritual); }
.stat-color-gold { color: var(--gold-ritual); }
.stat-color-green-leaf { color: var(--green-leaf); }
/* --- CTA --- */
.cta-inner { text-align: center; }
.cta-button {
  font-family: var(--font-body);
  font-size: 1rem; padding: 1rem 2.5rem;
  background: var(--gold-ritual); color: var(--white);
  border: none; border-radius: 6px;
  cursor: pointer; letter-spacing: 0.05em;
  margin-top: 2rem; transition: transform 0.3s, box-shadow 0.3s;
}
.cta-button:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 30px rgba(212,160,67,0.3);
}
/* --- Footer --- */
.site-footer {
  padding: 4rem 5vw; text-align: center;
  position: relative; z-index: 60;
}
.footer-logo {
  font-family: var(--font-display);
  font-size: 2rem; color: var(--gold-ritual);
  letter-spacing: 0.1em; margin-bottom: 1rem;
}
.footer-text {
  font-family: var(--font-body);
  color: var(--green-soft); font-size: 0.9rem;
  margin-bottom: 0.5rem;
}
.footer-copy {
  font-family: var(--font-body);
  color: rgba(255,255,255,0.3); font-size: 0.75rem;
}
/* --- CTA Modal Premium — coracao do jardim --- */
.modal-overlay {
  position: fixed; inset: 0; z-index: 20000;
  background: rgba(28,30,20,0.92);
  display: none; align-items: center; justify-content: center;
  backdrop-filter: blur(20px);
}
.modal-overlay.active { display: flex; }
.modal {
  background: rgba(43,62,42,0.6);
  border: 1px solid rgba(212,160,67,0.15);
  border-radius: 12px;
  padding: 3rem; max-width: 480px; width: 90%;
  position: relative;
  transform: scale(0.9); opacity: 0;
  transition: transform 0.4s ease, opacity 0.4s ease;
}
.modal-overlay.active .modal { transform: scale(1); opacity: 1; }
.modal-close {
  position: absolute; top: 1rem; right: 1rem;
  background: none; border: none; font-size: 1.8rem;
  color: var(--green-soft); cursor: pointer;
  line-height: 1; padding: 0.2rem;
}
.modal-close:hover { color: var(--gold-light); }
.modal-title {
  font-family: var(--font-display);
  font-size: 1.8rem; color: var(--gold-light);
  margin-bottom: 0.5rem;
}
.modal-subtitle {
  font-family: var(--font-body);
  font-size: 0.9rem; color: var(--green-soft);
  margin-bottom: 2rem;
}
.form-group { margin-bottom: 1.2rem; }
.form-group label {
  font-family: var(--font-body);
  font-size: 0.8rem; color: var(--gold-light);
  letter-spacing: 0.05em; display: block;
  margin-bottom: 0.4rem;
}
.form-group input,
.form-group textarea {
  width: 100%; padding: 0.7rem 0;
  border: none; border-bottom: 1px solid rgba(212,160,67,0.3);
  border-radius: 0; font-family: var(--font-body);
  font-size: 0.9rem; color: var(--white);
  background: transparent;
  transition: border-color 0.3s;
}
.form-group input::placeholder,
.form-group textarea::placeholder {
  color: rgba(232,200,122,0.35);
}
.form-group input:focus,
.form-group textarea:focus {
  outline: none; border-color: var(--gold-ritual);
}
.cta-submit {
  width: 100%; padding: 0.9rem;
  font-weight: 500;
  background: var(--gold-ritual); color: var(--earth);
  border: none; border-radius: 6px;
  cursor: pointer; letter-spacing: 0.05em;
  animation: pulse-glow 3s ease-in-out infinite;
  transition: transform 0.3s;
}
.cta-submit:hover {
  transform: translateY(-2px);
}
/* --- Reacoes de clique --- */
.click-reaction { will-change: transform, opacity; }
.click-particle { will-change: transform, opacity; }
/* --- Mobile --- */
@media (max-width: 768px) {
  .align-left, .align-right {
    padding-left: 5vw; padding-right: 5vw;
  }
  .align-left .section-inner,
  .align-right .section-inner { max-width: 100%; }
  .scroll-section {
    background: rgba(27,61,47,0.85) !important;
    backdrop-filter: blur(8px);
  }
  .section-content .section-heading,
  .section-content .section-body { color: var(--white) !important; }
  #scroll-container { height: 600vh; }
  .features-grid { grid-template-columns: 1fr; gap: 1rem; }
  .stats-grid { grid-template-columns: repeat(2, 1fr); gap: 1.5rem; }
  .hero-heading { font-size: clamp(2.5rem, 10vw, 5rem); }
}

/* === Acessibilidade: Reduced Motion === */
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
  #custom-cursor, #cursor-glow, #particles { display: none !important; }
  body { cursor: auto !important; }
  .hero-word { opacity: 1 !important; transform: none !important; }
  .marquee-track { animation: none !important; }
  .scroll-section { opacity: 1 !important; transform: none !important; }
  #loader { display: none !important; }
  .hero-standalone { opacity: 1 !important; }
}
```
