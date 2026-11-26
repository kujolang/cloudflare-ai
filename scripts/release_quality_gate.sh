#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
KUJO_BIN="${KUJO_BIN:-$(command -v kujo)}"
AI_SDK_ROOT="${AI_SDK_ROOT:-$ROOT/kennel_packages/ai-sdk}"
if [[ -f "$AI_SDK_ROOT/src/ai_sdk.kujo" ]]; then
  export KUJO_MODULE_PATH="$AI_SDK_ROOT${KUJO_MODULE_PATH:+:$KUJO_MODULE_PATH}"
fi
cd "$ROOT"
"$KUJO_BIN" test-run tests/native_tests.kujo
"$KUJO_BIN" test-run tests/driver_tests.kujo
echo "Cloudflare Workers AI offline release gate: PASS"
