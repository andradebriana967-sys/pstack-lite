#!/usr/bin/env bash
# 检查 upstream/ 是否与 upstream.sha256 一致（原文有没有被改）
cd "$(dirname "$0")" || exit 1
(cd upstream && sha256sum -c ../upstream.sha256 --quiet) && echo "upstream 原文完整" || echo "upstream 有差异"
echo "记录的提交: $(cat upstream.COMMIT)"
