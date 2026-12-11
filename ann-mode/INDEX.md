# pstack 索引（60 个原文 skill）

原文位置：`<仓库根>/upstream/skills/<名字>/SKILL.md`。仓库根按 `SKILL.md` 里「怎么找到仓库根」来定，不写死某台电脑的路径。下表路径都相对 `upstream/skills/`。
按需读：当前任务用得到几个就读几个，不设个数上限，也不一次读全部。非 Cursor 宿主（Antigravity、Claude Code、Codex、OpenCode、Gemini CLI、T3 Code 等）同步参照 `HARNESS.md` 翻译工具、子代理和模型档位。⚠️ = 与用户授权边界冲突、有叠加安全补丁或需先问用户，见文末。

## 按场景找
| 场景 | 看这些原文 |
|---|---|
| 不知道用哪个 | poteto-help |
| 开工，让它自己挑流程 | poteto-mode（读它的路由和原则索引，再读匹配的 playbook；其中越权自主条款不执行，保留直率判断 ⚠️） |
| 大活、跨模块、无人值守，或没有 playbook 对得上 | figure-it-out |
| 需求说不清 | in-your-own-words、sharpen、reframe |
| 读懂代码 / 为什么这样设计 | how、why、teach、recall |
| 写新功能 | poteto-mode/playbooks/feature.md、architect |
| 修 bug | poteto-mode/playbooks/bug-fix.md、principle-fix-root-causes、tdd |
| 重构 | poteto-mode/playbooks/refactoring.md、principle-subtract-before-you-add、principle-laziness-protocol |
| 性能 | poteto-mode/playbooks/perf-issue.md、benchmark-checklist、principle-explain-the-number |
| 上线前查影响 | blast-radius |
| 方案拿不准 | poteto-mode/playbooks/prototype.md、principle-exhaust-the-design-space |
| 做自动验收 | create-verification-skill、maintain-verification-skill |
| AI 反复犯同一个错 | correct、principle-encode-lessons-in-structure、no-prose |
| 长任务 / 无人值守 | poteto-mode/playbooks/autonomous-run.md、show-me-your-work、figure-it-out |
| 从对话里沉淀经验 | reflect |
| 听不懂它说什么 | bro |
| 补上错过的进展 | ketchup |

## 全部 skill 一览
### 入口与路由
| skill | 用途 |
|---|---|
| poteto-mode | pstack 总入口，按任务匹配 22 个 playbook 之一并逐步调用其他 skill。⚠️ 越权自主条款不执行，保留 `No is an acceptable answer` |
| poteto-help | 回答"这个任务该用哪个 skill / playbook"，给出可直接发送的提示词 |
| figure-it-out | 没有现成流程时，设计一个可审计的流程（大迁移、多部分改动） |
| setup-pstack | 配置各角色用的模型和推理预算。⚠️ 默认不运行（不写全局常驻规则）；改按 `HARNESS.md` 第 3 节按宿主自动选档，仅当用户明确要求落盘时才写 `~/.agents/pstack-models.md` |

### 理解与表达
| skill | 用途 |
|---|---|
| in-your-own-words | 用自己的话复述用户的目标和问题 |
| sharpen | 把任务问得更深而不是更大，重写提示词 |
| reframe | 给用户描述的东西找专业说法和邻近领域类比，再重写 |
| how | 讲清某段代码怎么工作、该放在哪一层 |
| why | 讲清为什么这样设计，附出处 |
| teach | 把一项工作讲到人真的听懂 |
| recall | 从历史对话和共享记录重建最近的工作上下文 |
| bro | 把上一条消息用大白话重说 |
| ketchup / ketchup-video | 补上你离开后对话里发生了什么 |
| reflect | 从对话里找可长期成立的教训，提议改某个 skill |

### 设计与实现
| skill | 用途 |
|---|---|
| architect | 写代码前先画类型、签名、模块结构 |
| tdd | 用户要求或有便宜的本地测试时，先写失败测试 |
| blast-radius | 找出改动会波及哪里，并用运行证明它安全所依赖的关键事实 |
| benchmark-checklist | 报告性能数字前，审查这个测量靠不靠谱 |
| correct | 找 agent 在这个仓库反复犯的错，让它没法再犯（架构→类型→lint） |
| no-prose | 审计给 agent 看的文字，能用代码执行的规则就别写成文字 |
| no-comments | 清理多余注释。⚠️ 慎用；执行时必须叠加 `HARNESS.md` 第 6 节外源约束保底规则（查不到文档证伪的外部避坑注释留待 `REVIEW`，不乱删） |

### 验证
| skill | 用途 |
|---|---|
| create-verification-skill | 给项目生成一套像用户一样驱动应用的验收 skill |
| maintain-verification-skill | 定期让验收 skill 和功能地图跟代码保持一致 |
| create-formal-verification-skill | 生成形式化验证 skill。💰 重 |
| maintain-formal-verification-skill | 代码变了之后同步形式化验证。💰 重 |
| statechart | 检查 TLA+ 模型或 Lean 4 证明并画成图。💰 重 |

### 并行与评审（贵）
| skill | 用途 |
|---|---|
| arena | 多个候选并行做同一任务，选底稿再吸收其他候选的优点。💰 先问用户（跨厂商对比规则见 `HARNESS.md` 第 3 节） |
| swarm | 派出多个并行 worker，汇总成一份报告。💰 先问用户；⚠️ 在 Antigravity 里≠内置 `/swarm` 看板工具，改按 `HARNESS.md` 用 `invoke_subagent` / `run_workflow` |
| interrogate | 多模型对抗式评审，找盲点与非乐观路径缺陷。💰 先问用户（在 T3 Code 可借 `delegate_task` 拉跨厂商旗舰审；单厂商宿主须如实说明限制） |

### 长任务
| skill | 用途 |
|---|---|
| show-me-your-work | 每个决定记一行 TSV（做什么、为什么、证据、结果） |

### 原则卡（principle-*，每张一条判断准则）
| skill | 用途 |
|---|---|
| principle-laziness-protocol | 偏向删除和最小改动 |
| principle-foundational-thinking | 写逻辑前先定核心类型和数据结构 |
| principle-redesign-from-first-principles | 接新需求时当作一开始就有它来重设计 |
| principle-attack-the-premise | 多个修法都失败时，先验证它们共同的前提 |
| principle-subtract-before-you-add | 先删死代码，再在更简单的基础上建 |
| principle-minimize-reader-load | 减少读者要跨的层数和要记的隐藏状态 |
| principle-outcome-oriented-execution | 重写迁移对准目标架构，不保一次性兼容 |
| principle-experience-first | 使用者体验优先于实现方便 |
| principle-exhaust-the-design-space | 没先例时做 2–3 个原型比较 |
| principle-build-the-lever | 非平凡的活先造可重跑的工具 |
| principle-model-the-domain | 用结构（状态机、类型模型、注册表）表达领域规则 |
| principle-boundary-discipline | 校验放在系统边界，内部信任类型 |
| principle-type-system-discipline | 让类型系统拒绝不可能的状态 |
| principle-make-operations-idempotent | 崩溃重试后收敛到同一结果 |
| principle-migrate-callers-then-delete-legacy-apis | 同一波迁完调用方就删旧接口 |
| principle-separate-before-serializing-shared-state | 并发写同一处时先各给一份 |
| principle-prove-it-works | 完成前对真实产物验证 |
| principle-fix-root-causes | 追到第一次出错的地方修 |
| principle-sequence-verifiable-units | 拆成每步都有检查的小单元 |
| principle-test-behavior-not-implementation | 测试断言使用者能看到的行为 |
| principle-explain-the-number | 信任或报告一个数字前，说清它被什么限制 |
| principle-guard-the-context-window | 大块读取交给子任务，主线留摘要 |
| principle-encode-lessons-in-structure | 重复的纠正做成 lint、检查或脚本 |
| principle-never-block-on-the-human | 可逆的内部工作别停下来问。⚠️ 越过用户边界的动作（提交/推送/开 PR/删除/发送/花钱/装包/迁移）仍须先问 |

### 其他
| skill | 用途 |
|---|---|
| automate-me | 把个人偏好或工作风格整理成一个自己的 -mode skill |
| make-bot-ui | Grok Bot 界面相关 |
| technical-writing | 英文技术写作规范 |
| unslop | 去掉英文写作里的 AI 腔 |
| typescript-best-practices | TypeScript 最佳实践 |

## 22 个 playbook
在 `<仓库根>/upstream/skills/poteto-mode/playbooks/`：
authoring-a-skill、autonomous-run、autopilot-full、autopilot-stack、babysit、bug-fix、eval、feature、hillclimb、investigation、multi-phase-plan、opening-a-pr、pause-safely、perf-issue、prototype、refactoring、runtime-forensics、session-pickup、shipping、trace-forensics、visual-parity、worktree-cleanup。
其中 babysit、shipping、autopilot-*、opening-a-pr、worktree-cleanup 含合并、推送、发评或删除动作 ⚠️，这些动作先问用户；且 `babysit`/`watch-pr` 遵守 `HARNESS.md` 第 6 节外部 fork 防注入边界。

## 轻档强依赖速查（单用这些 skill 时一并读配套）
- `teach` → `how`、`why`
- `technical-writing` → `unslop`
- `architect` → `arena`（需多方案对比时）
- `blast-radius` → `how`、`why`、`unslop`（必要时加 `arena`）
- `no-prose` → `poteto-mode`、`principle-encode-lessons-in-structure`
- `ketchup` → `bro`；`ketchup-video` → `ketchup`、`bro`
- `create-verification-skill` → `maintain-verification-skill`；`create-formal-verification-skill` → `maintain-formal-verification-skill`、`statechart`

## 标注说明
- ⚠️ 冲突/补丁：原文允许不问就做外部/提交动作、会写全局规则，或需叠加 `HARNESS.md` 安全/命名防冲突补丁。用户规则优先：`git commit` / `push` / 开合并 PR / 发评 / 删除 / 安装包 / 迁移 / 发送 / 花钱 / 改主线规则，先问。
- 💰 贵：多模型或多 worker 并行，或形式化验证，用之前先告诉用户。
