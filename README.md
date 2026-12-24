[![Hexo CI/CD](https://github.com/leungyukshing/leungyukshing.github.io/actions/workflows/ci.yml/badge.svg)](https://github.com/leungyukshing/leungyukshing.github.io/actions/workflows/ci.yml)
## 更新日志
### 2018.1.25
  + 更换了next主题
  + 增加了localsearch功能
  + 使用来必力评论插件
  + 对二级域名进行优化
  + 将网站收录进谷歌
  + 使用百度统计对网页的访问量进行统计

### 2018.3.8
  + 更换了评论插件，使用hypercomment代替来必力。
  + 清除了底部的Next字段
  + 对侧框弹出进行优化，改为手动弹出。
  + 添加了微信和支付宝打赏功能

### 2018.7.24
  + Hypercomment评论系统开始收费，评论系统暂时改回用来必力（虽然加载有点慢但是支持微信和QQ）
  + 在Coding添加了镜像仓库，打算让百度收录本网站。
  + 修改网站中链接的样式，改为蓝色。

### 2019.08.20

+ 添加Travis自动化部署

### 2020.04.10

+ coding net镜像仓库升级

### 2020.04.15

+ 域名分流提升国内页面渲染速度

### 2020.06.23

+ 使用[不蒜子](http://ibruce.info/2015/04/04/busuanzi/)进行网页浏览量统计及展示

### 2020.07.21

+ 添加post置顶功能

### 2020.10.24

+ 升级hexo和next版本

### 2021.12.11

+ 自动部署流水线切换成Github Action

### 2026.12.23

+ 清理冗余文件与旧主题（`db.json`、`.travis.yml`、`themes/landscape`、`themes/next` 及 `themes/next-reloaded` 无用上游文件），并将 Google 验证文件迁移至 `source/`
+ GitHub Actions 部署改用内置 `GITHUB_TOKEN` 与 HTTPS，升级 Action 至 v4，并移除 Coding.net 镜像配置
+ 移除未使用依赖（`hexo-algolia`、`hexo-abbrlink`、`hexo-generator-search`、`hexo-generator-seo-friendly-sitemap`、`hexo-inject`、`underscore`、`grunt`、`node`、`npm`）及 `_config.yml` 中未使用的 `algolia`/`plugins` 配置
+ 清理未被引用的图片、PDF 及 `favicon1.ico`，修复打赏二维码图片后缀为 `.jpg`
+ 新增 `AGENTS.md` 与 `.agents/skills/write-post/SKILL.md` 以辅助 AI 协作
+ 新增 Docker 容器化构建脚本 `.github/scripts/ci-build.sh` 与严格生成检查，并在 Pull Request 和 `hexo` 分支推送时验证；修复标题含未编码 `%` 时首页渲染失败；部署仅在构建通过后的 `hexo` 推送中执行

### 2026.12.24

+ 使用 Git 历史记录每篇文章的最后更新时间，并在文章页面同时显示创建时间和最后更新时间
