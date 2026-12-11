# pstack-lite 更新说明（用户说"更新 pstack"时照这个做）

## 目录约定
```
pstack-lite/          仓库根，放在哪都可以
├─ upstream\            土豆姐 pstack 原文整包镜像（github.com/cursor/plugins 的 pstack/ 目录），只读，不手改
├─ upstream.COMMIT      当前镜像对应的上游提交号
├─ upstream.sha256      镜像里每个文件的 SHA256，用来检查原文有没有被改
├─ ann-mode\            我们自己的多 Agent 通用入口：SKILL.md（入口）、HARNESS.md（多宿主适配层）、INDEX.md（索引）、METHOD.md（方法论总结）
├─ _archive\            旧版备份（之前 skills\ 里的 12 个原文副本和 ann-mode 各版草稿）
└─ UPDATE.md            本文件
```

## 上游
- 仓库：https://github.com/cursor/plugins
- 目录：`pstack/`（仓库根下的 pstack，不是 `harness/pstack/claude-code`；两者部分文件不同，show-me-your-work 以根下的为准）

## 更新步骤
1. 在盒子上：`git clone --depth 1 https://github.com/cursor/plugins.git` 到临时目录，记下 `git rev-parse HEAD`。
2. 判断有没有更新，**只比 `pstack/` 目录，不比整个仓库的 HEAD**：把第 1 步临时目录里的 `pstack/` 在盒子上压成 zip，按下面的 staging 路线放到 D 盘临时位置解开，再和 `upstream\` 逐个文件比内容：在用户电脑的 PowerShell 里对两边各算一遍 SHA256（`Get-FileHash -Algorithm SHA256`）再对照，列出只在一边有的文件和哈希不同的文件。D 盘的文件是 LF 行尾，不用处理换行。
   原因：cursor/plugins 几乎每天都有第三方插件提交，仓库 HEAD 变了不代表 pstack 变了。例如我们镜像的 b5e70a6（2026-12-09 15:19 北京时间）之后，到 2026-12-10 12:17 北京时间，main 又多了 16 个提交，全是第三方插件，pstack/ 一个文件没动。
   没有差异：告诉用户"pstack 已是最新"，结束；`upstream.COMMIT` 不动。
3. 有差异：按比对结果列出新增、删除、修改的 skill 和 playbook。
4. 备份：把现有 `upstream\` 复制成 `_archive\upstream-<旧提交前7位>\`。
5. 替换：用新的 `pstack/` 整目录替换 `upstream\`，更新 `upstream.COMMIT` 和 `upstream.sha256`。
6. 索引与适配层：按差异更新 `ann-mode\INDEX.md`（新增的 skill 加一行、删除的去掉、用途变了改描述；原文路径保持仓库内相对路径，不写某台电脑的绝对路径）；同步核对 `ann-mode\HARNESS.md` 里的工具映射与第 6 节补丁（若上游已合入 `no-comments` 外源保留或 `watch-pr` fork 防护，及时删去对应叠加条目）。`ann-mode\SKILL.md` 和 `METHOD.md` 只有在方法论本身变了时才改，改前告诉用户。
7. 校验：`upstream.sha256` 全部匹配；INDEX 覆盖所有 skill 目录。若本次改动了 `ann-mode/` 且本机 Magpie 对部分宿主（如 Antigravity）采用本地拷贝，经用户确认后执行 `magpie library sync` 刷新拷贝（不改 Magpie 配置，仅同步文件）。
8. 回报用户：旧提交 → 新提交、变了哪些、索引改了哪些。
- 需要把别处的文件放进这个仓库时，先放到仓库外的临时目录，再移进来。不要把本机临时目录写进仓库。PowerShell 5 用 `;` 不用 `&&`。
- 不碰 Magpie 配置，除非用户另外要求。
