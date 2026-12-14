# 博客生成工具包

[English](./README.en.md)

![blog-kit 预览](images/preview.png)

把「生成博客文档」的固定格式写成规则文件，让 Cursor、Claude Code、GitHub Copilot 等 AI 工具都能按同一套规范产出可发布的博客。源于实际踩坑总结，发布平台为 CSDN / 博客园。

## 这是什么

每次让 AI 写博客，格式都要重新交代一遍？这个工具包把一套经过验证的产出规范固化下来：

**配置一次，之后只要说「把 XXX 总结成博客文档」，AI 就会自动产出：**

- **Markdown 正文** —— 结构完整、可直接发布
- **带「复制文章内容」按钮的 HTML** —— 点一下复制富文本，粘到 CSDN/博客园可视化编辑器即保留格式
- **SVG + PNG 配图** —— 自包含样式，中文渲染正常
- **CSDN 发布版 Markdown** —— 图片位置有占位标注，明确告诉你哪里上传哪张图

## 快速开始

```bash
# 1. 克隆仓库
git clone https://github.com/yran3962-hue/blog-kit.git

# 2. 进入你的项目，运行安装脚本
cd your-project
bash /path/to/blog-kit/install.sh

# 3. 对 AI 说：把 XXX 总结成博客文档
```

不想用 git 的，也可以直接点 GitHub 页面上的 **Code → Download ZIP**，解压后同样执行 `install.sh`。

## 包含什么

```
blog-kit/
├── install.sh                       # 一键安装脚本（装到当前项目）
├── AGENTS.md                        # 通用规则（多数 AI 工具认）
├── CLAUDE.md                        # Claude Code 入口
├── .cursor/rules/
│   └── blog-generation.mdc          # Cursor 专用规则
├── templates/
│   └── article.html                 # 带「复制文章内容」按钮的 HTML 模板
├── scripts/
│   └── svg-to-png.js                # SVG → 2 倍 PNG 转换脚本
├── images/
│   └── preview.png                  # 仓库预览图
├── LICENSE                          # MIT 许可证
├── README.md                        # 中文说明（你正在看的这份）
└── README.en.md                     # English README
```

## 在各工具里启用

### Claude Code
把 `AGENTS.md` 和 `CLAUDE.md` 复制到你的**项目根目录**。Claude Code 会自动读取 `CLAUDE.md`（其中引用了 `AGENTS.md`）。

想全局生效（所有项目），把 `AGENTS.md` 内容放到 `~/.claude/CLAUDE.md`。

### Cursor
把整个 `.cursor/` 目录复制到你的项目根目录。Cursor 会自动加载 `.cursor/rules/*.mdc`。

想全局生效，把规则文件放到 `~/.cursor/rules/`。

### GitHub Copilot / 其他认 AGENTS.md 的工具
把 `AGENTS.md` 复制到项目根目录即可。AGENTS.md 是跨工具的通用约定，越来越多 AI 编码工具支持。

### 任意工具（通用兜底）
把 `AGENTS.md` 的内容作为「自定义指令 / System Prompt / 项目规则」粘贴进去即可。核心规范都在那一个文件里。

## 日常使用

配置好后，直接对 AI 说：

> 帮我把 XXX 总结成博客文档

它会自动按规范产出 4 样东西（放在 `blog-<主题>/` 目录）：

1. Markdown 正文
2. 带复制按钮的 `index.html`（可基于 `blog-kit-assets/templates/article.html` 填充）
3. SVG 配图 + PNG
4. CSDN 发布版 Markdown

## SVG → PNG 转换

```bash
npm i sharp
node scripts/svg-to-png.js <图片目录>        # 默认 ./images
node scripts/svg-to-png.js ./images 1600     # 指定宽度
```

## 核心规范速览

**发布方式**（用户最终采用）：从渲染好的网页点「复制文章内容」按钮 → 粘到 CSDN/博客园**可视化编辑器** → 格式保留。

**三个坑**：
1. 渲染网页复制富文本 → 粘可视化区 = 格式保留 ✅
2. HTML 源码粘可视化区 = 被当纯文本过滤 ❌
3. 从渲染预览复制 = 丢 Markdown 标记变纯文本 ❌

完整内容和复制按钮实现代码见 `AGENTS.md`。

## 贡献

欢迎提 Issue 或 PR 改进规则、补充新工具的支持（如 Windsurf、Cline 等）。用上了也欢迎点个 Star ⭐。

## 许可证

[MIT](./LICENSE)
