# 02 根因 / 因果归因 — 调研笔记

## 子领域
- 因果发现：PC, FCI, GES, NOTEARS（连续优化因果图）
- 因果归因：反事实推理、干预分析
- 系统运维 RCA：因果图 + 告警归因（如 CaRiNG, MicroRCA）
- 可解释 ML：SHAP, LIME 在偏差归因上的应用

## 与本项目对齐
- 多环节链路天然适合 DAG 建模
- 偏差源头 = 因果路径上的责任分摊
- 局限：公开数据集是否带因果 ground truth

## 候选数据集
Bosch（多工站表格，可构造因果图假设）、Tennessee Eastman（已知工艺结构）
