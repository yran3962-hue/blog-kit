# blog-kit

**Turn "write me a blog post" into a fixed, reproducible format — for any AI coding tool.**

![blog-kit preview](images/preview.png)

[中文文档](./README.md)

## What is this

Every time you ask an AI to write a blog post, you have to re-explain the format. This kit captures a proven output spec as rule files, so Cursor, Claude Code, GitHub Copilot and others all produce the same publishable result.

**Set it up once, then just say: "Turn XXX into a blog post."** The AI will generate:

- **Markdown body** — complete structure, ready to publish
- **HTML with a "Copy article" button** — copies rich text; paste into a visual editor (CSDN, etc.) and the formatting survives
- **SVG + PNG illustrations** — self-contained styles, clean CJK rendering
- **Platform-ready Markdown** — image placeholders showing exactly where to upload each PNG

## Quick start

```bash
# 1. Clone
git clone https://github.com/yran3962-hue/blog-kit.git

# 2. From your project root, install
cd your-project
bash /path/to/blog-kit/install.sh

# 3. Tell your AI: "Turn XXX into a blog post"
```

Prefer no git? Click **Code → Download ZIP** on GitHub, unzip, then run `install.sh` the same way.

## What's inside

```
blog-kit/
├── install.sh                       # One-command installer for your project
├── AGENTS.md                        # Universal rules (recognized by most AI tools)
├── CLAUDE.md                        # Claude Code entry point
├── .cursor/rules/
│   └── blog-generation.mdc          # Cursor-specific rule
├── templates/
│   └── article.html                 # HTML template with the "Copy article" button
├── scripts/
│   └── svg-to-png.js                # SVG → 2x PNG converter
├── images/
│   └── preview.png                  # This repo's preview banner
├── LICENSE                          # MIT
└── README.md                        # You are here (English)
```

## Enabling per tool

### Claude Code
`AGENTS.md` and `CLAUDE.md` land in your project root — picked up automatically. For global use, copy `AGENTS.md` content to `~/.claude/CLAUDE.md`.

### Cursor
`.cursor/rules/blog-generation.mdc` is loaded automatically. For global use, put it in `~/.cursor/rules/`.

### GitHub Copilot / other AGENTS.md-aware tools
Copy `AGENTS.md` to your project root.

### Any other tool
Paste `AGENTS.md` into your custom instructions / system prompt. All core rules live in that single file.

## Daily use

Just tell your AI:

> Turn XXX into a blog post

It produces 4 items in a `blog-<topic>/` folder: Markdown body, HTML with copy button, SVG/PNG illustrations, and a platform-ready Markdown.

## SVG → PNG

```bash
npm i sharp
node scripts/svg-to-png.js <images-dir>        # defaults to ./images
node scripts/svg-to-png.js ./images 1600       # custom width
```

## Core spec at a glance

**Publishing workflow**: click the "Copy article" button on the rendered page → paste into CSDN / 博客园 **visual editor** → formatting preserved.

**Three pitfalls**:
1. Copy rich text from rendered page → paste into visual editor = formatting kept ✅
2. Paste HTML source into visual editor = treated as plain text ❌
3. Copy from a rendered preview = Markdown markers lost ❌

Full spec and copy-button implementation: see `AGENTS.md`.

## Contributing

Issues and PRs welcome — improve the rules or add support for more tools (Windsurf, Cline, etc.). Star ⭐ if it helps.

## License

[MIT](./LICENSE)
