# AGENTS.md — 跨 AI Agent 协作约定

本文件供所有 AI Agent 工具（Claude Code、Codex、Hermes Agent、Cursor 等）共享阅读。
目标：让不同 Agent 在同一项目里保持一致的行为约定，避免互相覆盖与重复劳动。

## 项目身份
- 名称：deviation-research
- 目标：从制造业偏差分析场景蒸馏通用研究问题 → 公开数据实验 → 学术论文
- 当前阶段：早期调研与方向聚类（详见 `ROADMAP.md`）
- 投稿目标：交叉应用类期刊（ESWA / Technometrics / IEEE TII / Comp. & Ind. Eng.）

## 目录语义（必须遵守）
| 目录 | 用途 | 是否可写入 |
| --- | --- | --- |
| `01_context/` | 业务问题蒸馏，仅放脱敏后内容 | 是，但需自查脱敏 |
| `02_literature/` | 文献调研，4 角度并行 | 是 |
| `03_datasets/` | 公开数据集元信息与加载脚本 | 是；原始数据入 `_external/`（不入库） |
| `04_methods/` | 方法原型 | 是 |
| `05_experiments/` | 实验配置与运行归档 | 是；`runs/` 单次运行不入库 |
| `06_paper/` | 论文写作 | 是 |
| `src/` | 共用库代码 | 是 |
| `notebooks/` | 探索分析 | 是 |
| `scripts/` | 一键入口 | 是 |
| `tests/` | 单元测试 | 是 |
| `docs/decisions/` | ADR 决策记录 | 是 |
| `docs/agents/` | 跨 Agent 协作日志与认领 | 是 |

## 跨 Agent 协作规则
1. **写日志**：任何 Agent 完成有意义的变更后，向 `docs/agents/log.md` 追加一条记录（日期、Agent 名、动作摘要、影响范围）。
2. **写 ADR**：重要决策写入 `docs/decisions/NNNN-title.md`，编号递增。
3. **避免冲突**：若某 Agent 正在深度编辑某目录，在 `docs/agents/claims.md` 声明；其他 Agent 不直接修改该目录。
4. **共享 bib**：所有文献引用统一写入 `02_literature/refs.bib`，不要在 `06_paper/` 重复建 bib。
5. **代码风格**：UTF-8、LF；Python 用 ruff + black；Shell 用 shfmt；YAML 用 2 空格。
6. **提交前自查**：跑 `make check`（若有 Makefile）。

## 禁止行为
- ❌ 写入任何公司真实数据、schema、截图、客户名、内部代号
- ❌ 在仓库里直接提交大型数据集（>1MB）—— 放 `03_datasets/_external/` 并 gitignore
- ❌ 在 main 分支直接 push（如启用 git 远端）
- ❌ 创建与 `02_literature/refs.bib` 重复的 bib 文件
- ❌ 删除其他 Agent 写入的 ADR 或日志条目

## 各工具特化配置
- Claude Code：见 `CLAUDE.md`
- Codex：见 `.codex/`（如存在）
- Hermes Agent：见 `hermes.config.*`（如存在）
- Cursor：见 `.cursorrules`（如存在）

新工具接入时，在本节追加一行说明其配置入口即可。
