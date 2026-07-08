#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "[download] 委托给 03_datasets/_external/download.sh"
bash 03_datasets/_external/download.sh "$@"
