#!/usr/bin/env bash
# Print the safety checklist for multi-agent orchestration practice.
#
# Original helper for https://github.com/zysen1/agent-orchestration-guide
# License: MIT, Copyright (c) 2026 zysen1

set -eu
set -o pipefail

usage() {
  cat <<'EOF'
safety-checklist.sh — 打印一份编排练习的安全检查清单

用法 / Usage:
  safety-checklist.sh [选项]

选项 / Options:
      --lang cn|en|both   输出语言，默认 both（中文在前）
                          Output language (default: both, Chinese first)
  -h, --help              显示这份说明

清单只打印到终端，不改文件，不联网。
EOF
}

die() {
  echo "safety-checklist: $*" >&2
  exit 2
}

lang="both"

while [ $# -gt 0 ]; do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    --lang)
      [ $# -ge 2 ] || die "missing value for $1"
      lang=$2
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
      die "unexpected argument: $1 (try --help)"
      ;;
  esac
done

[ $# -eq 0 ] || die "unexpected argument: $1 (try --help)"

case "$lang" in
  cn|en|both) ;;
  *) die "lang must be cn, en, or both" ;;
esac

print_cn() {
  cat <<'EOF'
编排练习安全清单

[ ] 第一次只在练习文件夹里做。里面放两三份不心疼的文件。
[ ] 权限用「请求批准」。Orca 英文设置里这是 Manual。官方文档写明，新启动会带上各家的免确认参数（Yolo）。先改成 Manual。
[ ] 权限改完只对新开的对话生效。已经开着的对话，关掉重开再练。
[ ] 弹出批准时，先看它要改哪个文件、要跑哪条命令，再同意。
[ ] 同一个对话只留一个界面。聊天和终端不要同时开着这一条。
[ ] 要并排比方案，就分工作树。两个工作区打开同一个文件夹，仍会改到同一批文件。
[ ] 工作树隔开的是检出的文件，不是安全沙箱。测试库、端口、本机凭证还在同一台电脑上。
[ ] .env 和 node_modules 不会随 git worktree 自动复制。也不要把密钥提交进仓库。
[ ] 跑长任务时打开防止休眠。Mac 合上盖子仍然会睡，智能体就停。
[ ] 配对码、远程访问链接只留在自己的电脑和手机上，不要发给别人。
[ ] 分享链接谁拿到谁都能打开。未发布的稿子、客户资料和密钥不要用它传。
[ ] 没人看着的时候，不要让 Bot 删除、发布或者付款。
[ ] 只比你已经能用官方方式正常登录的 Agent。官方接不上的，不要用非官方接口或换区办法硬凑。
EOF
}

print_en() {
  cat <<'EOF'
Orchestration practice safety checklist

[ ] Practice in a scratch folder. Put two or three files you can afford to lose.
[ ] Use request-approval. In Orca's English settings that is Manual. Orca's docs say new launches include each agent's permission-bypass flag (Yolo). Switch new sessions to Manual before you practice.
[ ] Permission changes apply to conversations you open afterwards. Close the current one and start again.
[ ] When an approval appears, read the file path and the command before you allow it.
[ ] Keep one surface for a conversation. Do not leave the same thread open in chat and in a terminal.
[ ] Compare alternatives in separate worktrees. Two workspaces on the same folder still edit the same files.
[ ] A worktree isolates the checkout, not the machine. Shared databases, ports, and local credentials stay shared.
[ ] git worktree does not copy .env or node_modules. Do not commit secrets.
[ ] Keep the computer awake for a long job. Closing a MacBook lid still sleeps it, and the agent stops.
[ ] Keep pairing codes and remote links on your own computer and phone.
[ ] A share link is public to anyone who receives it. Do not put unpublished drafts, client files, or secrets on one.
[ ] When nobody is watching, do not let a bot delete, publish, or pay.
[ ] Compare only agents you can already use through their official login. If an official connection is not available, leave that agent out.
EOF
}

case "$lang" in
  cn)
    print_cn
    ;;
  en)
    print_en
    ;;
  both)
    print_cn
    echo
    print_en
    ;;
esac
