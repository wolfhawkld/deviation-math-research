# 05_experiments — 实验配置与运行归档

## 结构
- `configs/` — YAML 实验配置（命名：`{dataset}_{method}_{tag}.yaml`）
- `runs/` — 单次运行归档（命名：`{YYYYMMDD}-{hash}-{tag}/`），不入库
- `figures/` — 实验产出的图
- `comparisons.md` — 横向对比表

## 运行约定
```bash
bash scripts/run_experiment.sh configs/secom_b2_v1.yaml
```
每次运行在 `runs/` 下生成一个目录，包含：`config.yaml`（快照）、`metrics.json`、`log.txt`、`figures/`。

## 评估指标
见 `04_methods/ablation.md`。
