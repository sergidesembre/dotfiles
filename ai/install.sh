#!/bin/bash
# Enlaza las instrucciones y skills de los asistentes de IA en sus rutas
# e instala en Claude Code lo que necesitan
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

# 3. Claude Code: lo que necesita la skill dev-flow
if command -v claude >/dev/null; then
  # Plugin agent-skills (por HTTPS, para no depender de las claves SSH)
  if ! claude plugin list 2>/dev/null | grep -q "agent-skills@addy-agent-skills"; then
    { claude plugin marketplace add https://github.com/addyosmani/agent-skills.git &&
      claude plugin install agent-skills@addy-agent-skills; } ||
      echo "⚠️  No se pudo instalar el plugin agent-skills. Repite ./ai/install.sh"
  fi

  # Chrome DevTools, con un perfil temporal separado del Chrome personal
  if ! claude mcp get chrome-devtools >/dev/null 2>&1; then
    claude mcp add --scope user chrome-devtools -- npx -y chrome-devtools-mcp@latest --isolated ||
      echo "⚠️  No se pudo añadir el MCP chrome-devtools. Repite ./ai/install.sh"
  fi
else
  echo "⚠️  Claude Code no está instalado: faltan el plugin agent-skills y el MCP chrome-devtools"
fi

# 4. Claude Code: commits y PRs sin firma de la IA, sin tocar los demás ajustes
python3 - "$HOME/.claude/settings.json" 2>/dev/null <<'PY' || echo "⚠️  No se pudo quitar la firma de la IA en ~/.claude/settings.json. Revisa que sea un JSON válido"
import json, os, sys

path = sys.argv[1]
settings = {}
if os.path.exists(path):
    with open(path, encoding="utf-8") as f:
        settings = json.loads(f.read() or "{}")

attribution = {"commit": "", "pr": "", "sessionUrl": False}
if settings.get("attribution") != attribution:
    settings["attribution"] = attribution
    content = json.dumps(settings, indent=2, ensure_ascii=False) + "\n"
    with open(path, "w", encoding="utf-8") as f:
        f.write(content)
PY

echo "✅ Asistentes de IA configurados"
