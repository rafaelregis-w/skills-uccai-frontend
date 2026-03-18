# Checklist de Qualidade — Benzeção do Cantuá

Rodar antes de considerar o site pronto. Se algo falhar, corrigir antes de entregar.

## Performance

- [ ] Hero renderiza em < 3s em 4G
- [ ] LCP (Largest Contentful Paint) < 2.5s
- [ ] CLS (Cumulative Layout Shift) < 0.1
- [ ] Scroll mantém 60fps em Android mid-tier
- [ ] Lighthouse Performance score > 70 (mobile)
- [ ] 6 vídeos pré-carregam sem bloquear render
- [ ] Nenhum layout shift quando pins ativam/desativam

## Visual — Future Medieval

- [ ] Títulos de ato usam Cinzel Decorative (não Cormorant)
- [ ] Glass panels têm bordas ornamentais SVG douradas
- [ ] Paleta Ancestral Cerimonial consistente (zero hex antigos)
- [ ] Terracota aparece em cards e dividers (não ausente)
- [ ] Glow dourado ativo em quotes da Mãe Benedita
- [ ] Texturas orgânicas sutis (paper grain) visíveis mas não pesadas
- [ ] Nenhum fundo opaco sólido cobrindo vídeo

## Vídeos Scrubbed

- [ ] Cada seção pinada tem seu vídeo scrubbed
- [ ] `video.currentTime` avança/retrocede com scroll suavemente
- [ ] Vídeos NÃO dão autoplay (pause() no init)
- [ ] Transições entre vídeos de seções adjacentes suaves
- [ ] Fallback: se vídeo falha, gradiente da paleta (--forest-950 → --forest-800)
- [ ] iOS Safari: `playsinline` + `muted` + `preload="auto"`
- [ ] Chrome Android: vídeos carregam e scrub funciona

## Funcionalidade

- [ ] Todos os CTAs "QUERO BENZER" abrem WhatsApp
- [ ] Modal abre, fecha (X, backdrop, Escape), submete para WhatsApp
- [ ] Menu mobile abre/fecha, body lock funciona
- [ ] CTA WhatsApp visível no header mobile
- [ ] Contadores animam de 0 ao entrar no viewport
- [ ] Text split revela chars/words progressivamente
- [ ] Portais de energia animam (mandala SVG ou line draw)
- [ ] Áudio toggle funciona (play/pause com gain fade)
- [ ] Formulário valida campos antes de submeter

## Interações (desktop)

- [ ] Cursor dourado segue mouse com trail orgânico
- [ ] Aura expande no hover de CTAs
- [ ] Partículas flutuam (vaga-lumes) com cores da paleta
- [ ] Cards 3D inclinam no hover com retorno elástico
- [ ] Botão magnético puxa na direção do cursor
- [ ] Clique fora de interativos planta semente de luz (mandala SVG)
- [ ] Scroll velocity skew sutil (max ±2deg)

## Acessibilidade

- [ ] `prefers-reduced-motion`: animações desativadas, conteúdo acessível
- [ ] Focus trap funcional no modal
- [ ] `aria-expanded` no menu mobile
- [ ] Skip-link funcional
- [ ] Contraste WCAG AA em toda tipografia
- [ ] Touch targets ≥ 44px no mobile

## Mobile (≤ 840px)

- [ ] Sem cursor custom, sem trail
- [ ] Partículas: 6 (tier low)
- [ ] Pins simplificados (sem jank)
- [ ] Cards sem 3D tilt (reveal normal)
- [ ] Header: CTA + hamburger visíveis
- [ ] Vídeos scrubbed funcionam em touch scroll

## Self-Assessment

**Regra:** Se algo não parecer digno de um site premiado no Awwwards,
parar e refazer. A Benzeção é sagrada — o site deve honrar isso.

Perguntas de auto-avaliação:
1. O hero transmite sacralidade e poder nos primeiros 3 segundos?
2. O scroll cria sensação de jornada espiritual (não lista de info)?
3. Os vídeos scrubbed criam "wow" ou parecem travados?
4. As bordas ornamentais são elegantes ou parecem clipart?
5. O CTA "QUERO BENZER" é impossível de ignorar?
