#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

CONFIG="${1:-05_experiments/configs/default.yaml}"
echo "[run] 配置: $CONFIG"
echo "[run] 待 src/ 实现后接入：python -m src.eval.run --config \"$CONFIG\""
