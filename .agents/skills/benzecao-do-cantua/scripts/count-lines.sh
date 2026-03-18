#!/bin/bash
# Verifica se arquivos da skill respeitam o limite de 500 linhas
# Rodar: bash .agents/skills/benzecao-do-cantua/scripts/count-lines.sh

MAX=500
SKILL_DIR=".agents/skills/benzecao-do-cantua"

echo "=== Contagem de Linhas (máx $MAX) ==="
echo ""

errors=0
total=0

for f in "$SKILL_DIR"/*.md "$SKILL_DIR"/references/*.md; do
  if [ -f "$f" ]; then
    lines=$(wc -l < "$f")
    total=$((total + lines))
    name=$(echo "$f" | sed "s|$SKILL_DIR/||")
    if [ "$lines" -gt "$MAX" ]; then
      echo "  ⚠ $name: $lines linhas (EXCEDE $MAX)"
      errors=$((errors + 1))
    else
      echo "  ✓ $name: $lines linhas"
    fi
  fi
done

echo ""
echo "Total: $total linhas em $(find "$SKILL_DIR" -name "*.md" | wc -l | tr -d ' ') arquivos"

if [ "$errors" -eq 0 ]; then
  echo "OK: Todos os arquivos dentro do limite."
else
  echo "ERRO: $errors arquivo(s) excedem $MAX linhas. Mover conteúdo para references/."
fi
