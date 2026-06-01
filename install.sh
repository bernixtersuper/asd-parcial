#!/usr/bin/env bash
set -e

REPO_PATH="$(cd "$(dirname "$0")" && pwd)"
SKILL_DIR="$HOME/.claude/skills/asd-parcial"

mkdir -p "$SKILL_DIR"

sed "s|{REPO_PATH}|$REPO_PATH|g" "$REPO_PATH/skill/SKILL.md" > "$SKILL_DIR/SKILL.md"
sed "s|{REPO_PATH}|$REPO_PATH|g" "$REPO_PATH/skill/RUBRICA.md" > "$SKILL_DIR/RUBRICA.md"

echo "Skill instalada en $SKILL_DIR"
echo "Usa /asd-parcial en Claude Code para activarla."
