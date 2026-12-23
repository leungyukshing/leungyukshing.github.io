---
name: write-post
description: >-
  Use this skill when creating, formatting, or editing a blog post in
  `source/_posts/` for this Hexo (`next-reloaded`) blog.
---

# Write or Edit a Blog Post

Follow this checklist whenever adding or updating a post in `source/_posts/`.

## Steps

1. **Choose the filename carefully**
   - Site permalink is `archives/:title.html` (derived from the post filename).
   - For new posts, use a concise, URL-friendly filename ending in `.md` (no spaces if avoidable).
   - Do **not** rename existing posts unless explicitly asked, as that breaks existing URLs.

2. **Add valid YAML front matter**
   - Use LF line endings and wrap front matter in `---` delimiters.
   - Standard fields:
     ```yaml
     ---
     title: Post Title
     date: YYYY-MM-DD HH:mm:ss
     tags:
       - TagName
     mathjax: true   # include only if the post uses LaTeX math
     top: true       # include only if the post should be pinned to the top
     ---
     ```
   - Reuse existing tags where appropriate (e.g., `LeetCode`, `数值分析`, `CCF`, `STL`, `Machine Learning`, `系统分析与设计`, `SoftwareTest`, `Java`, `面试总结`, `Operating System`, `AI Algorithm`, `Android`, `python`, `Verilog`).
   - Do not add `abbrlink:` (it is not used by the current permalink format).
   - Avoid `categories:` unless the user asks to start using categories (the menu link is disabled and no existing posts use them).

3. **Add an excerpt marker**
   - Place `<!-- more -->` after the opening intro paragraph so the homepage shows a clean preview.

4. **Handle local assets**
   - Save images in `source/images/` (prefer lowercase hyphenated names without spaces) and link them as `![alt](/images/<filename>)`.
   - Save downloadable files in `source/download/` and link them as `[label](/download/<filename>)`.
   - Confirm every referenced local `/images/...` and `/download/...` file exists on disk.

5. **Verify before finishing**
   - Confirm valid YAML front matter, `<!-- more -->`, LF line endings, and working local asset paths.
   - If dependencies are available in a compatible Node environment (CI uses Node 14.x), run `npx hexo generate` to verify rendering.
   - Check that `db.json` and `public/` are not staged/modified.
   - Do not run `npx hexo deploy`; pushing to the `hexo` branch triggers GitHub Actions deployment.
