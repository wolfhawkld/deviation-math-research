# docs/agents — 跨 Agent 协作

## 文件
- `log.md` — 协作日志（每次有意义的变更追加一条）
- `claims.md` — 目录认领清单（避免冲突）

## 各 Agent 工具的配置入口
- Claude Code：`/CLAUDE.md`（项目根）
- Codex：`/.codex/` 或 `codex.md`（项目根，按 Codex 当前约定）
- Hermes Agent：`/hermes.config.*` 或 `HERMES.md`（按 Hermes 约定）
- Cursor：`/.cursorrules` 或 `.cursor/rules/*.mdc`

新工具接入：在 `AGENTS.md` 的"各工具特化配置"节追加一行，并在此文件登记配置入口路径。

## 协作流程示意
1. Agent A 启动工作 → 读 `AGENTS.md` → 必要时在 `claims.md` 认领目录
2. Agent A 完成变更 → 在 `log.md` 追加一条 → 释放认领
3. Agent B 启动 → 读 `AGENTS.md` + `log.md`（了解上下文） + `claims.md`（避免冲突）
4. 重大决策 → 写 ADR 到 `docs/decisions/`
