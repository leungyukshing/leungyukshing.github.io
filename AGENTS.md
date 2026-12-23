# AGENTS.md

Guidelines for AI coding agents working in this repository.

## Overview

This is a **Hexo 5.2.0** static personal blog (`leungyukshing.cn` / `https://leungyukshing.github.io`) with ~688 Markdown posts (2017–2023, mostly Chinese technical notes and LeetCode write-ups).

- **Source branch**: `hexo` (this workspace)
- **Deploy branch**: `master` (generated static output; never edit directly)
- **Active theme**: `themes/next-reloaded/` (NexT v7.8.0, configured via `theme: next-reloaded` in `_config.yml`)
- **Custom domain**: `source/CNAME` → `leungyukshing.cn`

## Repository Map

| Path | Role |
| :--- | :--- |
| `_config.yml` | Primary Hexo site config (permalinks, deploy targets, feeds, sitemaps, search) |
| `package.json` / `package-lock.json` | Hexo 5.2.0 and plugins (note: `node` and `npm` are mistakenly listed as dependencies) |
| `.github/workflows/ci.yml` | Active CI/CD pipeline (deploys on push to `hexo`) |
| `scaffolds/` | Templates used by `hexo new` (`post.md`, `draft.md`, `page.md`) |
| `source/_posts/` | Blog posts (`*.md`). One non-Markdown C++ file also exists here by mistake. |
| `source/images/` | Local images referenced as `/images/<filename>` (flat directory) |
| `source/download/` | Downloadable PDFs referenced as `/download/<filename>` (~48 MB, mostly `Applying_UML_and_Patterns.pdf`) |
| `source/about/`, `links/`, `tags/`, `categories/` | Standalone pages (`index.md`) |
| `source/404.html`, `source/robots.txt`, `source/CNAME`, `source/favicon.ico`, `source/google2596889455b9108b.html` | Static root files (including Google Search Console verification moved from legacy `themes/next/source/`) |
| `themes/next-reloaded/` | **Active theme** (NexT 7.8.0). Edit theme settings in `themes/next-reloaded/_config.yml`. |
| `db.json` | Generated Hexo cache (~17 MB). Ignored via `.gitignore` — do not commit it. |

## Deployment & CI/CD

Pushing to the `hexo` branch triggers `.github/workflows/ci.yml`:
1. Checks out `hexo` (`actions/checkout@v4`)
2. Sets up **Node.js 14.x** (`actions/setup-node@v4`) — local Node versions may be much newer and incompatible with Hexo 5.2.0 / OpenSSL 3
3. Runs `npm install`
4. Sets timezone to `America/New_York`, configures `~/.git-credentials` with the built-in `GITHUB_TOKEN` (`permissions: contents: write`), and sets git author info
5. Runs `npx hexo deploy -g`, which builds `public/` and pushes via `hexo-deployer-git` over HTTPS to `master` on `https://github.com/leungyukshing/leungyukshing.github.io.git`

The legacy Coding.net mirror and SSH deploy key setup have been removed. Do **not** run `npx hexo deploy` locally unless the user explicitly asks to deploy manually; pushing to `hexo` handles deployment. Never force-push to `hexo`.

## Common Commands

```bash
# Install dependencies (target Node 14.x if matching CI; expect legacy peer/engine issues on newer Node)
npm install

# Create a new post from scaffolds/post.md
npx hexo new post "<title>"

# Local preview server
npx hexo server

# Clean cache and build static site into public/
npx hexo clean && npx hexo generate
```

## Editing Conventions

- **Permalinks**: `_config.yml` uses `permalink: archives/:title.html`. Renaming a post file in `source/_posts/` changes its published URL — avoid renaming existing posts unless requested.
- **Posts**: Use UTF-8 and LF line endings. Standard front matter:
  ```yaml
  ---
  title: Post Title
  date: YYYY-MM-DD HH:mm:ss
  tags:
    - TagName
  mathjax: true   # optional, only when the post uses LaTeX math
  top: true       # optional, pins post to top via hexo-generator-index-pin-top
  ---
  ```
- **Excerpt break**: Insert `<!-- more -->` after the intro paragraph (homepage uses it to split previews).
- **Categories vs tags**: This blog uses `tags` (e.g., `LeetCode`, `数值分析`, `CCF`, `STL`, `Machine Learning`, `系统分析与设计`, `SoftwareTest`, `Java`, `面试总结`). Zero posts currently use `categories`.
- **Assets**: Put post images in `source/images/` (no spaces in new filenames) and reference them as `/images/<filename>`. Put downloadable files in `source/download/` and reference them as `/download/<filename>`. Note that `post_asset_folder: True` is enabled in `_config.yml`, though existing posts store images in `source/images/` rather than per-post folders.
- **Theme changes**: Edit `themes/next-reloaded/` only (prefer `source/_data/next.yml` overrides if introducing new theme customization, or edit `themes/next-reloaded/_config.yml` directly to match current repo style).
- **Do not commit generated files**: Never stage `public/`, `node_modules/`, `.deploy*/`, or `db.json`.

## Known Gotchas & Config Bugs

Keep these in mind so you do not accidentally propagate or break assumptions:

- **Secrets committed in config**: `_config.yml` contains `algolia.adminApiKey` (plaintext) and `themes/next-reloaded/_config.yml` contains `valine.appid`/`appkey`. Never copy, log, or leak these keys elsewhere, and flag them if touching Algolia/search config.
- **Broken reward QR images**: `themes/next-reloaded/_config.yml` references `/images/wechat_reward.png` and `/images/alipay_reward.png`, but `source/images/` only has `.jpg` versions.
- **Inactive Baidu Analytics**: `baidu_analytics` is set in root `_config.yml`, but `themes/next-reloaded` only reads `theme.baidu_analytics` (currently blank in `themes/next-reloaded/_config.yml`).
- **Language mismatch**: Root `_config.yml` sets `language: zh-Hans`, whereas `themes/next-reloaded/languages/` uses `zh-CN.yml` (no `zh-Hans.yml`).
- **Config typos/invalid YAML in `_config.yml`**:
  - `feed.limi: 20` (should be `limit: 20`).
  - `plugins:` lists `hexo-math` and `hexo-generate-feed` without YAML `-` prefixes (and the installed package is `hexo-generator-feed`). Hexo 5 auto-loads plugins from `package.json`.
  - `abbrlink` appears in ~568 older posts' front matter, but `permalink` does not use `:abbrlink`.
- **Broken sitemap URLs in `source/robots.txt`**: `Sitemap: https://leungyukshing/sitemap.xml` and `baidusitemap.xml` are missing the domain TLD (`.github.io` or `.cn`).
- **Non-Markdown file in `source/_posts/`**: `LeetCode解题报告（222）-- 81. Search in Rotated Sorted Array II` has no `.md` extension and contains raw C++ code.
- **Broken image reference**: `source/_posts/DES算法设计及C++实现.md` references `/images/DES结果.png`, which does not exist in `source/images/`.
- **Legacy `package.json` entries**: `package.json` targets Hexo 5.2.0 and pins `"node": "^10.20.1"` / `"npm": "^6.14.4"` as runtime dependencies. Do not upgrade Hexo or dependencies unless explicitly requested, and note Node 14.x compatibility when editing CI.

## Verification

Before finishing changes:
1. Check `git status` / `git diff` to ensure `db.json`, `public/`, and unrelated posts/themes were not modified.
2. For new/edited posts: verify valid YAML front matter (`---` delimiters), `<!-- more -->` marker, LF line endings, and that every local `/images/...` and `/download/...` path exists under `source/`.
3. If Node 14-compatible Hexo dependencies are installed, run `npx hexo generate` to confirm the build succeeds cleanly.
