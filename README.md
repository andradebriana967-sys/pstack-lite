# pstack-lite

土豆姐（Lauren Tan, @poteto）pstack 的本地采用版与多 Agent 通用适配层，通过 Magpie 一处维护、全 Agent 共用，也方便在多台电脑之间同步。

## 目录
- `upstream/`：pstack 原文逐字镜像，来自 https://github.com/cursor/plugins 的 `pstack/` 目录，对应提交见 `upstream.COMMIT`。**只读，不手改**，保证上游更新零冲突。MIT 许可，版权归 Lauren Tan（见 `upstream/LICENSE`）。
- `ann-mode/`：我们自己的多 Agent 通用入口，已通过 Magpie 单入口分发给所有 Agent（Antigravity、Claude Code、Codex、Cursor、OpenCode、Gemini CLI、T3 Code 等），不向启动提示词平铺塞入 60 个 skill：
  - `SKILL.md`：总入口（找仓库根、用户边界、轻/中/重分档与执行步骤）。
  - `HARNESS.md`：多 Agent 通用适配层（将原文 Cursor 专属工具、子代理、模型档位、会话路径翻译成各宿主原生能力，附 Cursor 专属功能跳过规范与社区实战安全补丁）。
  - `INDEX.md`：60 个原文 skill 与 22 个 playbook 速查索引。
  - `METHOD.md`：一页方法论总结。
- `UPDATE.md`：用户说“更新 pstack”时的更新流程。判断有没有更新时只比 `pstack/` 目录。
- `upstream.sha256`：镜像每个文件的 SHA256，用来检查原文有没有被改。

## 同步到另一台电脑
```
git clone https://github.com/andradebriana967-sys/pstack-lite.git
cd pstack-lite
```
首次接入方式（二选一）：
- **有 Magpie**：在 Magpie Library 里把本仓库的 `ann-mode/` 加为本地 Skill 目录并分发给各 Agent，执行一次 `magpie library sync`。
- **无 Magpie / 手工拷贝**：把 `ann-mode/` 软链或复制到目标 Agent 的 skills 目录；如果是实体拷贝（如 Windows 上 Antigravity UI 不认软链），额外在 `~/.agents/pstack-lite-root` 写一行本仓库根目录路径，入口就能直接找到 `upstream/`。

以后更新：在仓库里 `git pull`；若本机 Magpie 对 Antigravity 等宿主用的是拷贝而非软链，拉取后再执行一次 `magpie library sync` 刷新拷贝即可。

原文 `upstream/` 和入口 `ann-mode/` 是同一个仓库里的同级目录。仓库放在哪都可以。入口按这个相对位置找原文，不要求固定在某一台电脑的某个路径。
