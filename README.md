# pstack-lite

土豆姐（Lauren Tan, @poteto）pstack 的本地采用版，用来在多台电脑之间同步。

## 目录
- `upstream/`：pstack 原文逐字镜像，来自 https://github.com/cursor/plugins 的 `pstack/` 目录，对应提交见 `upstream.COMMIT`。只读，不手改。MIT 许可，版权归 Lauren Tan（见 `upstream/LICENSE`）。
- `ann-mode/`：我们自己的入口（SKILL.md）、索引（INDEX.md）、方法论总结（METHOD.md）。已通过 Magpie 导入各 agent。
- `UPDATE.md`：用户说“更新 pstack”时的更新流程。判断有没有更新时只比 `pstack/` 目录。
- `upstream.sha256`：镜像每个文件的 SHA256，用来检查原文有没有被改。

## 同步到另一台电脑
```
git clone https://github.com/andradebriana967-sys/pstack-lite.git
cd pstack-lite
```
以后更新：在这个仓库里 `git pull`。

原文 `upstream/` 和入口 `ann-mode/` 是同一个仓库里的同级目录。仓库放在哪都可以。入口按这个相对位置找原文，不要求固定在某一台电脑的某个路径。