#!/bin/bash
# Enlaza las instrucciones y skills de los asistentes de IA en sus rutas
# Uso: ./ai/install.sh
set -e

DOTFILES="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS="$DOTFILES/ai/skills"

# Crea un enlace, sin tocar archivos o carpetas reales que ya existan
link() {
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    echo "⚠️  $2 ya existe y no es un enlace: no se toca. Muévelo o bórralo y repite."
    return
  fi
  mkdir -p "$(dirname "$2")"
  ln -sfn "$1" "$2"
}

# 1. Instrucciones: el mismo archivo para todos
link "$DOTFILES/ai/instructions.md" "$HOME/.claude/CLAUDE.md"   # Claude Code
link "$DOTFILES/ai/instructions.md" "$HOME/.codex/AGENTS.md"    # Codex
link "$DOTFILES/ai/instructions.md" "$HOME/.gemini/GEMINI.md"   # Gemini CLI

# 2. Skills: un enlace por skill, para convivir con las instaladas por otros medios
#    ~/.claude/skills → Claude Code    ~/.agents/skills → Codex y Gemini CLI
for dir in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
  mkdir -p "$dir"

  # Quitar los enlaces a skills que ya no están en el repositorio
  for old in "$dir"/*; do
    if [ -L "$old" ] && [ ! -e "$old" ]; then
      case "$(readlink "$old")" in "$SKILLS"/*) rm "$old" ;; esac
    fi
  done

  for skill in "$SKILLS"/*/; do
    [ -f "$skill/SKILL.md" ] || continue
    skill="${skill%/}"
    link "$skill" "$dir/$(basename "$skill")"
  done
done

echo "✅ Asistentes de IA configurados"
