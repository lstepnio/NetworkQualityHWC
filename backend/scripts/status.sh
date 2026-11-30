#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
echo "FisionTV+ repository status"
git -C "$ROOT" status --short --branch
echo "Shared contract: $ROOT/contract"
test "$(readlink "$ROOT/backend/contract")" = "../contract"
if command -v gh >/dev/null 2>&1; then
  gh run list -R lstepnio/NetworkQualityHWC --branch main --limit 5
  gh pr list -R lstepnio/NetworkQualityHWC --state open
fi
