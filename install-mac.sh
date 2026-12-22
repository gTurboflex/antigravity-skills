#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/plugins/office-documents"
DEST_ROOT="$HOME/.gemini/config/plugins"
DEST="$DEST_ROOT/office-documents"

if [ ! -d "$SRC" ]; then
  echo "Ошибка: не найдена папка $SRC" >&2
  exit 1
fi

mkdir -p "$DEST_ROOT"
rm -rf "$DEST"
cp -R "$SRC" "$DEST"

echo "Проверяю установленные файлы..."
for f in \
  "$DEST/plugin.json" \
  "$DEST/skills/docx/SKILL.md" \
  "$DEST/skills/pdf/SKILL.md" \
  "$DEST/skills/pptx/SKILL.md" \
  "$DEST/skills/xlsx/SKILL.md"; do
  if [ ! -f "$f" ]; then
    echo "Ошибка: отсутствует $f" >&2
    exit 1
  fi
done

echo "Готово! Плагин Office Documents (docx, pdf, pptx, xlsx) установлен в:"
echo "  $DEST"
echo "Откройте или перезапустите Antigravity, если плагин не появился в списке сразу."
