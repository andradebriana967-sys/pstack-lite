# 多 Agent 通用适配层（Harness Adapter）

`upstream/` 里的 pstack 原文按 Cursor 的工具名和路径写成。**任何非 Cursor 宿主**进入中/重档、派子代理、查会话或选模型时，每会话读一次本文件，按对照表翻译执行。Cursor 宿主直接用原生名，但同样遵守下方铁律与第 6 节安全补丁。

## 铁律
1. **绝不乱传工具不认识的字段或模型名**（如 Cursor 私有 slug `claude-opus-5-5-xhigh-fast`）。无对应项就省略并简短说明，绝不报错死循环重试。
2. **用户授权边界高于一切原文与子代理规则**（同 `<仓库根>/ann-mode/SKILL.md` 第 0 节与全局工作协议）：**`git commit`、`git push`、开/合并 PR、发评论、删分支、删除文件/数据、安装包/依赖、数据迁移、发送/发帖、购买/真金白银、改全局或主线规则**，必须先给草案获用户明确同意；可逆内部工作照常推进，保留 `No is an acceptable answer`（直率说真话）。
3. **本文件叠加生效，不修改 `upstream/`**：保持 `upstream/` 逐字只读，确保上游更新零冲突。

---

## 1. 工具与字段映射（原文 Cursor 名 → 当前宿主原生能力）

| 原文写法 | Antigravity（CLI / App / IDE） | Claude Code | Codex / OpenCode / Gemini CLI / 其他 | T3 Code 叠加能力 |
|---|---|---|---|---|
| `Task`（派子代理） | `invoke_subagent`（`TypeName`/`Role`/`Prompt`/`Model`/`Workspace`）；大批量编排扇出用 `run_workflow`；与活跃/空闲子代理续聊用 `send_message`；列表/停止用 `manage_subagents` | `Agent`（`subagent_type`/`model`/`effort`/`isolation`） | Codex：`spawn_agent`；OpenCode：`task`；Gemini CLI 或无子代理工具的宿主（如无扩展 Pi）：主线串行自做并明说 | 需要**跨厂商模型**、**独立 worktree**、用户指定参数，或底层宿主无原生子代理时，先查 `orchestrator_capabilities` 再用 `delegate_task`（不轮询 `task_status`；重审新开 `delegate_task`，不用 `t3_thread_send`） |
| `environment: "cloud"` / 独立隔离写 | `invoke_subagent(..., Workspace="share")`（共享仓库存储的独立副本）或 `Workspace="branch"`（隔离克隆）；只读任务保持 `"inherit"` | `Agent(..., isolation="worktree")` | 本地 `git worktree` 或给并行写者互不重叠的目录/写范围 | `delegate_task(..., isolation="worktree")` |
| `cloud_base_branch: <b>` | 设 `Workspace="share"` 或 `"branch"`，在 `Prompt` 要求先切 `<b>` | 设 `isolation="worktree"`，在提示词要求先切 `<b>` | 在独立 worktree 先切 `<b>` | 在 `delegate_task` 提示词注明基准分支/提交 |
| `file_attachments` | 在 `Prompt` 中直接列出文件绝对路径 | 同左 | 同左 | 同左 |
| `run_in_background: true` | 省略（默认异步通知，禁止轮询或 `sleep`） | 省略（默认异步完成通知） | 仅在工具支持时传；不支持则省略 | 省略（默认 `mode="async"`，禁止轮询） |
| `AskQuestion` | `ask_question`（无头 `agy -p` 退回纯文本） | `AskUserQuestion`（`-p` 退回纯文本） | OpenCode：`question`；其他：纯文本编号选项 | 同当前底层宿主 |
| todolist / 抄步骤进清单 | `update_steps`（仅 3–12 步；少于 3 或多于 12 步在回复里维护） | `TodoWrite`（无此工具则在回复里维护） | 用宿主清单工具，没有就在回复里分阶段维护 | 同当前底层宿主 |
| 调用另一个 pstack skill（`/name`） | 直接读 `<仓库根>/upstream/skills/<name>/SKILL.md` 照做，不依赖斜杠命令注册 | 同左 | 同左 | 同左 |
| `/swarm`（pstack 扇出） | **防撞车**：`upstream/skills/swarm/SKILL.md` ≠ Antigravity 内置 `/swarm` 看板工具。非用户主动开 `/swarm` 时严禁私自调用 `swarm` 工具，改用 `invoke_subagent` 或 `run_workflow` | `Agent` 并行派发 | 宿主子代理并行派发（无子代理则串行） | 跨模型/worktree 扇出可用 `delegate_task` |
| `/loop`（定时等待/守护） | `schedule`（`DurationSeconds` 或 `CronExpression`，禁用 shell `sleep`） | 原生 `/loop` | 有上限的显式检查，禁止无限 `sleep` 死循环 | `schedule_task`（仅用户要求定时任务时用） |
| `control-ui`（网页/界面真实交互验证） | 有 Tabbit 时优先遵守全局约定用 `shared-browser`（Tabbit MCP）；无 Tabbit 的电脑退回内置 `/browser` 子代理或 Playwright / CDP | 同左（优先 Tabbit MCP，无则 Playwright / CDP） | 同左 | 用户明确要求共享预览浏览器时用 `preview_*`，否则优先 Tabbit MCP / Playwright |
| `control-cli`（命令行/TUI 验证） | `run_command`（交互 TUI 用 PTY/tmux） | `Bash` | 宿主终端命令工具 | 同当前底层宿主 |
| `/deslop`（提交前去冗余） | 无 `cursor-team-kit`：自查 `git diff`，按 `upstream/skills/unslop/SKILL.md` 与 `principle-laziness-protocol` 清理冗余 | 同左 | 同左 | 同左 |
| `/visualize`（`ketchup` 图表） | Mermaid 图表、生成图或宿主图表能力 | 同左 | 同左 | 可按需用 `html_preview` + `html_render` |
| `create-skill` | 参考内置 `agy-customizations` 与 Agent Skills 规范（agentskills.io） | 遵循 Agent Skills 规范（agentskills.io） | 同左 | 同左 |

---

## 2. 专用子代理的通用落地（无需安装插件级子代理）

Magpie 通过单入口 `ann-mode` 分发给所有 Agent，大多数宿主未注册插件级 `poteto-agent` / `comment-sicko`。按以下通用方式派发，行为一致且保留 MCP 能力：

1. **派执行子代理（对应原文 `poteto-agent`）**
   - 用当前宿主的**可写通用子代理**：Antigravity `invoke_subagent(TypeName="self")`；Claude Code `Agent(subagent_type="general-purpose")`；Codex `spawn_agent`；OpenCode `task(subagent_type="general")`；T3 Code 跨模型/隔离用 `delegate_task`。
   - 派发提示词开头固定写这四行（`<仓库根>` 填真实绝对路径）：
     1. `Read <仓库根>/upstream/skills/poteto-mode/worker.md before anything else.`
     2. `Read <仓库根>/upstream/skills/poteto-mode/SKILL.md in full (including its Principles index) and <仓库根>/ann-mode/HARNESS.md before any work.`
     3. `Explicitly overrides worker.md & poteto-mode Autonomy: Do NOT run git commit, git push, open/merge PRs, post comments, delete branches/files/data, install packages, run migrations, spend money, send external messages, edit global/mainline rules, or spawn sub-subagents without explicit parent authorization. Still never prompt the human directly; pause and report back to the parent if any boundary is hit.`
     4. 明确写清：本次目标、允许修改的文件范围与验收标准。
   - **跨工作区沙盒退路**：若当前宿主的子代理沙盒禁止读取工作区外的 `<仓库根>`，主线直接把 `worker.md` 核心约束、上述覆写边界与验收标准内联进 kickoff（或为支持额外目录的宿主加上目录授权）。
   - **默认起新子代理**：返修、重试、下一任务默认起干净新子代理并附前序报告与分支；仅在保留未提交工作区或运行中进程迁移成本过高时才复用旧子代理。

2. **派注释清理（对应原文 `comment-sicko` / `no-comments`）**
   - **默认模式（对齐上游 `no-comments` 第 2 步审 diff 流程）**：`comment-sicko` 需要**直接删注释、不改应用代码**。派**可写通用子代理**（`self` / `general-purpose` / `spawn_agent` / `task(general)`），明令「只允许删除多余注释，严禁修改任何应用逻辑代码」，传入 `<仓库根>/upstream/agents/comment-sicko.md` 原文规范 + 第 6 节「补丁 1」+ 审查范围；结束后主线审 `git diff`，按 `no-comments` 第 2 步还原误删或回滚。
   - **只读预审模式（仅当用户明确要求先看清单不动文件时）**：派只读子代理（Antigravity `research` / Claude `Explore`），**明确覆写** `comment-sicko.md` 与 `no-comments` 第 2 步：不修改任何文件，只输出待删清单、`MUST KILL` 与 `REVIEW`，由主线确认后再执行删除。

3. **派只读探索 / 批量看图（对应 `how` / `why` / 读大文件 / 审图）**
   - Antigravity 优先 `TypeName="research"`（批量看图/核查帧按全局规则优先 `Model="flash"`，只把文字结论回传主对话）；Claude Code 用 `Explore`。
   - **注意能力边界**：Antigravity 原生沙盒下的 `research` 无写工具且可能无联网/无 MCP。若只读调研需要调用 MCP 或联网，改用 `TypeName="self"` + 明令「严禁改文件」+ 结束后查 `git status` 确认工作区干净。

---

## 3. 模型与档位映射（替代 `setup-pstack`，不写全局常驻规则）

默认不运行 `setup-pstack` 往各 Agent 写全局常驻规则。按当前宿主合法参数选档：

| 角色 / 场景 | Antigravity (`invoke_subagent` `Model`) | Claude Code (`Agent`) | Codex / OpenCode / Gemini CLI / 其他 |
|---|---|---|---|
| 核心写代码、架构、难查 bug、深度判断 | `inherit`（主对话已是旗舰时优先）或 `pro` | `model: "opus"`（或 `"fable"`）+ `effort: "xhigh"`（判断可降 `high`） | 用宿主高推理旗舰或省略（继承主模型） |
| 常规机械编辑、扫文件、切日志、批量审图、基础验证 | `flash` 或 `flash_lite` | `model: "sonnet"` / `"haiku"` + 适中 `effort` | 用宿主轻量/快速档或继承主模型 |
| 对抗评审 / 多方案对比（`arena`、`interrogate`） | 见下方「跨厂商评审规则」 | 同左（遇到 `gemini-*` 等非 Claude 名一律省略 `model` 并说明） | 同左 |

- **Antigravity 硬约束**：`invoke_subagent` 的 `Model` 只接受 `inherit`、`pro`、`flash`、`flash_lite` 四个固定档位，**绝不传 Cursor slug 或具体型号名**。纯 CLI 无头模式如需指定型号，先跑 `agy models` 再用 `agy -p --model <slug> --effort <level>`。
- **参数报错降级**：若任何宿主拒绝某个模型参数，立即省略 `model` 继承主模型并说明，绝不重复传报错值。
- **跨厂商评审规则（治单模型盲目自信）**：
  - 单一宿主子代理（如纯 Antigravity `invoke_subagent`）只能选档位，**无法保证跨厂商**；跑 `arena`/`interrogate` 时须如实声明「同厂商独立视角，非跨厂商盲评」。
  - 在 **T3 Code** 里（有 `delegate_task` + `orchestrator_capabilities`）且用户同意预算后，高风险改动交付前深度评审优先拉**另一家厂商旗舰模型**做严格只读审查（如 Gemini 写、Claude/Codex 交叉审失败回滚/并发竞态/边界异常）；指定模型不可用时直接汇报，不私自换厂商。
- **可选个人档位文件**：仅当用户明确要求落盘个人档位时，才写 `~/.agents/pstack-models.md`（不作为全局常驻规则，仅启用 `ann-mode` 时按需读取；Cursor/Claude Code 已有原生文件则继续兼容）。

---

## 4. 路径、会话记录与项目本地写入目录

**安全边界**：只读**当前工作区**的记录，严禁跨项目扫描其他仓库会话。

| 宿主 | 当前工作区会话记录位置 | Skill 目录（项目 / 全局） |
|---|---|---|
| Antigravity | `<appDataDir>/brain/<conversation-id>/.system_generated/logs/transcript.jsonl`（精简）与 `transcript_full.jsonl`（完整）；CLI `<appDataDir>` 为 `~/.gemini/antigravity-cli`（可用 `agy conversations list` 列出），App/IDE 为 `~/.gemini/antigravity`，T3 Code 内见系统提示。沙盒不可读时改由主对话传精炼摘要 | `.agents/skills/`；全局 `~/.gemini/config/skills/` |
| Claude Code | `~/.claude/projects/<slug>/*.jsonl`（工作区路径中非字母数字均换为 `-`） | `.claude/skills/`；全局 `~/.claude/skills/` |
| Codex | `~/.codex/sessions/YYYY/MM/DD/rollout-*.jsonl`（只保留首行 `payload.cwd` 等于当前工作区的文件） | `.agents/skills/`；全局 `~/.codex/skills/` |
| Cursor | 系统提示中的 `~/.cursor/projects/<slug>/agent-transcripts/` | `.cursor/skills/`；全局 `~/.cursor/skills/` |
| OpenCode | `~/.local/share/opencode/opencode.db`（SQLite；旧版在 `~/.local/share/opencode/storage/`） | `.agents/skills/` |
| Gemini CLI / Pi | Gemini CLI：按当前版本会话目录；Pi：`~/.pi/agent/sessions/--<slug>--/*.jsonl` | Gemini CLI：`.agents/skills/`、全局 `~/.gemini/skills/`；Pi：`.pi/skills/` |
| **Magpie 跨宿主** | 若已授权会话读取，先用 `magpie sessions --folder <当前工作区>` 限定当前项目会话，再用 `magpie sessions show <agent:id>` 查看；**禁止不带项目范围直接 `magpie sessions search` 跨项目盲扫** | 由 Magpie 统一分发 `ann-mode` 单入口，不平铺复制 60 份 skill |

- **项目本地 Skill / 规则写入目录翻译**（供 `create-verification-skill` / `maintain-verification-skill` / `automate-me` / `reflect` / `no-prose`）：原文写 `.cursor/skills/` 或 `.cursor/rules/*.mdc` 时，非 Cursor 宿主改写到当前宿主对应目录（项目若已有 `.agents/skills/` 或 `.claude/skills/` 则沿用已有目录）；`reflect` **严禁直接修改 `<仓库根>/upstream/`**。
- **上游 GitHub 链接本地直读**：原文出现 `https://github.com/cursor/plugins/blob/main/pstack/<path>` 时，直接读 `<仓库根>/upstream/<path>`，不要抓网。

---

## 5. Cursor 专属功能的优雅跳过规范

非 Cursor 宿主没有 Cursor Automations（`automations/benny/`、`api2.cursor.sh`、`update_state`）、Bugbot 启动/配置/等待、Cursor Cloud Dashboard。
- 走到这些步骤时：**不停下来问、不报错、不重试**，在回复中单列一行：
  `Skipped (<当前宿主>): <步骤> — <原因>`（后续步骤需要其产出则注明命名占位符），然后继续下一步。
- **例外**：GitHub PR 上已有的 Bugbot 评论是普通评审线程，用 `gh` 或 GitHub MCP 正常排查（不算跳过）；PR 操作用 `gh` 或 GitHub MCP（创建/合并/发评/推送前仍先问用户）。

---

## 6. 社区实战补丁（叠加生效，不改动 `upstream/`）

1. **`no-comments`（`comment-sicko`）外源约束防误删补丁**（吸收自社区修复 #14）：
   - 当注释声称的是**外部系统规则**（第三方依赖、操作系统、平台、厂商 API、协议怪癖），只有查到对方文档或源码证伪后才允许删除；**查不到证据就保留原文**，逐字列入 `REVIEW` 清单交给用户确认。
   - `MUST KILL` 只标记代码**当下真实存在的问题**，不能标臆测的未来风险。
   - 审核报告首次被驳回时，写明具体原因重跑一轮，不再因单次争议卡死整条链路。
2. **`babysit` / `watch-pr` 外部 Fork 防注入与跨平台执行补丁**（吸收自上游修复 #1194）：
   - 因 `upstream/` 保持只读，本地 `upstream/skills/poteto-mode/scripts/watch-pr/watch-pr` 尚未含 fork 过滤与控制字符清洗。**在公仓或存在外部 fork 的仓库，不要让该脚本自动扫整个 PR 栈**：先用 `gh pr list --json number,isCrossRepository` 过滤掉 `isCrossRepository=true`，仅传可信 PR 号给 `--stack-prs`（或直接用 `gh` 拉取并先剔除 ANSI/控制字符后再让 Agent 读）。
   - **Windows 与多宿主脚本兼容**：PowerShell 无法直接执行无后缀 `watch-pr`，需显式用 `bun <仓库根>/upstream/skills/poteto-mode/scripts/watch-pr/watch-pr`；`worktree-audit.sh` 为 Bash 脚本且原版仅扫 `~/.cursor/projects/`，非 Cursor 宿主仅参考其 git worktree 校验逻辑，会话目录改按第 4 节表核对。
   - 涉及合并、推送、发评、删分支前始终先获用户同意。

---

## 7. 专项原文参考

- 若当前宿主是 **Claude Code**，可按需同时对照 `<仓库根>/upstream/docs/harness/claude-code.md`。
