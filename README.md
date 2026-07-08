# deviation-research

制造业生产流程偏差分析的通用化研究 → 学术论文。

## 目标
- 从工厂偏差分析场景蒸馏通用、可泛化的研究问题
- 在公开数据集上验证方法
- 投稿交叉应用类期刊（ESWA / Technometrics / IEEE TII / Computers & Industrial Engineering 等）

## 来源与边界
本项目灵感来自作者参与的工厂项目，但**不使用任何公司数据/资源/截图/schema**，仅沉淀抽象问题与通用方法。任何业务侧内容必须脱敏后才可写入 `01_context/industry_notes/`。

## 快速开始
```bash
make setup       # 创建 Python 环境
make download    # 下载公开数据集（待 selection 后填充）
make reproduce   # 复现全部实验
```

## 目录总览
| 目录 | 职责 |
| --- | --- |
| `01_context/` | 业务问题蒸馏（去标识化） |
| `02_literature/` | 文献调研，4 角度并行 |
| `03_datasets/` | 候选公开数据集，原始数据在 `_external/` 不入库 |
| `04_methods/` | 方法原型（baseline + proposed） |
| `05_experiments/` | 实验配置与运行归档 |
| `06_paper/` | 论文写作 |
| `src/` | 共用库代码 |
| `notebooks/` | 探索性分析 |
| `scripts/` | 一键入口脚本 |
| `tests/` | 单元测试 |
| `docs/` | ADR 决策记录、跨 Agent 协作日志、图 |
| `env/` | 环境定义 |

## 当前阶段
早期调研与方向聚类。详见 `ROADMAP.md`。

## AI Agent 协作
本项目支持多 Agent 工具协作（Claude Code / Codex / Hermes 等）。
- 统一约定：`AGENTS.md`
- Claude Code 专属：`CLAUDE.md`
- 协作日志：`docs/agents/log.md`
- 目录认领：`docs/agents/claims.md`
