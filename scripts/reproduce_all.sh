#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "[reproduce] 占位脚本，待实验流程稳定后填充"
echo "[reproduce] 预期流程：依次跑 configs/ 下所有配置 → 汇总到 comparisons.md"
