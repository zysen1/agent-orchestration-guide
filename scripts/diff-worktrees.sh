#!/usr/bin/env bash
# Summarize how sibling git worktrees differ from a base commit.
#
# Original helper for https://github.com/zysen1/agent-orchestration-guide
# License: MIT, Copyright (c) 2026 zysen1
#
# Prints a diff summary so a person can pick. It does not merge, reset,
# or delete anything, and it does not launch an agent.

set -eu
set -o pipefail

usage() {
  cat <<'EOF'
diff-worktrees.sh — 对比多棵工作树，方便并排挑

用法 / Usage:
  diff-worktrees.sh [选项] [工作树路径...]

不写路径时，列出当前仓库里除了你正站着的这一棵以外的工作树。
省略路径时需要在某个 git 工作树里运行。

选项 / Options:
  -b, --base REF      拿每棵工作树和这个提交比。默认是当前检出的 HEAD
                      Compare each worktree with this commit (default: HEAD here)
      --patch         在统计后面附上补丁，并按 --max-lines 截断
                      Include a truncated patch after the stat
      --max-lines N   补丁最多打印多少行，默认 120
                      Patch line cap (default: 120)
  -h, --help          显示这份说明

输出里有 / The summary includes:
  路径、分支、HEAD、相对 base 的新提交、工作区是否改脏、git diff --stat。
  这是给你看的摘要。脚本不会合并，也不会删分支。

示例 / Example:
  ./scripts/diff-worktrees.sh
  ./scripts/diff-worktrees.sh --base main ../myrepo-worktrees/compare-1 ../myrepo-worktrees/compare-2
  ./scripts/diff-worktrees.sh --patch --max-lines 40
EOF
}

die() {
  echo "diff-worktrees: $*" >&2
  exit 2
}

base=""
show_patch=0
max_lines=120

while [ $# -gt 0 ]; do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    -b|--base)
      [ $# -ge 2 ] || die "missing value for $1"
      base=$2
      shift 2
      ;;
    --patch)
      show_patch=1
      shift
      ;;
    --max-lines)
      [ $# -ge 2 ] || die "missing value for $1"
      max_lines=$2
      shift 2
      ;;
    --)
      shift
      break
      ;;
    -*)
      die "unknown option: $1 (try --help)"
      ;;
    *)
      break
      ;;
  esac
done

case "$max_lines" in
  ''|*[!0-9]*) die "max-lines must be a positive integer" ;;
esac
if [ "$max_lines" -lt 1 ] || [ "$max_lines" -gt 5000 ]; then
  die "max-lines must be from 1 to 5000"
fi

paths=""
add_path() {
  if [ -z "$paths" ]; then
    paths=$1
  else
    paths="${paths}
$1"
  fi
}

if [ $# -gt 0 ]; then
  while [ $# -gt 0 ]; do
    add_path "$1"
    shift
  done
else
  if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    die "name the worktree paths, or run this inside a git worktree"
  fi
  here=$(cd "$(git rev-parse --show-toplevel)" && pwd -P)
  current=""
  while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in
      worktree\ *)
        current=${line#worktree }
        current_abs=$(cd "$current" && pwd -P)
        if [ "$current_abs" != "$here" ]; then
          add_path "$current_abs"
        fi
        ;;
    esac
  done <<EOF
$(git worktree list --porcelain)
EOF
fi

if [ -z "$paths" ]; then
  echo "no other worktrees to compare."
  echo "create some with ./scripts/new-worktrees.sh, or pass paths explicitly."
  exit 0
fi

if [ -z "$base" ]; then
  if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    die "pass --base REF when you are not standing in the original repository"
  fi
  base="HEAD"
fi

if ! git rev-parse --verify --quiet "${base}^{commit}" >/dev/null 2>&1; then
  # The base might only resolve once we are inside a listed worktree.
  first=$(printf '%s\n' "$paths" | head -n 1 || true)
  if ! git -C "$first" rev-parse --verify --quiet "${base}^{commit}" >/dev/null 2>&1; then
    die "cannot resolve base ref: $base"
  fi
  base_sha=$(git -C "$first" rev-parse --verify "${base}^{commit}")
else
  base_sha=$(git rev-parse --verify "${base}^{commit}")
fi

echo "base ${base_sha}"
echo "this summary is for picking. nothing is merged or deleted."
echo

printf '%s\n' "$paths" | while IFS= read -r path; do
  [ -n "$path" ] || continue
  if [ ! -d "$path" ]; then
    echo "missing path: $path" >&2
    exit 2
  fi
  if ! git -C "$path" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "not a git worktree: $path" >&2
    exit 2
  fi

  branch=$(git -C "$path" rev-parse --abbrev-ref HEAD)
  head=$(git -C "$path" rev-parse --short HEAD)
  echo "== ${path}"
  echo "branch: ${branch}"
  echo "head:   ${head}"

  ahead=$(git -C "$path" rev-list --count "${base_sha}..HEAD")
  echo "commits since base: ${ahead}"
  if [ "$ahead" -gt 0 ]; then
    git -C "$path" log --oneline "${base_sha}..HEAD"
  fi

  status=$(git -C "$path" status --short)
  if [ -n "$status" ]; then
    echo "uncommitted:"
    printf '%s\n' "$status"
  else
    echo "uncommitted: clean"
  fi

  echo "diff --stat:"
  stat=$(git -C "$path" diff --stat "$base_sha")
  if [ -n "$stat" ]; then
    printf '%s\n' "$stat"
  else
    echo "(no diff against base)"
  fi

  if [ "$show_patch" -eq 1 ]; then
    echo "patch (first ${max_lines} lines):"
    git -C "$path" diff "$base_sha" | head -n "$max_lines" || true
  fi
  echo
done
