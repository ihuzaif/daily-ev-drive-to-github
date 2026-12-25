#!/usr/bin/env bash
set -euo pipefail

SKILL_DIR="${HOME}/.gemini/config/skills/daily-ev-drive-to-github"
mkdir -p "${SKILL_DIR}"

SKILL_URL="https://raw.githubusercontent.com/ihuzaif/daily-ev-drive-to-github/main/SKILL.md"
DEST_FILE="${SKILL_DIR}/SKILL.md"

echo "Installing daily-ev-drive-to-github skill..."
curl -fsSL "${SKILL_URL}" -o "${DEST_FILE}"
echo "Installed to: ${DEST_FILE}"
echo "Start a new Antigravity conversation and ask: 'run my daily EV GitHub commit'"
