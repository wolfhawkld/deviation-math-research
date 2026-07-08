#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "[setup] 创建 Python 虚拟环境..."
python -m venv env/.venv
# shellcheck disable=SC1091
source env/.venv/bin/activate

echo "[setup] 安装依赖..."
pip install --upgrade pip
pip install -r env/requirements.txt

echo "[setup] done. 激活：source env/.venv/bin/activate"
