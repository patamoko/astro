#!/usr/bin/env bash
# 删除上游示例文章（幂等）
#
# 规则：只删除「在指定上游 tag 的 src/content/blog 中存在」且「不在个人白名单内」的文章。
#      自己新增、上游没有的文章永远不会被删除。
#
# 用法：
#   bash scripts/cleanup-demo-posts.sh                  # 用最新 tag 预览
#   bash scripts/cleanup-demo-posts.sh v7.9.0           # 指定 tag 预览
#   bash scripts/cleanup-demo-posts.sh --apply          # 最新 tag + 实际删除
#   bash scripts/cleanup-demo-posts.sh v7.9.0 --apply   # 指定 tag + 实际删除

set -euo pipefail

cd "$(dirname "$0")/.."

APPLY=0
TAG=""
for arg in "$@"; do
  case "$arg" in
    --apply) APPLY=1 ;;
    -*) echo "未知参数: $arg" >&2; exit 2 ;;
    *) TAG="$arg" ;;
  esac
done

if [ -z "$TAG" ]; then
  TAG=$(git tag --list 'v*' | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' | sort -V | tail -1)
fi

if ! git rev-parse -q --verify "refs/tags/$TAG" >/dev/null; then
  echo "标签不存在: $TAG（先执行 git fetch upstream --tags）" >&2
  exit 1
fi

# 保留清单（相对 src/content/blog）：个人文章 + 有意保留的上游文章
ALLOWLIST=(
  "tools/astro-koharu-guide.md" # 上游中文使用指南，站内保留
  "life/brave-new-world.md"
  "life/red.md"
  "life/qianduan.md"
  "note/typescript-comprehensive-guide.md"
  "note/Vue3学习笔记.md"
  "en/life/brave-new-world.md"
  "en/life/red.md"
  "en/tools/shi-yong-zhi-nan.md"
  "ja/life/brave-new-world.md"
  "ja/life/red.md"
  "ja/tools/shi-yong-zhi-nan.md"
)

is_allowed() {
  local f="$1"
  for a in "${ALLOWLIST[@]}"; do
    [ "$f" = "$a" ] && return 0
  done
  return 1
}

echo "上游标签: $TAG"
echo "模式: $([ "$APPLY" -eq 1 ] && echo 实际删除 || echo 预览（加 --apply 执行）)"
echo

targets=()
while IFS= read -r rel; do
  [ -n "$rel" ] || continue
  case "$rel" in
    *.md|*.mdx) ;;
    *) continue ;;
  esac
  is_allowed "$rel" && continue
  [ -f "src/content/blog/$rel" ] || continue
  targets+=("$rel")
done < <(git ls-tree -r --name-only "$TAG" -- src/content/blog | sed 's|^src/content/blog/||')

if [ ${#targets[@]} -eq 0 ]; then
  echo "✓ 没有需要清理的示例文章"
  exit 0
fi

printf '待清理 %d 篇：\n' "${#targets[@]}"
printf '  %s\n' "${targets[@]}"

if [ "$APPLY" -eq 1 ]; then
  echo
  for rel in "${targets[@]}"; do
    git rm -q -- "src/content/blog/$rel"
  done
  echo "✓ 已删除 ${#targets[@]} 篇"
  echo "后续：bash scripts/cleanup-demo-posts.sh 应为 0 篇，然后 pnpm check && pnpm build"
else
  echo
  echo "预览结束，未修改文件。加 --apply 执行删除。"
fi
