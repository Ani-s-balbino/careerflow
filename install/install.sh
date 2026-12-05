#!/usr/bin/env bash
# Instala as skills do projeto CareerFlow (careerflow e careerflow-plan), copiando cada pasta de skill/
# para o diretório do agente. Não usa links simbólicos, não instala dependências, não sobrescreve sem confirmação.
#
# Uso:
#   bash install/install.sh --agent claude|codex|gemini|copilot|all [--scope user|workspace]
#                           [--workspace CAMINHO] [--gemini-dir agents|gemini]
#                           [--skill careerflow|careerflow-plan|all] [--force] [--dry-run]
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
AGENT="" ; SCOPE="user" ; WORKSPACE="" ; GEMINI_DIR="agents" ; SKILL="all" ; FORCE=0 ; DRY=0

usage() { sed -n '2,9p' "$0" | sed 's/^# \{0,1\}//'; }
fail() { echo "ERRO: $*" >&2; exit 1; }

while [ $# -gt 0 ]; do
  case "$1" in
    --agent) AGENT="${2:-}"; shift 2 ;;
    --scope) SCOPE="${2:-}"; shift 2 ;;
    --workspace) WORKSPACE="${2:-}"; shift 2 ;;
    --gemini-dir) GEMINI_DIR="${2:-}"; shift 2 ;;
    --skill) SKILL="${2:-}"; shift 2 ;;
    --force) FORCE=1; shift ;;
    --dry-run) DRY=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) usage; fail "opção desconhecida: $1" ;;
  esac
done

case "$AGENT" in claude|codex|gemini|copilot|all) ;; *) usage; fail "--agent é obrigatório (claude, codex, gemini, copilot ou all)";; esac
case "$SCOPE" in user|workspace) ;; *) fail "--scope deve ser user ou workspace";; esac
case "$GEMINI_DIR" in agents|gemini) ;; *) fail "--gemini-dir deve ser agents ou gemini";; esac
case "$SKILL" in careerflow|careerflow-plan|all) ;; *) fail "--skill deve ser careerflow, careerflow-plan ou all";; esac

if [ "$SKILL" = "all" ]; then SKILLS="careerflow careerflow-plan"; else SKILLS="$SKILL"; fi
for sn in $SKILLS; do
  for item in SKILL.md references; do
    [ -e "$ROOT/skill/$sn/$item" ] || fail "pacote incompleto: falta '$item' em skill/$sn"
  done
done

if [ "$SCOPE" = "workspace" ]; then
  [ -n "$WORKSPACE" ] || fail "--scope workspace exige --workspace <caminho do projeto>"
  [ -d "$WORKSPACE" ] || fail "pasta do projeto não existe: $WORKSPACE"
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

FAILURES=0
for SKILL_NAME in $SKILLS; do
  SOURCE="$ROOT/skill/$SKILL_NAME"
  echo; echo "== Skill: $SKILL_NAME =="; echo "Origem: $SOURCE"
  DONE=""
  for a in $AGENTS; do
    DEST="$(target_for "$a")/$SKILL_NAME"
    case " $DONE " in *" $DEST "*) echo; echo "Destino ($a): $DEST (já tratado acima)"; continue ;; esac
    DONE="$DONE $DEST"
    echo; echo "Destino ($a): $DEST"
    if [ -e "$DEST" ]; then
      if [ ! -f "$DEST/SKILL.md" ]; then
        echo "  A pasta existe mas não contém SKILL.md. Não vou mexer nela."; FAILURES=$((FAILURES+1)); continue
      fi
      if ! head -n 5 "$DEST/SKILL.md" | grep -Eq "^name:[[:space:]]*${SKILL_NAME}[[:space:]]*$"; then
        echo "  Já existe outra skill nesta pasta. Não vou sobrescrever."; FAILURES=$((FAILURES+1)); continue
      fi
      if [ "$FORCE" -ne 1 ] && [ "$DRY" -ne 1 ]; then
        printf "  Já existe %s instalada aqui. Atualizar (com backup)? [s/N] " "$SKILL_NAME"
        read -r ans || ans=""
        case "$ans" in s|S|sim|y|yes) ;; *) echo "  Ignorado."; continue ;; esac
      fi
      BACKUP="$DEST.backup-$(date +%Y%m%d-%H%M%S)"
      if [ "$DRY" -eq 1 ]; then echo "  [simulação] moveria a instalação atual para $BACKUP e copiaria a nova versão."; continue; fi
      mv "$DEST" "$BACKUP"; echo "  Backup criado: $BACKUP"
    elif [ "$DRY" -eq 1 ]; then
      echo "  [simulação] criaria a pasta e copiaria a skill."; continue
    fi
    if mkdir -p "$(dirname "$DEST")" && cp -R "$SOURCE" "$DEST" && [ -f "$DEST/SKILL.md" ]; then
      echo "  Instalada."
    else
      echo "  Falhou."; FAILURES=$((FAILURES+1))
    fi
  done
done

echo
if [ "$FAILURES" -gt 0 ]; then echo "Concluído com $FAILURES problema(s)."; exit 1; fi
echo "Concluído. Recarregue ou reinicie o agente para ver as skills (veja o README)."
