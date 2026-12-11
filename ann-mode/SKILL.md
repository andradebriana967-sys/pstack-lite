---
name: ann-mode
description: 仅当用户明确提到 ann-mode、土豆姐的skill、土豆姐的方法论 或 pstack 时使用（如"用土豆姐的skill""用pstack"）。土豆姐 pstack 的多 Agent 通用入口与索引：按需读原文，配合 HARNESS.md 适配当前宿主执行，不改写原文。
---

# ann-mode：pstack 多 Agent 通用入口

用户说「用土豆姐的 skill」「用 pstack」或「ann-mode」，加上要做的事，就从这里开始。本入口由 Magpie 统一分发给所有 Agent（Antigravity、Claude Code、Codex、Cursor、OpenCode、Gemini CLI、T3 Code 等），单入口低占用、全宿主通用。

pstack 原文在本仓库根目录下的 `upstream/`，和 `ann-mode/` 同级（skills 60 个、poteto-mode 的 22 个 playbook、docs/guide 指南），**一律以原文为准、只读不改**。仓库放在哪块盘、哪个文件夹都可以，不要把某台电脑的绝对路径写进来。

**怎么找到仓库根**（本入口可能被链接、复制或跨机同步）：
1. 从当前这份入口所在的目录开始。它是符号链接或 junction 的话，先递归解析到真实目录（链接套链接一直解析到底；**Windows PowerShell 5.1 勿用 `Resolve-Path`**，它不解软链，改用 `python -c "import os; print(os.path.realpath(...))"` 或逐跳解析 `.Target`）。
2. 看真实目录的上一级。如果那里有 `upstream/skills/poteto-mode/SKILL.md`，上一级就是仓库根。不要在链接自己的路径上用 `..`：那样会停在链接旁边，到不了真实目录的上一级。
3. 上一级没有原文时，看当前目录有没有 Magpie 留下的 `.magpie-library`。取第一行 `copied from ` 与 ` by magpie` 之间的来源目录（行尾可能带 `, and copied again when it changes`），对该来源目录再做第 1、2 步。
4. 仍找不到时，检查环境变量 `PSTACK_LITE_ROOT` 或单行指针文件 `~/.agents/pstack-lite-root`（供无 Magpie 或手工拷贝场景兜底）；仅当其下存在 `upstream/skills/poteto-mode/SKILL.md` 时生效。
5. 还是找不到，停下来告诉用户。不要全盘搜索，也不要改用别处的 pstack。

找到 `<仓库根>` 后，**主线与子代理统一从 `<仓库根>` 下读取配套文件**（避免本地拷贝版滞后导致双源漂移）：
- 入口适配与索引：`<仓库根>/ann-mode/{HARNESS,INDEX,METHOD}.md`
- 原文 skill：`<仓库根>/upstream/skills/<名字>/SKILL.md`
- playbook：`<仓库根>/upstream/skills/poteto-mode/playbooks/`
- 专用子代理原文：`<仓库根>/upstream/agents/`

本入口只做四件事：守住用户边界、按轻重分档定主线、把原文 Cursor 语法翻译成当前 Agent 能力（`HARNESS.md`）、给索引指路（`INDEX.md`）。

## 0. 用户的边界（优先于 pstack 原文）
- **`git commit`、`git push`、开/合并 PR、发评论、删分支、删除文件/数据、安装包/依赖、数据迁移、发送/发帖、购买/真金白银、改全局或主线规则/阈值/资金/止损**：先给草案，等明确同意。
- 只读的项目保持只读。可逆的内部工作可以自己推进。
- **不执行**原文中越过上述边界的条款（`poteto-mode` 的 `Autonomy` 中擅自外部动作与免授权覆盖、`principle-never-block-on-the-human` 越权部分、`setup-pstack` 写全局常驻规则）；保留 `No is an acceptable answer`（直率判断、不盲从迎合）。
- 回复用简体中文，先说结论，用大白话讲清结果与依据。

## 1. 怎么用（每次都这样）
1. **复述并定轻重档**：用一两句复述用户要的结果、怎样算做完（能判定通过/不通过）、最小改动；用户没给完成标准就先提一句能判定的标准。同时按任务复杂度选档（防止小事大做拖慢速度和烧额度）：
   - **轻档**（回答问题 / 小改单文件 / 查一段逻辑）：只读 1 个对口原文 skill（及其强依赖，见 `INDEX.md`「轻档强依赖速查」），不套全套 playbook，不开多余子代理。
   - **中档**（常规功能 / 修 bug / 重构 / 性能优化）：读 `poteto-mode/SKILL.md` + `HARNESS.md`（非 Cursor 宿主必读）+ 1 份匹配 playbook，按步骤推进并拿真实产物验证。
   - **重档**（大活 / 跨模块 / 上线前验收 / 争议方案）：在中档基础上按需叠加 `figure-it-out`、`show-me-your-work` 或独立只读对抗评审（`interrogate` / `arena`；高风险交付前优先用另一家模型交叉审非乐观路径，打破单模型盲目自信；开多模型/多 worker 前先报预算得同意 💰）。
   提示词里不排一串 skill 名，交给主线安排。
2. **定主线并加载宿主适配**：打开 `<仓库根>/ann-mode/INDEX.md` 的「按场景找」。
   - 非 Cursor 宿主进入中/重档，或需要派子代理、选模型、读会话记录时，**同会话读一次 `<仓库根>/ann-mode/HARNESS.md`**，把原文的 Cursor 工具名、子代理、模型 slug 和路径准确翻译成当前宿主原生能力；派执行子代理时严格按 `HARNESS.md` 第 2 节附带显式覆写边界的 kickoff。
   - 要走完整流程的任务，读 `poteto-mode/SKILL.md`（路由、触发条件和原则索引）和匹配的 1 份 playbook，把步骤抄进当前宿主的清单工具（或回复清单）当主线；22 个 playbook 都对不上，或活很大/跨模块/要长程推进，读 `figure-it-out`。
3. **做的过程中按需补读**：做到某一步，playbook、poteto-mode 原则索引或触发条件点到某个原文，或者这一步缺完成标准、缺证据，再读那一份原文（遇到 `no-comments`、`babysit` 等带叠加补丁的 skill，一并遵守 `HARNESS.md` 第 6 节）。每补读一份，要能说出它改变了哪个决定、或补上了哪块证据。
   何时不再加：完成标准已经能用真实产物判定通过或不通过，而且再读一份也不会改变下一步。
   控制上下文：不一次读全部 60 个；大块读取、批量审图和宽范围检索交给子代理，主线只留摘要。
4. **收尾**：结论；用了哪几个原文 skill（只点名本次真读过的）及它们改变了哪个决定；证据分两类写——真实产物（跑出来的东西在哪、看到了什么）和替代指标（单测、编译、模型打分），没有真实产物就在结论第一句明说；若有因非 Cursor 宿主跳过的步骤，附 `Skipped` 说明行；需要用户定的事。

## 2. 方法论与配套文件
- **一句话方法论**：给 agent 一个目标和一个能判定的完成标准，让它先复述、按轻重分档走流程、最后拿真实产物证明做完了；反复出现的错误，优先固化成脚本、类型、lint 或测试，而不是再写一条文字规则。展开版见 `<仓库根>/ann-mode/METHOD.md`。
- **多 Agent 适配表**：见 `<仓库根>/ann-mode/HARNESS.md`（工具映射、子代理落地、模型档位、路径、Cursor 专属跳过与社区安全补丁）。
- **全部技能索引**：见 `<仓库根>/ann-mode/INDEX.md`（按场景分组，列出 60 个原文 skill 和 22 个 playbook 的路径、用途与注意事项）。
