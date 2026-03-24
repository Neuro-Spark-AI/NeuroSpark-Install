#!/usr/bin/env bash
set -euo pipefail

PACKAGE_SOURCE="${PACKAGE_SOURCE:-neurospark-coder}"

need_cmd() {
  local cmd="$1"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "Missing required command: $cmd" >&2
    exit 1
  fi
}

need_cmd curl
need_cmd node
need_cmd npm

if ! command -v claude >/dev/null 2>&1; then
  echo "Installing Claude Code via the official installer..."
  curl -fsSL https://claude.ai/install.sh | bash
else
  echo "Claude Code already installed."
fi

echo "Installing neurospark-coder from: $PACKAGE_SOURCE"
npm install -g "$PACKAGE_SOURCE"

echo
echo "Installation complete."
echo
echo "Next steps:"
echo "  export OPENAI_API_KEY=\"your-neurospark-api-key\""
echo "  neurospark-coder --model neurospark/GLM5-FP8"
echo
echo "If you only want to verify the proxy:"
echo "  PROXY_ONLY=true neurospark-coder"
