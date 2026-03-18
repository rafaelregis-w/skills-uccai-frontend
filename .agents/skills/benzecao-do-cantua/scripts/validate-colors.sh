#!/bin/bash
# Verifica se hex antigos da paleta anterior restam no projeto
# Rodar da raiz do projeto: bash .agents/skills/benzecao-do-cantua/scripts/validate-colors.sh

OLD_COLORS="#102116|#163025|#1b3d2f|#2a5e42|#3a6b55|#6f9f6d|#d4a043|#e7c67d|#fbf3e0|#f7f0e5|#fdfcfa|#5d4331|#2c1e14"

echo "=== Validação de Paleta ==="
echo "Buscando hex antigos no projeto..."
echo ""

found=0
while IFS= read -r line; do
  echo "  ENCONTRADO: $line"
  found=1
done < <(grep -riE "$OLD_COLORS" --include="*.html" --include="*.css" --include="*.js" --include="*.md" . 2>/dev/null | grep -v "node_modules" | grep -v ".git/" | grep -v "validate-colors.sh")

if [ "$found" -eq 0 ]; then
  echo "  OK: Paleta Ancestral Cerimonial limpa. Zero hex antigos."
else
  echo ""
  echo "  ERRO: Cores antigas encontradas! Substituir pelos hex da paleta atual."
  echo "  Ver: .agents/skills/benzecao-do-cantua/references/palette-tokens.md"
fi
