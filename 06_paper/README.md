# 06_paper — 论文写作

## 子目录
- `sections/` — 按 section 拆分的 markdown
- `figures/` — 论文用图（与 `05_experiments/figures/` 区分：此处是终稿版）
- `tables/` — 论文用表

## 关键文件
- `venue_candidates.md` — 候选期刊/会议
- `outline.md` — 论文大纲

## 引用
统一使用 `02_literature/refs.bib`（软链接或相对引用），不要在此目录重复建 bib。

## 写作流程
1. `venue_candidates.md` 锁定目标
2. `outline.md` 定 section 大纲
3. 各 section 在 `sections/` 并行起草
4. 终稿汇总为单文件（投稿时按期刊模板转 docx/latex）
