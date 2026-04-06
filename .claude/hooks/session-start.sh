#!/bin/bash
set -euo pipefail

# Only run in remote Claude Code on the web environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo "=== AppForge Session Start ===" >&2

# Validate spec-driven development directory structure
REQUIRED_DIRS=(
  "specs/features"
  "specs/architecture"
  "specs/api"
)

for dir in "${REQUIRED_DIRS[@]}"; do
  if [ ! -d "${CLAUDE_PROJECT_DIR}/${dir}" ]; then
    echo "Creating missing directory: ${dir}" >&2
    mkdir -p "${CLAUDE_PROJECT_DIR}/${dir}"
  fi
done

echo "Spec directories ready." >&2

# If package.json exists, install Node.js dependencies
if [ -f "${CLAUDE_PROJECT_DIR}/package.json" ]; then
  echo "Installing Node.js dependencies..." >&2
  cd "${CLAUDE_PROJECT_DIR}"
  npm install
  echo "Node.js dependencies installed." >&2
fi

# If pyproject.toml or requirements.txt exists, install Python dependencies
if [ -f "${CLAUDE_PROJECT_DIR}/pyproject.toml" ]; then
  echo "Installing Python dependencies (pyproject.toml)..." >&2
  cd "${CLAUDE_PROJECT_DIR}"
  pip install -e ".[dev]" --quiet 2>/dev/null || pip install -e . --quiet
  echo "Python dependencies installed." >&2
elif [ -f "${CLAUDE_PROJECT_DIR}/requirements.txt" ]; then
  echo "Installing Python dependencies (requirements.txt)..." >&2
  cd "${CLAUDE_PROJECT_DIR}"
  pip install -r requirements.txt --quiet
  echo "Python dependencies installed." >&2
fi

echo "=== Session Start Complete ===" >&2
