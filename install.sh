#!/usr/bin/env bash
# Web Security Skills installer — curated by Rumel Ahmed (https://github.com/mrrajrumel)
# Defensive security skills for any agent that reads Agent Skills (SKILL.md folders).
#
#   bash install.sh                        every skill into ~/.claude/skills (Claude Code)
#   bash install.sh --agent codex          into that agent's skills folder (repeat --agent for several)
#                                          agents: claude, codex, gemini, antigravity, antigravity-cli,
#                                                  copilot, cursor, universal, all
#   bash install.sh --project              into the current project instead (.claude/skills or .agents/skills)
#   bash install.sh --dest DIR             into DIR
#   bash install.sh NAME [NAME...]         only the named skills
#   bash install.sh --list                 list the skills
#   bash install.sh --uninstall [NAME...]  remove installed skills (same --agent/--project/--dest rules)
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$HERE/skills"
UNINSTALL=0; PROJECT=0; DEST_OVERRIDE=""
NAMES=(); AGENTS=()

global_dir() {
  case "$1" in
    claude)          echo "$HOME/.claude/skills" ;;
    codex)           echo "$HOME/.codex/skills" ;;
    gemini)          echo "$HOME/.gemini/skills" ;;
    antigravity)     echo "$HOME/.gemini/config/skills" ;;
    antigravity-cli) echo "$HOME/.gemini/antigravity-cli/skills" ;;
    copilot)         echo "$HOME/.copilot/skills" ;;
    cursor)          echo "$HOME/.cursor/skills" ;;
    universal)       echo "$HOME/.agents/skills" ;;
    *) return 1 ;;
  esac
}
project_dir() { case "$1" in claude) echo "$(pwd)/.claude/skills" ;; *) echo "$(pwd)/.agents/skills" ;; esac; }

while [ $# -gt 0 ]; do
  case "$1" in
    --agent|-a) shift; [ "${1:-}" = "all" ] && AGENTS+=(claude codex gemini antigravity copilot cursor universal) || AGENTS+=("${1:-}") ;;
    --project) PROJECT=1 ;;
    --dest) shift; DEST_OVERRIDE="$1" ;;
    --uninstall) UNINSTALL=1 ;;
    --list) ls "$SRC"; exit 0 ;;
    -h|--help) sed -n '2,15p' "$0"; exit 0 ;;
    -*) echo "Unknown option: $1" >&2; exit 1 ;;
    *) NAMES+=("$1") ;;
  esac
  shift
done
[ ${#AGENTS[@]} -eq 0 ] && AGENTS=(claude)
if [ ${#NAMES[@]} -eq 0 ]; then
  while IFS= read -r d; do NAMES+=("$(basename "$d")"); done < <(find "$SRC" -mindepth 1 -maxdepth 1 -type d | sort)
fi

DESTS=()
if [ -n "$DEST_OVERRIDE" ]; then DESTS=("$DEST_OVERRIDE")
else
  for a in "${AGENTS[@]}"; do
    if [ "$PROJECT" -eq 1 ]; then d="$(project_dir "$a")"
    else d="$(global_dir "$a")" || { echo "Unknown agent: $a" >&2; exit 1; }
    fi
    case " ${DESTS[*]-} " in *" $d "*) ;; *) DESTS+=("$d") ;; esac
  done
fi

for DEST in "${DESTS[@]}"; do
  if [ "$UNINSTALL" -eq 1 ]; then
    for n in "${NAMES[@]}"; do [ -d "$DEST/$n" ] && rm -rf "${DEST:?}/$n" && echo "removed $n from $DEST"; done
    continue
  fi
  mkdir -p "$DEST"; count=0
  for n in "${NAMES[@]}"; do
    if [ ! -f "$SRC/$n/SKILL.md" ]; then echo "skip: no skill named '$n'" >&2; continue; fi
    if [ -e "$DEST/$n" ]; then
      BK="$(dirname "$DEST")/skills-backup/$(date +%Y%m%d%H%M%S)"
      mkdir -p "$BK" && mv "$DEST/$n" "$BK/$n"
      echo "backed up existing $n to $BK"
    fi
    cp -R "$SRC/$n" "$DEST/$n"; count=$((count + 1))
  done
  echo "Installed $count skill(s) into $DEST"
done
[ "$UNINSTALL" -eq 1 ] && exit 0

echo "Restart your agent (or start a new session) to load the skills."

if [ -t 1 ] && [ -z "${WSS_QUIET:-}" ]; then
  cat <<'MSG'

  ┌──────────────────────────────────────────────────────────────────┐
  │  Thanks for installing Web Security Skills!                      │
  │  Defensive use only — scan code and sites you own or are         │
  │  authorised to test. If these help, please star the repo:        │
  │  https://github.com/mrrajrumel/web-security-skills               │
  └──────────────────────────────────────────────────────────────────┘

MSG
fi
