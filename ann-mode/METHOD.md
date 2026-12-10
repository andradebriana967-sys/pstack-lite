# 土豆姐 pstack 方法论（我们的总结，原文为准）

这是给人和 agent 看的一页总结。具体做法以仓库根下的 `upstream/` 原文和 `upstream/docs/guide/` 指南为准；两者不一致时听原文。仓库根按 `SKILL.md` 里「怎么找到仓库根」来定。

## 核心一句话
> if you want to go fast, go deep first.（想快，先做深。）
先让一个 agent 把一件事做对、能验证，再谈并行和规模。

## 做事顺序
1. **给目标和完成标准**：说要什么结果、怎样算做完；不必规定怎么做，也不用排一串 skill。
2. **先复述**：agent 用自己的话复述目标和问题，理解偏了在这里纠正最便宜。（原文：in-your-own-words、sharpen、reframe）
3. **定主线，按需补读**：有对得上的 playbook（调查、bug、新功能、重构、性能、原型等，在 poteto-mode/playbooks）就按它的步骤走；没有，或活很大、要无人值守，用 figure-it-out 设计流程。做到哪一步、原文点到哪个 skill 或原则，再读那一份。poteto-mode 开工读的是原则索引，某条原则被触发或被点名时才打开它的原文。（原文：poteto-mode、figure-it-out）
4. **理解再动手**：改之前先读懂相关代码和它为什么这样设计。（原文：how、why、teach、recall）
5. **先定形状**：写逻辑前定好数据结构和模块边界。（原文：architect、principle-foundational-thinking、principle-model-the-domain）
6. **小步、可验证**：拆成小单元，每步结束有检查。（原文：principle-sequence-verifiable-units）
7. **拿真实产物证明**：跑功能、读真实值、看实际输出；"能跑/编译过"不算证据。（原文：principle-prove-it-works、create-verification-skill）
8. **经验固化成结构**：同一条纠正出现第二次，优先做成脚本、类型、lint、测试。（原文：principle-encode-lessons-in-structure、correct）
9. **长任务留痕**：无人值守时每个决定记一行决策日志。（原文：show-me-your-work）

## 倒金字塔（纠正 agent 的优先级）
架构 → 类型 → lint → 测试 → 最后才是文字规则。

## 和用户规则的关系
用户的授权边界（发送、花钱、删除、改主线规则先问）高于 pstack 原文的自主条款。见 SKILL.md 第 0 节。
