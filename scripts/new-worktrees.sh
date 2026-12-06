#!/usr/bin/env bash
# Create N git worktrees so several agents can edit side by side.
#
# Original helper for https://github.com/zysen1/agent-orchestration-guide
# License: MIT, Copyright (c) 2026 zysen1
#
# Uses `git worktree add` only. It does not launch agents, call any network
# API, or copy gitignored files such as .env and node_modules.
# Orca reads .worktreeinclude when Orca itself creates a worktree. This
# script does not apply that file. See docs/from-zero-orca.md.

set -eu
set -o pipefail

usage() {
  cat <<'EOF'
new-worktrees.sh — 从当前 Git 仓库分出 N 棵工作树（git worktree）

用法 / Usage:
  new-worktrees.sh [选项]

选项 / Options:
  -n, --count N     要创建的棵数，1 到 12，默认 3
                    How many worktrees to create (1-12, default 3)
  -p, --prefix NAME 分支和目录名前缀，默认 agent
                    Branch and directory prefix (default: agent)
  -b, --base REF    起点提交或分支，默认 HEAD
                    Start ref (default: HEAD)
  -d, --dest DIR    工作树的父目录。默认放在仓库旁边：
                    ../<仓库名>-worktrees
                    Parent directory. Default: ../<repo>-worktrees
      --dry-run     只打印将要执行的 git 命令
                    Print the git commands and create nothing
  -h, --help        显示这份说明

做完之后 / After it runs:
  每棵工作树是 prefix-1、prefix-2…… 各自一条新分支。
  进入目录再自己打开 Claude Code、Codex 或反重力。本脚本不启动它们。

不会复制的东西 / What is not copied:
  git worktree 只检出已跟踪的文件。
  .env、.env.local、node_modules 以及其他被忽略的路径不会自动过来。
  仓库根目录如果已有 .worktreeinclude，Orca 在它自己建工作树时会按那个
  清单复制被忽略的路径。本脚本发现这个文件时只会提醒你，不会照着复制。
  依赖请在每棵工作树里自己安装，或者交给 Orca 的共享目录设置。
  不要把密钥提交进 Git。

示例 / Example:
  ./scripts/new-worktrees.sh --count 3 --prefix compare
  ./scripts/new-worktrees.sh --dry-run --count 2 --dest "$HOME/agent-wt"
EOF
}

die() {
  echo "new-worktrees: $*" >&2
  exit 2
}

count=3
prefix="agent"
base="HEAD"
dest=""
dry_run=0

while [ $# -gt 0 ]; do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    -n|--count)
      [ $# -ge 2 ] || die "missing value for $1"
      count=$2
      shift 2
      ;;
    -p|--prefix)
      [ $# -ge 2 ] || die "missing value for $1"
      prefix=$2
      shift 2
      ;;
    -b|--base)
      [ $# -ge 2 ] || die "missing value for $1"
      base=$2
      shift 2
      ;;
    -d|--dest)
      [ $# -ge 2 ] || die "missing value for $1"
      dest=$2
      shift 2
      ;;
    --dry-run)
      dry_run=1
      shift
      ;;
    --)
      shift
      break
      ;;
    -*)
      die "unknown option: $1 (try --help)"
      ;;
    *)
      die "unexpected argument: $1 (try --help)"
      ;;
  esac
done

[ $# -eq 0 ] || die "unexpected argument: $1 (try --help)"

case "$count" in
  ''|*[!0-9]*) die "count must be an integer from 1 to 12" ;;
esac
if [ "$count" -lt 1 ] || [ "$count" -gt 12 ]; then
  die "count must be an integer from 1 to 12"
fi

case "$prefix" in
  *[!A-Za-z0-9._-]*)
    die "prefix may contain only letters, numbers, dots, underscores, and hyphens"
    ;;
esac
case "$prefix" in
  [A-Za-z]*) ;;
  *) die "prefix must start with a letter" ;;
esac
if [ "${#prefix}" -gt 40 ]; then
  die "prefix must be 40 characters or fewer"
fi

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  die "run this inside a git repository that already has at least one commit"
fi

toplevel=$(git rev-parse --show-toplevel)
toplevel_abs=$(cd "$toplevel" && pwd -P)

if ! git rev-parse --verify --quiet "${base}^{commit}" >/dev/null; then
  die "cannot resolve base ref: $base"
fi
base_sha=$(git rev-parse --verify "${base}^{commit}")

if [ -z "$dest" ]; then
  dest="$(dirname "$toplevel_abs")/$(basename "$toplevel_abs")-worktrees"
fi

case "$dest" in
  /*) dest_abs=$dest ;;
  *) dest_abs=$PWD/$dest ;;
esac

parent=$(dirname "$dest_abs")
dest_name=$(basename "$dest_abs")
if [ -d "$parent" ]; then
  parent_abs=$(cd "$parent" && pwd -P)
  dest_abs="${parent_abs}/${dest_name}"
fi

case "$dest_abs" in
  "$toplevel_abs"|"$toplevel_abs"/*)
    die "destination is inside the repository ($dest_abs). Choose a sibling directory so the new worktrees are not nested in this checkout."
    ;;
esac

i=1
while [ "$i" -le "$count" ]; do
  branch="${prefix}-${i}"
  path="${dest_abs}/${branch}"
  if git show-ref --verify --quiet "refs/heads/${branch}"; then
    die "branch already exists: ${branch}"
  fi
  if [ -e "$path" ]; then
    die "path already exists: ${path}"
  fi
  i=$((i + 1))
done

print_copy_notes() {
  if [ -f "${toplevel}/.worktreeinclude" ]; then
    echo
    echo "note: ${toplevel}/.worktreeinclude exists."
    echo "Orca copies the gitignored paths listed there when Orca creates a worktree."
    echo "This script does not copy them."
  fi
  if [ -e "${toplevel}/.env" ] || [ -d "${toplevel}/node_modules" ]; then
    echo
    echo "note: .env and node_modules stay in the original checkout."
    echo "This script does not copy them into the new worktrees."
  fi
}

echo "repository: ${toplevel_abs}"
echo "base:       ${base_sha}"
echo "dest:       ${dest_abs}"

if [ "$dry_run" -eq 1 ]; then
  i=1
  while [ "$i" -le "$count" ]; do
    branch="${prefix}-${i}"
    path="${dest_abs}/${branch}"
    echo "git worktree add -b ${branch} ${path} ${base_sha}"
    i=$((i + 1))
  done
  print_copy_notes
  echo "dry-run: created nothing"
  exit 0
fi

mkdir -p "$dest_abs"

i=1
while [ "$i" -le "$count" ]; do
  branch="${prefix}-${i}"
  path="${dest_abs}/${branch}"
  git worktree add -b "$branch" "$path" "$base_sha"
  i=$((i + 1))
done

echo
echo "created ${count} worktree(s):"
i=1
while [ "$i" -le "$count" ]; do
  branch="${prefix}-${i}"
  echo "  ${dest_abs}/${branch}    branch ${branch}"
  i=$((i + 1))
done

print_copy_notes

echo
echo "next: cd into one worktree and start the agent you already use."
echo "compare later with: ./scripts/diff-worktrees.sh --base ${base_sha}"
