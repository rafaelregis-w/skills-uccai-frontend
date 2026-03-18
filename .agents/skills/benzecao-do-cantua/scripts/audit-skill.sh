#!/bin/bash
# Auditoria: compara o que a skill diz vs o que o código faz
# Rodar da raiz do projeto: bash .agents/skills/benzecao-do-cantua/scripts/audit-skill.sh

SKILL_DIR=".agents/skills/benzecao-do-cantua"
errors=0
warnings=0

echo "╔══════════════════════════════════════════╗"
echo "║   AUDITORIA: Skill vs Código             ║"
echo "╚══════════════════════════════════════════╝"
echo ""

# === 1. ESTRUTURA DA SKILL ===
echo "▸ Estrutura da Skill"
for f in SKILL.md fundacao.md preparacao.md estilo.md js-core.md js-interacoes.md js-audio-detalhes.md; do
  [ -f "$SKILL_DIR/$f" ] && echo "  ✓ $f" || { echo "  ✗ FALTA: $f"; errors=$((errors+1)); }
done
for f in references/future-medieval-guide.md references/gsap-patterns.md references/scroll-video-technique.md references/css-scroll-animations.md references/palette-tokens.md references/quality-checklist.md; do
  [ -f "$SKILL_DIR/$f" ] && echo "  ✓ $f" || { echo "  ✗ FALTA: $f"; errors=$((errors+1)); }
done
for f in scripts/validate-colors.sh scripts/check-assets.sh scripts/count-lines.sh scripts/audit-skill.sh; do
  [ -f "$SKILL_DIR/$f" ] && echo "  ✓ $f" || { echo "  ✗ FALTA: $f"; errors=$((errors+1)); }
done
for f in assets/ornate-border.svg assets/portal-mandala.svg assets/seed-variations.svg assets/cursor-leaf.svg assets/template-section.html; do
  [ -f "$SKILL_DIR/$f" ] && echo "  ✓ $f" || { echo "  ✗ FALTA: $f"; errors=$((errors+1)); }
done
echo ""

# === 2. NAVEGAÇÃO ENTRE ARQUIVOS ===
echo "▸ Cadeia de Navegação"
for f in fundacao.md preparacao.md estilo.md js-core.md js-interacoes.md js-audio-detalhes.md; do
  if grep -q "Navegação" "$SKILL_DIR/$f" 2>/dev/null; then
    echo "  ✓ $f tem navegação ← →"
  else
    echo "  ✗ $f SEM navegação — adicionar link ← anterior | → próximo"
    errors=$((errors+1))
  fi
done
echo ""

# === 3. VÍDEOS ===
echo "▸ Vídeos (skill diz 6)"
for i in 1 2 3 4 5 6; do
  [ -f "videos/video${i}.mp4" ] && echo "  ✓ video${i}.mp4" || { echo "  ✗ FALTA: videos/video${i}.mp4"; errors=$((errors+1)); }
done
if [ -f "index.html" ]; then
  video_tags=$(grep -c '<video' index.html 2>/dev/null || echo 0)
  echo "  HTML tem $video_tags tag(s) <video> (skill diz 6)"
  [ "$video_tags" -lt 6 ] && { echo "  ⚠ HTML precisa de 6 <video> tags"; warnings=$((warnings+1)); }
fi
echo ""

# === 4. PALETA ===
echo "▸ Paleta Ancestral Cerimonial"
EXPECTED_COLORS="0a1610 1a3328 4a7a62 c4943b dab96e b8602a 7a3d20 f5ede0 1e140d"
if [ -f "css/style.css" ]; then
  for hex in $EXPECTED_COLORS; do
    if grep -qi "$hex" css/style.css 2>/dev/null; then
      echo "  ✓ #$hex presente no CSS"
    else
      echo "  ✗ #$hex AUSENTE no CSS — divergência com a skill"
      errors=$((errors+1))
    fi
  done
fi
OLD_COLORS="#102116|#163025|#1b3d2f|#2a5e42|#3a6b55|#6f9f6d|#d4a043|#e7c67d|#fbf3e0|#f7f0e5|#fdfcfa|#5d4331|#2c1e14"
old_found=$(grep -riEc "$OLD_COLORS" --include="*.html" --include="*.css" --include="*.js" . 2>/dev/null | grep -v "node_modules\|.git\|validate-colors\|audit-skill" | awk -F: '{s+=$2}END{print s+0}')
if [ "$old_found" -gt 0 ]; then
  echo "  ✗ $old_found ocorrências de hex ANTIGOS encontradas"
  errors=$((errors+1))
else
  echo "  ✓ Zero hex antigos no código"
fi
echo ""

# === 5. FONTES ===
echo "▸ Fontes Future Medieval"
if [ -f "index.html" ]; then
  grep -qi "Cinzel" index.html && echo "  ✓ Cinzel Decorative referenciada" || { echo "  ✗ Cinzel Decorative AUSENTE no HTML"; warnings=$((warnings+1)); }
  grep -qi "Cormorant" index.html && echo "  ✓ Cormorant Garamond referenciada" || { echo "  ✗ Cormorant Garamond AUSENTE no HTML"; warnings=$((warnings+1)); }
  grep -qi "Outfit" index.html && echo "  ✓ Outfit referenciada" || { echo "  ✗ Outfit AUSENTE no HTML"; warnings=$((warnings+1)); }
fi
if [ -f "css/style.css" ]; then
  grep -q "font-ceremonial" css/style.css && echo "  ✓ --font-ceremonial no CSS" || { echo "  ⚠ --font-ceremonial AUSENTE no CSS"; warnings=$((warnings+1)); }
fi
echo ""

# === 6. DATA ATTRIBUTES ===
echo "▸ Data Attributes (skill vs HTML)"
if [ -f "index.html" ]; then
  for attr in data-video-scrub data-pin data-reveal data-split data-glow data-speed data-portal data-magnetic data-whatsapp-link data-open-modal data-close-modal data-audio-toggle data-stat-index; do
    if grep -q "$attr" index.html 2>/dev/null; then
      echo "  ✓ $attr usado no HTML"
    else
      echo "  ⚠ $attr documentado na skill mas AUSENTE no HTML"
      warnings=$((warnings+1))
    fi
  done
fi
echo ""

# === 7. JS EXISTE ===
echo "▸ JavaScript"
[ -f "js/app.js" ] && echo "  ✓ js/app.js existe" || { echo "  ✗ js/app.js NÃO EXISTE — precisa implementar"; errors=$((errors+1)); }
echo ""

# === 8. LINHAS ===
echo "▸ Limite de Linhas (máx 500)"
for f in "$SKILL_DIR"/*.md "$SKILL_DIR"/references/*.md; do
  if [ -f "$f" ]; then
    lines=$(wc -l < "$f")
    name=$(echo "$f" | sed "s|$SKILL_DIR/||")
    [ "$lines" -gt 500 ] && { echo "  ✗ $name: $lines linhas (EXCEDE 500)"; errors=$((errors+1)); } || echo "  ✓ $name: $lines"
  fi
done
echo ""

# === 9. ÁUDIO ===
echo "▸ Áudio (Jardim Sonoro)"
for f in audio/ambient.mp3 audio/click-bell.mp3 audio/click-bird.mp3 audio/click-wind.mp3; do
  [ -f "$f" ] && echo "  ✓ $f" || { echo "  ⚠ FALTA: $f"; warnings=$((warnings+1)); }
done
echo ""

# === RESULTADO ===
echo "════════════════════════════════════════════"
if [ "$errors" -eq 0 ] && [ "$warnings" -eq 0 ]; then
  echo "  ✓ TUDO OK — skill e código estão alinhados"
elif [ "$errors" -eq 0 ]; then
  echo "  ⚠ $warnings aviso(s) — skill ok, código precisa de ajustes"
else
  echo "  ✗ $errors erro(s), $warnings aviso(s) — SKILL DIVERGE DO CÓDIGO"
  echo "  Ação: corrigir os itens marcados com ✗ antes de prosseguir"
fi
echo "════════════════════════════════════════════"
