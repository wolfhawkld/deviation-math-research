# CLAUDE.md — Claude Code 项目协作约定

本文件为 Claude Code 提供项目上下文。其他 AI Agent 工具（Codex、Hermes、Cursor 等）请阅读 `AGENTS.md`，两者保持一致。

## 项目概要
- 项目：制造业生产流程偏差分析的通用化研究 → 学术论文
- 来源：作者公司工厂项目（**不使用任何公司数据/资源**，仅蒸馏通用问题）
- 阶段：早期调研与方向聚类（详见 `ROADMAP.md`）
- 目标投稿：交叉应用类期刊（ESWA / Technometrics / IEEE TII / Comp. & Ind. Eng.）

## 协作约定（与 AGENTS.md 一致）
- 任何涉及公司业务的内容必须先脱敏，写入 `01_context/industry_notes/` 前自查
- 原始数据不入库，统一放 `03_datasets/_external/`（已 gitignore）
- 文献引用统一写入 `02_literature/refs.bib`
- 重要决策写 ADR：`docs/decisions/NNNN-title.md`
- 完成有意义变更后，在 `docs/agents/log.md` 追加一条记录

## 常用命令
```bash
make setup        # 创建 Python 环境
make download     # 下载公开数据集
make check        # lint + format 检查
make test         # 跑测试
make reproduce    # 复现实验
```

## Claude Code 特有
- 使用 `mcp__dataPro-search__dataPro_search` 检索中文学术文献（CNKI/万方/维普）与综合事实
- 使用 `WebSearch` 检索英文文献与公开数据集
- 使用 `TaskCreate` 跟踪多步任务进度
- 写代码前先 `Read` 目标文件确认风格

## 当前阶段重点
M1：业务蒸馏 + 文献初扫。下一步动作见 `ROADMAP.md`。
