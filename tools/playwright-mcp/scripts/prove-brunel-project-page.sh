#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../../../config/load-system-env.sh
source "$SCRIPT_DIR/../../../config/load-system-env.sh"

OUTPUT_DIR="${PLAYWRIGHT_MCP_PROOF_OUTPUT_DIR:-${PLAYWRIGHT_MCP_OUTPUT_DIR:-$AI_SYSTEM_ROOT/output/playwright-mcp}/proof-brunel-project-page}"
mkdir -p "$OUTPUT_DIR"

export PLAYWRIGHT_MCP_PROOF_OUTPUT_DIR="$OUTPUT_DIR"
export PLAYWRIGHT_MCP_CDP_ENDPOINT="${PLAYWRIGHT_MCP_CDP_ENDPOINT:-${BRUNEL_BROWSER_URL:-}}"

exec node "$SCRIPT_DIR/prove-brunel-project-page.js"
