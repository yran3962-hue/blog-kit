#!/bin/bash
# 博客生成规则包 —— 一键安装到当前项目
# 用法：在项目根目录运行  bash /path/to/blog-kit/install.sh
set -e

KIT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET="$(pwd)"

echo "==> 安装博客生成规则到: $TARGET"

# 通用规则 + Claude Code 入口
cp "$KIT_DIR/AGENTS.md" "$TARGET/AGENTS.md"
cp "$KIT_DIR/CLAUDE.md" "$TARGET/CLAUDE.md"
echo "  [ok] AGENTS.md, CLAUDE.md"

# Cursor 规则
mkdir -p "$TARGET/.cursor/rules"
cp "$KIT_DIR/.cursor/rules/blog-generation.mdc" "$TARGET/.cursor/rules/blog-generation.mdc"
echo "  [ok] .cursor/rules/blog-generation.mdc"

# 模板与脚本（放到项目里方便 AI 生成时参考/调用）
mkdir -p "$TARGET/blog-kit-assets/templates" "$TARGET/blog-kit-assets/scripts"
cp "$KIT_DIR/templates/article.html" "$TARGET/blog-kit-assets/templates/article.html"
cp "$KIT_DIR/scripts/svg-to-png.js" "$TARGET/blog-kit-assets/scripts/svg-to-png.js"
echo "  [ok] blog-kit-assets/ (模板与转换脚本)"

echo ""
echo "完成。现在对你项目里的 AI 说「把 XXX 总结成博客文档」，"
echo "它就会按统一规范产出 Markdown、带复制按钮的 HTML、配图和发布版。"
echo ""
echo "SVG 转 PNG 需先执行: npm i sharp"
