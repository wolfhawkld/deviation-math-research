# Roadmap

里程碑跟踪。日期为相对周次（W1 = 项目启动周）。

## M1 — 业务蒸馏 + 文献初扫（W1–W2）
- [ ] `01_context/problem_statement.md` 定稿
- [ ] `01_context/process_model.md` 抽象工艺链（原料→加工→制备→封装→质检）
- [ ] `01_context/deviation_taxonomy.md` 偏差类型假设聚类
- [ ] `01_context/data_modalities.md` 各环节数据模态抽象
- [ ] `02_literature/` 4 角度各 10–15 篇关键文献
- [ ] `02_literature/cross_cutting.md` 交叉点初稿

## M2 — 方向聚类（W3）
- [ ] `02_literature/synthesis.md` 给出 1–2 个主线推荐
- [ ] `docs/decisions/0001-research-direction.md` ADR 定方向
- [ ] `06_paper/venue_candidates.md` 锁定目标期刊

## M3 — 数据集锁定（W3–W4）
- [ ] `03_datasets/candidates.md` 完整清单
- [ ] `03_datasets/selection.md` 选定 2–3 个并说明对齐工艺环节
- [ ] 加载脚本跑通，样例 EDA notebook

## M4 — Baseline + 首轮实验（W5–W8）
- [ ] `04_methods/01_baseline/` 至少 2 个 baseline
- [ ] `05_experiments/comparisons.md` 初版对比表
- [ ] `04_methods/ablation.md` 设计消融

## M5 — 提议方法 + 写作（W9+）
- [ ] `04_methods/02_proposed/` 完整
- [ ] `06_paper/outline.md` 定稿
- [ ] 各 section 初稿 → 投稿

## 风险与待解
- 候选数据集与抽象工艺链的环节对齐程度（决定泛化性论证强度）
- 4 角度如何收敛为单一主线而不失新意
- 是否需要补充 1 个真实可公开的小型案例数据
