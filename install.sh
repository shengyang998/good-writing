#!/usr/bin/env bash
# Install the good-writing skill across detected agent harnesses
# (Claude Code, Codex, Kiro CLI, Gemini/Antigravity, OpenCode/omp, shared ~/.agents/skills).
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="good-writing"

install_to() {
  local base="$1"
  local dest="$base/$SKILL_NAME"
  mkdir -p "$base"
  rm -rf "$dest"
  mkdir -p "$dest/references"
  cp "$SRC/SKILL.md" "$dest/"
  cp "$SRC/references/"*.md "$dest/references/"
  echo "installed → $dest"
}

usage() {
  cat <<'EOF'
Usage: ./install.sh [--all | --claude | --codex | --kiro | --gemini | --opencode | --agents]

With no flags, installs into ~/.agents/skills plus every harness directory
already present on this machine (~/.claude, ~/.codex, ~/.kiro, ~/.gemini/config,
~/.config/opencode).
EOF
}

TARGETS=()
if [[ $# -eq 0 ]]; then
  TARGETS+=("$HOME/.agents/skills")
  [[ -d "$HOME/.claude" ]] && TARGETS+=("$HOME/.claude/skills")
  [[ -d "$HOME/.codex" ]] && TARGETS+=("$HOME/.codex/skills")
  [[ -d "$HOME/.kiro" ]] && TARGETS+=("$HOME/.kiro/skills")
  [[ -d "$HOME/.gemini/config" ]] && TARGETS+=("$HOME/.gemini/config/skills")
  [[ -d "$HOME/.config/opencode" ]] && TARGETS+=("$HOME/.config/opencode/skills")
else
  for arg in "$@"; do
    case "$arg" in
      --all)
        TARGETS+=(
          "$HOME/.agents/skills"
          "$HOME/.claude/skills"
          "$HOME/.codex/skills"
          "$HOME/.kiro/skills"
          "$HOME/.gemini/config/skills"
          "$HOME/.config/opencode/skills"
        )
        ;;
      --claude)   TARGETS+=("$HOME/.claude/skills") ;;
      --codex)    TARGETS+=("$HOME/.codex/skills") ;;
      --kiro)     TARGETS+=("$HOME/.kiro/skills") ;;
      --gemini)   TARGETS+=("$HOME/.gemini/config/skills") ;;
      --opencode) TARGETS+=("$HOME/.config/opencode/skills") ;;
      --agents)   TARGETS+=("$HOME/.agents/skills") ;;
      -h|--help)  usage; exit 0 ;;
      *)          echo "Unknown option: $arg" >&2; usage; exit 1 ;;
    esac
  done
fi

for dir in "${TARGETS[@]}"; do
  install_to "$dir"
done

echo "Done. Start a new session (or reload skills) to use /$SKILL_NAME."
