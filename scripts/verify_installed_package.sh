#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"; KUJO_BIN="${KUJO_BIN:-$(command -v kujo)}"; KERNEL="${KENNEL_SCRIPT:-$ROOT/../kennel/kennel.kujo}"; REF="${CLOUDFLARE_REF:-v0.1.1}"; CLEAN="$(mktemp -d "${TMPDIR:-/tmp}/kujo-cloudflare_ai-installed.XXXXXX")"; trap 'rm -rf "$CLEAN"' EXIT; cd "$CLEAN"
"$KUJO_BIN" run "$KERNEL" --interpreter -- init --name cloudflare_ai-installed --project-dir "$CLEAN"
"$KUJO_BIN" run "$KERNEL" --interpreter -- add github:kujolang/cloudflare-ai@"$REF" --alias cloudflare_ai --project-dir "$CLEAN"
"$KUJO_BIN" run "$KERNEL" --interpreter -- install --project-dir "$CLEAN"; "$KUJO_BIN" run "$KERNEL" --interpreter -- install --project-dir "$CLEAN"; "$KUJO_BIN" run "$KERNEL" --interpreter -- validate --project-dir "$CLEAN"
(cd "$CLEAN" && KUJO_MODULE_PATH="$CLEAN/kennel_packages/cloudflare_ai:$CLEAN/kennel_packages/ai-sdk" "$KUJO_BIN" test-run "$CLEAN/kennel_packages/cloudflare_ai/tests/installed_consumer_smoke.kujo")
echo "Installed-package Kennel smoke: PASS"
