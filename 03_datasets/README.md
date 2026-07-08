# 03_datasets — 候选公开数据集

## 用途
管理候选数据集的元信息、加载脚本、样例。**原始数据不入库**，统一放 `_external/`（已 gitignore）。

## 选型标准
1. 公开可下载、许可允许研究使用
2. 与 `01_context/process_model.md` 工艺环节可对齐
3. 含偏差/异常/故障 ground truth 或可构造
4. 模态覆盖 ≥ 2 种（见 `01_context/data_modalities.md`）

## 当前候选
| 数据集 | 模态 | 工艺对齐 | 用途 | 状态 |
| --- | --- | --- | --- | --- |
| SECOM (UCI) | 多变量表格 | 半导体晶圆 | 异常/SPC | 候选 |
| Bosch Production Line (Kaggle) | 多工站表格 | 多工站串联 | 端到端溯源 | 候选 |
| Tennessee Eastman | 多变量时序 | 化工连续过程 | SPC/故障诊断 | 候选 |
| PHM 各年挑战 | 传感器时序 | 装备退化 | 时序异常+RUL | 候选 |
| SWaT / WADI | 多变量时序 | 水处理工控 | 多工站时序异常 | 候选 |
| BPI Challenge | 事件日志 | 流程合规 | 流程挖掘 | 候选 |
| CWRU Bearing | 振动信号 | 装备监测 | 信号类偏差 | 备选 |
| HAI | 工控时序 | 工控系统 | 安全类偏差 | 备选 |

详见 `candidates.md`，最终选型见 `selection.md`。

## 工作流
1. `candidates.md` 完整列出 + 评估
2. `selection.md` 锁定 2–3 个，说明对齐工艺环节与互补性
3. 每个被选数据集建子目录：`README.md` + `download.sh` + `sample.csv`（小样例可入库）
4. 在 `src/data/` 实现加载器，跑通 EDA notebook
