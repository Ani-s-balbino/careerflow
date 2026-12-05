#!/usr/bin/env bash
# Remove somente a pasta careerflow do diretório de skills do agente escolhido.
# Pede confirmação e só apaga se o SKILL.md da pasta tiver name: careerflow.
# Backups (careerflow.backup-*) não são apagados.
#
# Uso:
#   bash install/uninstall.sh --agent claude|codex|gemini|copilot|all [--scope user|workspace]
#                             [--workspace CAMINHO] [--gemini-dir agents|gemini] [--yes] [--dry-run]
set -euo pipefail

SKILL_NAME="careerflow"
AGENT="" ; SCOPE="user" ; WORKSPACE="" ; GEMINI_DIR="agents" ; YES=0 ; DRY=0
fail() { echo "ERRO: $*" >&2; exit 1; }

while [ $# -gt 0 ]; do
  case "$1" in
    --agent) AGENT="${2:-}"; shift 2 ;;
    --scope) SCOPE="${2:-}"; shift 2 ;;
    --workspace) WORKSPACE="${2:-}"; shift 2 ;;
    --gemini-dir) GEMINI_DIR="${2:-}"; shift 2 ;;
    --yes) YES=1; shift ;;
    --dry-run) DRY=1; shift ;;
    -h|--help) sed -n '2,9p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) fail "opção desconhecida: $1" ;;
  esac
done
case "$AGENT" in claude|codex|gemini|copilot|all) ;; *) fail "--agent é obrigatório";; esac

if [ "$SCOPE" = "workspace" ]; then
  [ -n "$WORKSPACE" ] && [ -d "$WORKSPACE" ] || fail "--scope workspace exige --workspace com uma pasta existente"
  BASE="$(cd "$WORKSPACE" && pwd)"
else
  BASE="$HOME"
fi

target_for() {
  case "$1" in
    claude) echo "$BASE/.claude/skills" ;;
    codex) echo "$BASE/.agents/skills" ;;
    gemini) if [ "$GEMINI_DIR" = "gemini" ]; then echo "$BASE/.gemini/skills"; else echo "$BASE/.agents/skills"; fi ;;
    copilot) if [ "$SCOPE" = "user" ]; then echo "$BASE/.copilot/skills"; else echo "$BASE/.github/skills"; fi ;;
  esac
}

if [ "$AGENT" = "all" ]; then AGENTS="claude codex gemini copilot"; else AGENTS="$AGENT"; fi
DONE="" ; FAILURES=0
for a in $AGENTS; do
  DEST="$(target_for "$a")/$SKILL_NAME"
  case " $DONE " in *" $DEST "*) continue ;; esac
  DONE="$DONE $DEST"
  echo; echo "Pasta: $DEST"
  [ -e "$DEST" ] || { echo "  Não instalada aqui."; continue; }
  [ "$(basename "$DEST")" = "$SKILL_NAME" ] || { echo "  Caminho inesperado. Nada feito."; FAILURES=$((FAILURES+1)); continue; }
  if [ ! -f "$DEST/SKILL.md" ] || ! head -n 5 "$DEST/SKILL.md" | grep -Eq '^name:[[:space:]]*careerflow[[:space:]]*$'; then
    echo "  A pasta não parece ser a CareerFlow. Nada feito."; FAILURES=$((FAILURES+1)); continue
  fi
  if [ "$DRY" -eq 1 ]; then echo "  [simulação] removeria esta pasta."; continue; fi
  if [ "$YES" -ne 1 ]; then
    printf "  Remover esta pasta? [s/N] "; read -r ans || ans=""
    case "$ans" in s|S|sim|y|yes) ;; *) echo "  Mantida."; continue ;; esac
  fi
  rm -rf -- "$DEST"
  echo "  Removida."
done
[ "$FAILURES" -eq 0 ] || exit 1
