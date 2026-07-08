# Claude Code 接入腾讯云 Tokenhub GLM-5.2 配置说明

> 用于在 Claude Code CLI 中将后端模型切换为腾讯云 Tokenhub 订阅的 GLM-5.2（1M 上下文）。
> 本文档仅含配置结构与占位符，**不含任何真实 token**。每个人需使用自己账号生成的 token。

---

## 1. 概述

- **模型**：`glm-5.2[1m]`（智谱 GLM-5.2，1M 上下文窗口）
- **接入方式**：腾讯云 **Tokenhub**（模型聚合网关）作为 Anthropic 兼容端点
- **端点**：`https://tokenhub.tencentmaas.com`
- **协议**：Anthropic Messages API 兼容（Claude Code 通过 `ANTHROPIC_BASE_URL` + `ANTHROPIC_AUTH_TOKEN` 接入）
- **Claude Code 版本**：2.1.150（路径示例：`/home/<user>/.local/bin/claude150`）

通过把 Claude Code 的 API 端点指向 Tokenhub，并把所有 `ANTHROPIC_DEFAULT_*_MODEL` 环境变量统一设为 `glm-5.2[1m]`，Claude Code 在内部所有调用（主模型、子代理、Opus/Sonnet/Haiku 槽位）都会落到 GLM-5.2。

---

## 2. 前置条件

1. 安装 Claude Code CLI（v2.1.x）
2. 拥有腾讯云账号并开通 **Tokenhub** 服务
3. 在 Tokenhub 控制台订阅 **GLM-5.2** 模型，获取 API Token（形如 `sk-xxxxxxxxxxxx`）
4. （可选）安装 `claude150` 启动脚本到 `~/.local/bin/`

---

## 3. 配置方式 A：直接写 `~/.claude/settings.json`

最简单的方式。打开 `~/.claude/settings.json`，按以下结构填写：

```json
{
  "model": "glm-5.2[1m]",
  "effortLevel": "high",
  "env": {
    "ANTHROPIC_AUTH_TOKEN": "sk-你的TokenhubToken",
    "ANTHROPIC_BASE_URL": "https://tokenhub.tencentmaas.com",
    "ANTHROPIC_MODEL": "glm-5.2[1m]",
    "ANTHROPIC_DEFAULT_OPUS_MODEL": "glm-5.2[1m]",
    "ANTHROPIC_DEFAULT_SONNET_MODEL": "glm-5.2[1m]",
    "ANTHROPIC_DEFAULT_HAIKU_MODEL": "glm-5.2[1m]",
    "CLAUDE_CODE_SUBAGENT_MODEL": "glm-5.2[1m]",
    "CLAUDE_CODE_AUTO_COMPACT_WINDOW": "1000000",
    "ENABLE_TOOL_SEARCH": "false"
  }
}
```

重启 Claude Code 即可生效。

### 关键字段说明

| 字段 | 作用 |
| --- | --- |
| `model` | 顶层默认模型 |
| `ANTHROPIC_BASE_URL` | API 网关地址，指向 Tokenhub |
| `ANTHROPIC_AUTH_TOKEN` | Tokenhub 颁发的 token，**不要外泄** |
| `ANTHROPIC_MODEL` | 主对话模型 |
| `ANTHROPIC_DEFAULT_OPUS_MODEL` / `SONNET_MODEL` / `HAIKU_MODEL` | Claude Code 内部按角色分派模型时使用的槽位；全部统一到 GLM-5.2 |
| `CLAUDE_CODE_SUBAGENT_MODEL` | 子代理（Task 工具）使用的模型 |
| `CLAUDE_CODE_AUTO_COMPACT_WINDOW` | 自动压缩阈值，1M 上下文设为 1000000 |
| `ENABLE_TOOL_SEARCH` | 是否启用工具搜索发现，这里设 `false` |
| `effortLevel` | 推理投入度，可选 `low` / `medium` / `high` |

---

## 4. 配置方式 B：多 Profile 切换（推荐）

如果你需要在多个后端（Tokenhub / Anthropic 官方 / 火山方舟 等）之间切换，用 profile 机制更干净。

### 目录结构

```
~/.claude/
├── settings.json              # 当前激活的配置（被 profile 覆盖写入）
├── model-profiles/
│   ├── .current               # 当前 profile 名（一行文本）
│   ├── tencent-tokenhub.json  # Profile 定义
│   ├── anthropic-company.json # 其他后端示例
│   ├── ark-personal.json
│   └── secrets/               # 每个 profile 的真实 token（不入库、不分享）
│       ├── tencent-tokenhub.env
│       ├── anthropic-company.env
│       └── ark-personal.env
```

### Profile 定义文件：`tencent-tokenhub.json`

```json
{
  "name": "tencent-tokenhub",
  "description": "Tencent Cloud Tokenhub subscription profile; glm-5.2 with 1M context window.",
  "requiresRestart": true,
  "command": "/home/<user>/.local/bin/claude150",
  "envStrategy": "settings",
  "envFile": "~/.claude/model-profiles/secrets/tencent-tokenhub.env",
  "settings": {
    "model": "glm-5.2[1m]",
    "env": {
      "ANTHROPIC_AUTH_TOKEN": null,
      "ANTHROPIC_BASE_URL": null,
      "ANTHROPIC_MODEL": null,
      "ANTHROPIC_DEFAULT_OPUS_MODEL": null,
      "ANTHROPIC_DEFAULT_SONNET_MODEL": null,
      "ANTHROPIC_DEFAULT_HAIKU_MODEL": null,
      "CLAUDE_CODE_SUBAGENT_MODEL": null,
      "CLAUDE_CODE_AUTO_COMPACT_WINDOW": null,
      "ENABLE_TOOL_SEARCH": null
    }
  }
}
```

- `envStrategy: "settings"`：把 env 注入到 `settings.json` 的 `env` 块
- `envFile`：指向存放真实 token 的 env 文件（每个键值对一行）
- `settings.env` 中的 `null` 值表示"由 envFile 提供该键"

### Token 文件：`secrets/tencent-tokenhub.env`

```env
ANTHROPIC_AUTH_TOKEN=sk-你的token
ANTHROPIC_BASE_URL=https://tokenhub.tencentmaas.com
ANTHROPIC_MODEL=glm-5.2[1m]
ANTHROPIC_DEFAULT_OPUS_MODEL=glm-5.2[1m]
ANTHROPIC_DEFAULT_SONNET_MODEL=glm-5.2[1m]
ANTHROPIC_DEFAULT_HAIKU_MODEL=glm-5.2[1m]
CLAUDE_CODE_SUBAGENT_MODEL=glm-5.2[1m]
CLAUDE_CODE_AUTO_COMPACT_WINDOW=1000000
ENABLE_TOOL_SEARCH=false
```

### 切换 Profile

把 profile 名写入 `~/.claude/model-profiles/.current`：

```
tencent-tokenhub
```

然后用 `claude150` 启动脚本（或对应 profile 的 `command`）启动 Claude Code，它会读取 `.current` 并把对应 profile 的 env 合并到 `settings.json`。

---

## 5. 验证

启动 Claude Code 后，在会话中输入：

```
/status
```

应看到模型显示为 `glm-5.2[1m]`，1M 上下文。

或直接问一句：

```
你当前是哪个模型？
```

回复中应包含 `glm-5.2`。

---

## 6. 注意事项

1. **Token 安全**：`secrets/*.env` 与 `settings.json` 中的 `ANTHROPIC_AUTH_TOKEN` 是个人凭证，不要提交到 git、不要截图分享。建议在 `~/.gitignore` 全局忽略 `~/.claude/model-profiles/secrets/`。
2. **1M 上下文成本**：GLM-5.2 的 1M 窗口按 token 计费，长对话成本会显著高于默认 200K。可在 `CLAUDE_CODE_AUTO_COMPACT_WINDOW` 调低阈值（如 `200000`）让 Claude Code 提前压缩。
3. **子代理模型**：若不设 `CLAUDE_CODE_SUBAGENT_MODEL`，子代理可能落到默认 Haiku 槽位；这里全部统一为 GLM-5.2，避免行为不一致。
4. **MCP 服务器**：Claude Code 的 MCP 工具（如 `dataPro-search`）与模型后端独立配置，切换 GLM 不影响 MCP；但 MCP 工具的可用性取决于 `~/.claude.json` 中的 `mcpServers` 配置。
5. **降级回 Anthropic**：临时切回官方 Claude，可把 `.current` 改为对应 profile 名（如 `anthropic-company`），或直接覆盖 `settings.json` 为 `settings.json.anthropic` 的内容。
6. **模型行为差异**：GLM-5.2 与 Claude 在工具调用、长上下文召回、代码风格上有差异；某些 Anthropic 专属特性（如 prompt caching beta header）在 Tokenhub 网关上可能不被透传。

---

## 7. 故障排查

| 现象 | 可能原因 | 处理 |
| --- | --- | --- |
| 启动报 401 | token 失效或填错 | 在 Tokenhub 控制台重新生成 token |
| 模型名报错 `unknown model` | `ANTHROPIC_MODEL` 写错 | 确认是 `glm-5.2[1m]`，方括号与 `1m` 不能省 |
| 上下文被截断到 200K | `CLAUDE_CODE_AUTO_COMPACT_WINDOW` 未设 | 显式设为 `1000000` |
| 子代理仍用 Claude | `CLAUDE_CODE_SUBAGENT_MODEL` 未设 | 显式设为 `glm-5.2[1m]` |
| 切换 profile 不生效 | 未重启 | profile 要求 `requiresRestart: true`，需退出再启动 |

---

## 8. 最小可用配置（一张表）

| 项 | 值 |
| --- | --- |
| Base URL | `https://tokenhub.tencentmaas.com` |
| Model | `glm-5.2[1m]` |
| Auth | Tokenhub 颁发的 `sk-...` token |
| 上下文 | 1,000,000 tokens |
| 推荐投入度 | `high` |
| 必设环境变量 | `ANTHROPIC_AUTH_TOKEN`、`ANTHROPIC_BASE_URL`、`ANTHROPIC_MODEL`、3 个 `ANTHROPIC_DEFAULT_*_MODEL`、`CLAUDE_CODE_SUBAGENT_MODEL` |

---

_本文档仅含配置结构。各人使用自己账号生成的 token，不要共享 token。_
