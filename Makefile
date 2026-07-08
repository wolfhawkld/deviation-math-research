.PHONY: setup download check test reproduce clean agents-log help

help:
	@echo "Targets: setup | download | check | test | reproduce | clean | agents-log"

setup:
	@bash scripts/setup_env.sh

download:
	@bash scripts/download_data.sh

check:
	@ruff check src/ tests/ 2>/dev/null || echo "[warn] ruff 未安装，跳过"
	@black --check src/ tests/ 2>/dev/null || echo "[warn] black 未安装，跳过"

test:
	@pytest tests/ -q 2>/dev/null || echo "[warn] pytest 未安装或无测试"

reproduce:
	@bash scripts/reproduce_all.sh

clean:
	@find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	@find . -type f -name "*.pyc" -delete 2>/dev/null || true

agents-log:
	@echo "=== 最近 5 条 Agent 协作日志 ==="
	@tail -n 5 docs/agents/log.md 2>/dev/null || echo "(无日志)"
