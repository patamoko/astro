# 同步上游主题仓库操作手册（SYNC）

本仓库是 [`cosZone/astro-koharu`](https://github.com/cosZone/astro-koharu) 的二次使用站点。
**除个人内容外，全部文件应保持与上游一致。** 本文件是长期维护的唯一操作依据。

- 当前同步基线：**v7.9.0**
- 基线提交：`chore: clean update to v7.9.0`
- 上游远程名：`upstream`（`origin` 是自己的仓库）

---

## 1. 文件归属：白名单 / 黑名单

### 1.1 个人内容白名单（可自由修改，升级时不会被上游覆盖）

| 路径 | 说明 |
|---|---|
| `src/content/blog/**` | 个人文章（仅限下面 11 篇 + 将来自己新增的） |
| `public/img/notes/**` | 文章配图 |
| `public/img/effects/avatar.jpg`、`acter.jpg` | 头像、友链头像 |
| `config/site.yaml` 中列出的「身份键」 | 见第 2 节 |
| `.env`（本地，不入库） | 环境变量 |
| `src/content/blog/tools/astro-koharu-guide.md` | 有意保留的上游中文使用指南（其余示例文章删除，见第 4 节） |

当前保留的个人文章（**升级后若发现它们丢失，从备份还原**）：

```plain
life/brave-new-world.md
life/red.md
life/qianduan.md
note/typescript-comprehensive-guide.md
note/Vue3学习笔记.md
en/life/brave-new-world.md
en/life/red.md
en/tools/shi-yong-zhi-nan.md
ja/life/brave-new-world.md
ja/life/red.md
ja/tools/shi-yong-zhi-nan.md
```

### 1.2 主题文件黑名单（禁止手改，只能跟随上游）

`src/components/**`、`src/layouts/**`、`src/lib/**`、`src/hooks/**`、`src/store/**`、`src/styles/**`、`src/i18n/**`、`src/constants/**`、`src/assets/**`、`src/features/**`、`src/pages/**`（含 `about.md`、`music.md` 在内的全部页面）、`src/scripts/**`、`scripts/**`、`cms/**`、`docker/**`、`tests/**`、`docs/**`、`api/**`、`astro.config.mjs`、`tailwind.config.mjs`、`package.json`、`pnpm-lock.yaml`、`biome.json`、`tsconfig.json`、`vercel.json`、`config/i18n-content.yaml`

> 需要改样式/组件行为时：优先找上游是否已有配置项；确实没有就向上游提 PR，或接受"升级时被覆盖"的代价，禁止长期私改。

---

## 2. `config/site.yaml` 身份键清单（唯一允许改动的 14 处）

升级时遇到该文件冲突，**一律先取上游版本**，再只覆盖下面这些键：

| 键 | 当前值 |
|---|---|
| `site.title` | 面包の博客 |
| `site.alternate` | Alex |
| `site.subtitle` | 空 |
| `site.name` | 面包 |
| `site.author` | 面包 |
| `site.description` | 面包の个人博客 |
| `site.avatar` | `/img/effects/avatar.jpg` |
| `site.defaultOgImage` | `/img/effects/avatar.jpg` |
| `site.url` | `https://mianbao.chat` |
| `site.startYear` | `2025` |
| `site.showLogo` | `false` |
| `site.keywords` | 博客 / 技术 / 前端 |
| `social` | bilibili、email(mailto)、rss |
| `friends.data` | 仅「笨笨 / https://xueres.tech」 |

其余块（`i18n`、`categoryMap`、`featuredCategories`、`featuredSeries`、`announcements`、`content`、`motion`、`moments`、`editor`、`colophon`、`postActions`、`navigation`、`comment`、`analytics`、`seo`、`bgm`、`christmas`、`bangumi`、`dev`）**保持上游默认**，需要启用时只改值不改结构。

---

## 3. 升级流程（每次同步照做）

```bash
# 首次（或换机器）需注册一次合并驱动，供 .gitattributes 使用
git config merge.ours.driver true

# 0) 准备工作区（不要在脏工作区升级）
git status                      # 必须干净
git switch -c chore/update-vX.Y.Z

# 1) 备份（CLI 内建，写入 backups/，已 gitignore）
pnpm koharu backup --full

# 2) 检查与升级
pnpm koharu update --check
pnpm koharu update              # 默认 merge：个人内容冲突自动保留本地
# 跨大版本或冲突过多时改用：pnpm koharu update --clean --tag vX.Y.Z

# 3) 依赖与内容迁移
pnpm install --frozen-lockfile
pnpm koharu migrate --check     # 有提示则执行 pnpm koharu migrate

# 4) 清理上游示例文章（见第 4 节）
bash scripts/cleanup-demo-posts.sh            # 预览
bash scripts/cleanup-demo-posts.sh --apply    # 实际删除

# 5) 检查旧版残留文件（新版本已删除的文件）
comm -23 <(git ls-files | sort) <(git ls-tree -r --name-only vX.Y.Z | sort)

# 6) 验证
pnpm check && pnpm build
pnpm preview                    # 首页 / 文章 / 搜索 / 语言切换 / 移动端

# 7) 合并回 main（确认无误后，手动执行）
```

### 每次升级必须复核的 4 件事

1. `config/site.yaml` 的 14 个身份键是否仍是个人值；
2. 11 篇个人文章是否齐全（`pnpm koharu migrate --check` 会扫描 11 篇）；
3. 上游示例文章是否被重新带回（跑第 4 节脚本）；
4. `git diff --name-status vX.Y.Z` 中除「个人文章 / 个人图片 / `config/site.yaml`」外是否还有差异——有就是漏改或残留。

---

## 4. 示例文章清理

上游每版都会调整示例文章。`scripts/cleanup-demo-posts.sh` 的规则：

- 删除**同时满足**「存在于指定上游 tag 的 `src/content/blog`」且「不在个人白名单内」的文件；
- 自己新增、上游没有的文章永远不会被删；
- 默认只预览，加 `--apply` 才真正 `git rm`。

```bash
bash scripts/cleanup-demo-posts.sh                 # 用最新 tag 预览
bash scripts/cleanup-demo-posts.sh v7.9.0 --apply  # 指定 tag 并执行删除
```

---

## 5. 回滚

| 场景 | 手段 |
|---|---|
| 撤销最近一次提交 | `git reflog` 找 SHA → `git reset --hard <sha>` |
| 回到升级前 | `pnpm koharu restore --latest`（读 `backups/*.tar.gz`） |
| 完全兜底 | 仓库外的 `git bundle` 快照（如 `astro-backups/<日期>/astro-repo-all.bundle`），`git clone <bundle>` 可完整恢复 |
| 只丢了几篇文章 | 从最近备份 tar 里单独解出 `content/blog/...` 再 `git checkout` 回来 |

**禁止操作**：`git clean -fd`（会删未跟踪的个人图片与备份）、`git push --force` 到 `main`。

---

## 6. 部署（Vercel）

- 仓库连接 `patamoko/astro` 的 `main` 分支，构建命令 `pnpm build`，输出目录 `dist`；
- Node 版本 ≥ 22.20（当前用 24），包管理器 pnpm 10.28.2；
- 环境变量在 Vercel 面板配置（参考 `.env.example`，如 `BLOG_PORT`、Umami 相关）；
- `vercel.json` 保持上游原版（含 `api/editor/og.ts` 函数声明），**不要**再叠加自定义缓存头。

---

## 7. 本地开发小抄

```bash
pnpm dev                 # 开发（会自动跑 migrate --check）
pnpm koharu new post     # 新建文章（自动生成 link）
pnpm koharu new friend   # 新建友链（写入 site.yaml）
pnpm koharu backup       # 备份
pnpm koharu generate all # 生成 LQIP / 摘要 / 相似度（可选）
```

写文章注意：

- frontmatter 用 `link`（不要用旧字段 `slug`）；
- `link` 只用小写字母、数字、连字符，避免空格与大写（否则 URL 会被转义成 `%20`）；
- 正文里提到 `<script>`、`<template>` 这类标签时，**必须写成行内代码** `` `<script>` `` 或放进代码围栏，否则会被浏览器当成真实标签执行并报 JS 错误。
