#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="fnb-location-intelligence"
TARGET_MODE="all"
REPO_URL="${FNB_SKILL_REPO_URL:-}"

usage() {
  cat <<EOF
Install the ${SKILL_NAME} AI Skill for Claude Code and/or OpenAI Codex.

Usage:
  ./install.sh [OPTIONS]

Options:
  --claude        Install globally for Claude Code (~/.claude/skills/${SKILL_NAME})
  --codex         Install globally for OpenAI Codex (~/.agents/skills/${SKILL_NAME})
  --project       Install into current directory (./.claude/skills & ./.agents/skills)
  --all           Install globally for both Claude Code and Codex (default)
  --repo <url>    Git repository URL when running via curl | bash
  -h, --help      Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --claude)
      TARGET_MODE="claude"
      shift
      ;;
    --codex)
      TARGET_MODE="codex"
      shift
      ;;
    --project)
      TARGET_MODE="project"
      shift
      ;;
    --all)
      TARGET_MODE="all"
      shift
      ;;
    --repo)
      REPO_URL="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

SCRIPT_DIR=""
if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

TEMP_DIR=""
cleanup() {
  if [[ -n "${TEMP_DIR}" && -d "${TEMP_DIR}" ]]; then
    rm -rf "${TEMP_DIR}"
  fi
}
trap cleanup EXIT

SOURCE_DIR=""
if [[ -n "${SCRIPT_DIR}" && -f "${SCRIPT_DIR}/SKILL.md" ]]; then
  SOURCE_DIR="${SCRIPT_DIR}"
else
  if [[ -z "${REPO_URL}" ]]; then
    echo "Error: SKILL.md not found locally. Pass --repo https://github.com/<OWNER>/<REPO>.git or run from the cloned repo folder." >&2
    exit 1
  fi
  if ! command -v git >/dev/null 2>&1; then
    echo "Error: git is required to clone ${REPO_URL}." >&2
    exit 1
  fi
  TEMP_DIR="$(mktemp -d)"
  echo "Cloning ${REPO_URL}..."
  git clone --depth 1 "${REPO_URL}" "${TEMP_DIR}/${SKILL_NAME}"
  SOURCE_DIR="${TEMP_DIR}/${SKILL_NAME}"
fi

install_to() {
  local dest="$1"
  mkdir -p "$(dirname "${dest}")"
  rm -rf "${dest}"
  mkdir -p "${dest}"
  cp "${SOURCE_DIR}/SKILL.md" "${dest}/SKILL.md"
  cp "${SOURCE_DIR}/CHATGPT_INSTRUCTIONS.md" "${dest}/CHATGPT_INSTRUCTIONS.md"
  cp "${SOURCE_DIR}/README.md" "${dest}/README.md"
  if [[ -f "${SOURCE_DIR}/LICENSE" ]]; then
    cp "${SOURCE_DIR}/LICENSE" "${dest}/LICENSE"
  fi
  cp -R "${SOURCE_DIR}/references" "${dest}/references"
  echo "Installed ${SKILL_NAME} -> ${dest}"
}

case "${TARGET_MODE}" in
  claude)
    install_to "${HOME}/.claude/skills/${SKILL_NAME}"
    ;;
  codex)
    install_to "${HOME}/.agents/skills/${SKILL_NAME}"
    ;;
  project)
    install_to "$(pwd)/.claude/skills/${SKILL_NAME}"
    install_to "$(pwd)/.agents/skills/${SKILL_NAME}"
    ;;
  all)
    install_to "${HOME}/.claude/skills/${SKILL_NAME}"
    install_to "${HOME}/.agents/skills/${SKILL_NAME}"
    ;;
esac

echo ""
echo "Done! Restart Claude Code or Codex (or start a new chat) to activate '${SKILL_NAME}'."
echo "For ChatGPT Custom GPT / Projects, paste CHATGPT_INSTRUCTIONS.md and upload references/*.md."
