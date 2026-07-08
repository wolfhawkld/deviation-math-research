# 02_literature — 文献调研

## 用途
4 个角度并行调研，最终在 `synthesis.md` 收敛出研究主线。

## 4 个角度
| 子目录 | 角度 | 关键词 |
| --- | --- | --- |
| `01_timeseries_spc/` | 时序异常 / SPC | statistical process control, deep SPC, multivariate anomaly detection, control chart |
| `02_rootcause_causal/` | 根因 / 因果归因 | root cause analysis, causal discovery, attribution, fault diagnosis |
| `03_process_mining/` | 流程挖掘 / 事件日志 | process mining, conformance checking, event log, Petri net |
| `04_llm_rca/` | LLM 驱动的偏差分析 | LLM agent, root cause analysis, log anomaly, reasoning |

## 工作流
1. 每个角度先列 10–15 篇关键文献（含 1–2 篇综述）
2. 每篇记录：问题、方法、数据、可迁移点、与本项目的差异
3. 跨角度交叉点写入 `cross_cutting.md`
4. 在 `synthesis.md` 给出主线推荐

## 共享 bib
所有引用统一写入 `refs.bib`。引用 key 格式：`firstauthor2024shorttitle`。

## 检索工具建议
- 中文文献：`mcp__dataPro-search__dataPro_search`（CNKI/万方/维普）
- 英文文献：`WebSearch` + Google Scholar / arXiv / Semantic Scholar
