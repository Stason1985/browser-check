#!/usr/bin/env bash
# Установка скилла browser-check (S.T.)
set -e
DIR="${1:-$HOME/.claude/skills/browser-check}"
mkdir -p "$DIR"
cp -R "$(dirname "$0")/skills/browser-check/." "$DIR/"
chmod +x "$DIR/scripts/"*.py 2>/dev/null || true
echo "Установлено в $DIR"
python3 "$DIR/scripts/browser_check.py" --demo >/dev/null 2>&1 && echo "Проверка пройдена" || true
