#!/bin/bash
# Verifica se todos os assets necessários existem
# Rodar da raiz do projeto: bash .agents/skills/benzecao-do-cantua/scripts/check-assets.sh

echo "=== Verificação de Assets ==="
echo ""

errors=0

echo "Vídeos (6 obrigatórios — background visual scrubbed):"
for i in 1 2 3 4 5 6; do
  if [ -f "videos/video${i}.mp4" ]; then
    size=$(du -h "videos/video${i}.mp4" | cut -f1)
    echo "  ✓ video${i}.mp4 ($size)"
  else
    echo "  ✗ FALTA videos/video${i}.mp4"
    errors=$((errors + 1))
  fi
done

echo ""
echo "Fotos (opcionais — conteúdo editorial, nunca background):"
for f in fotos/1gi.jpg fotos/2gi.jpg; do
  if [ -f "$f" ]; then
    echo "  ✓ $f (opcional)"
  else
    echo "  ⚠ $f não encontrado (opcional)"
  fi
done

echo ""
echo "Áudio (opcional):"
if [ -f "audio/ambient.mp3" ]; then
  echo "  ✓ audio/ambient.mp3"
else
  echo "  ⚠ audio/ambient.mp3 não encontrado (opcional)"
fi

echo ""
echo "Skill Assets:"
for f in .agents/skills/benzecao-do-cantua/assets/*.svg .agents/skills/benzecao-do-cantua/assets/*.html; do
  if [ -f "$f" ]; then
    echo "  ✓ $(basename $f)"
  fi
done

echo ""
if [ "$errors" -eq 0 ]; then
  echo "OK: Todos os 6 vídeos presentes."
else
  echo "ERRO: $errors vídeo(s) faltando. Background visual depende deles."
fi
