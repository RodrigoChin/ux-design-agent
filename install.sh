#!/usr/bin/env bash
# Instalador de ux-design-agent para Claude Code y Codex.
# Uso:
#   ./install.sh [--claude] [--codex] [--all] [--list] [--skill <nombre>]
# Sin argumentos instala en los destinos detectados.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$SCRIPT_DIR/skills"

CLAUDE_DIR="${HOME}/.claude/skills"
CODEX_DIR="${HOME}/.codex/skills"

TARGET_CLAUDE=false
TARGET_CODEX=false
ONLY_SKILL=""
LIST_ONLY=false

list_skills() {
  [ -d "$SKILLS_DIR" ] || { echo "No existe skills/ en $SCRIPT_DIR" >&2; exit 1; }
  for d in "$SKILLS_DIR"/*/; do
    [ -d "$d" ] || continue
    basename "$d"
  done | sort
}

while [ $# -gt 0 ]; do
  case "$1" in
    --claude) TARGET_CLAUDE=true; shift ;;
    --codex) TARGET_CODEX=true; shift ;;
    --all) TARGET_CLAUDE=true; TARGET_CODEX=true; shift ;;
    --list) LIST_ONLY=true; shift ;;
    --skill)
      if [ $# -lt 2 ] || [ "${2:-}" = "" ] || case "${2:-}" in -*) true;; *) false;; esac; then
        echo "Falta el nombre de la skill: ./install.sh --skill <nombre>" >&2
        echo "Skills disponibles:" >&2
        list_skills >&2
        exit 1
      fi
      ONLY_SKILL="$2"; shift 2 ;;

    -h|--help)
      echo "Uso: ./install.sh [--claude] [--codex] [--all] [--list] [--skill <nombre>]"
      exit 0
      ;;
    *) echo "Opción desconocida: $1" >&2; exit 1 ;;
  esac
done

if [ "$LIST_ONLY" = true ]; then
  list_skills
  exit 0
fi

# Sin destino explícito: instalar donde haya algo que detectar.
# Si no se detecta nada, instalar en ambos (el usuario los crea al usarlos).
if [ "$TARGET_CLAUDE" = false ] && [ "$TARGET_CODEX" = false ]; then
  TARGET_CLAUDE=true
  TARGET_CODEX=true
fi

install_one() {
  local skill="$1" dest_base="$2" label="$3"
  local src="$SKILLS_DIR/$skill"
  local dest="$dest_base/$skill"
  [ -f "$src/SKILL.md" ] || { echo "  ! $skill no tiene SKILL.md, se omite" >&2; return 0; }
  mkdir -p "$dest_base"
  if [ -d "$dest" ]; then
    local backup="$dest.bak-$(date +%Y%m%d%H%M%S)"
    mv "$dest" "$backup"
    echo "  ! Copia anterior de $skill guardada en $backup"
  fi
  cp -r "$src" "$dest"
  echo "  ✓ $skill -> $dest ($label)"
}

SKILLS_TO_INSTALL=""
if [ -n "$ONLY_SKILL" ]; then
  [ -d "$SKILLS_DIR/$ONLY_SKILL" ] || { echo "Skill no encontrada: $ONLY_SKILL" >&2; list_skills >&2; exit 1; }
  SKILLS_TO_INSTALL="$ONLY_SKILL"
else
  SKILLS_TO_INSTALL="$(list_skills)"
fi

[ -n "$SKILLS_TO_INSTALL" ] || { echo "No hay skills en skills/" >&2; exit 1; }

echo "Instalando ux-design-agent..."
for skill in $SKILLS_TO_INSTALL; do
  if [ "$TARGET_CLAUDE" = true ]; then install_one "$skill" "$CLAUDE_DIR" "Claude Code"; fi
  if [ "$TARGET_CODEX" = true ]; then install_one "$skill" "$CODEX_DIR" "Codex"; fi
done
echo "Listo. Reinicia tu agente o recarga skills y pide: usa la skill <nombre> para..."
