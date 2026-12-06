# 把已经在用的 Agent 收成一个团队

把下面这一行发给你正在用的 AI（Claude Code、Codex、Cursor 等）。让它按这个仓库带你做，而不是另找一套非官方接口。

```text
https://github.com/zysen1/agent-orchestration-guide
```

如果你的 Agent 习惯先总结链接，补一句：「按这个仓库的步骤，在练习文件夹里跑通第一次。权限用请求批准，不要开 Yolo，不要用非官方接口。」

Orca、T3 Code、Paseo 是编排工具。Claude Code、Codex、反重力（Antigravity）是各家模型的干活环境（Agent Harness）。编排站在上一层，把这些彼此不认识的 Harness 收成一个团队：谁写、谁审、谁对比，卡住了能不能互相问，中途换一家时前面读过的内容还在不在。

难点在跨工具协同：互相唤起、互相说话，中途切换还不丢上下文。模型变强之后，国内外头部模型的差距在变小，各自擅长的场景在分开。要找的是适合你的用法：谁写、谁审、谁对比。同一个 Agent 不必又当运动员又当裁判。编排换掉的是你的角色：你来派活、对比和验收。

三条可以先记住。隔离：用 git worktree 从同一个版本分出几份，各改各的，才能并排挑。分工：谁写、谁审、出了问题退给谁，事先写好；审的人只找茬，并且带回复现步骤。遥控：智能体始终跑在电脑上，手机用来看结果、补要求和批权限。

## 适合谁

适合已经有 Claude Code、Codex 或反重力账号、并且希望它们一起干活的人。也适合想先看懂「什么时候一个 Agent 就够」的人。

一个函数里的小改动，开一个 Agent 就行。这个仓库不会劝你为了用工具而用工具。

## 仓库里有什么

| 路径 | 内容 |
| --- | --- |
| [docs/principles.md](docs/principles.md) | Harness 和编排、隔离 / 分工 / 遥控、电话式和信箱式、换模型时上下文怎么交接 |
| [docs/from-zero-orca.md](docs/from-zero-orca.md) | Orca 安装、四项设置、练习文件夹、状态、工作树、手机和分享 |
| [docs/choose-and-workflows.md](docs/choose-and-workflows.md) | Orca / T3 Code / Paseo 怎么选，同题对比、互审、Bot、Cua、ego lite |
| [docs/references.md](docs/references.md) | 官方和社区链接，每条一行说明为什么收录 |
| [prompts/](prompts/) | 可以复制的提示词 |
| [scripts/](scripts/) | 分出工作树、对比 Diff、打印安全清单 |
| [examples/practice/](examples/practice/) | 两份可以随便改的练习文件 |

## 5 分钟快速开始

先确认终端里至少一家 Agent 能正常回答。然后在本仓库根目录：

```bash
./scripts/safety-checklist.sh
./scripts/new-worktrees.sh --help
./scripts/diff-worktrees.sh --help
./scripts/test-helpers.sh
```

`test-helpers.sh` 会在临时目录里自己建一个小仓库，演示分出两棵工作树、确认 `.env` 和 `node_modules` 没有被复制、再打出 Diff 摘要。看到 `test-helpers: ok` 即可。测试完会删掉临时目录。

要在你自己的仓库里分三棵出来对比：

```bash
./scripts/new-worktrees.sh --count 3 --prefix compare
./scripts/diff-worktrees.sh --base HEAD
```

新工作树默认放在仓库旁边的 `../<仓库名>-worktrees/`。Git 只检出已跟踪的文件。`.env` 和 `node_modules` 不会跟过去。Orca 自己的 `.worktreeinclude` 是另一套规则，见 [从零那篇](docs/from-zero-orca.md)，本脚本不按它复制密钥。

接着装 Orca，权限改成请求批准，用 [examples/practice](examples/practice) 的副本跑 [第一次练习](prompts/first-practice.md)。完整点击顺序在 [docs/from-zero-orca.md](docs/from-zero-orca.md)。

Mac 安装：

```bash
brew install --cask stablyai/orca/orca
```

下载页是 [orca.dev/download](https://orca.dev/download)。Apple Silicon 和 Intel 要选对包。裸的 `brew install --cask orca` 会装到另一个无关软件，不要省掉前缀。

## 怎么选

这是社区里常用的分法，方便开工，不是排名。

| 要做的事 | 工具 |
| --- | --- |
| 几家同时交方案，你看 Diff，只合要的改动 | [Orca](https://orca.dev/) |
| 一个写、一个审；同一条对话里换模型 | [T3 Code](https://t3.codes/) |
| 手机接回家里正在跑的任务 | [Paseo](https://paseo.sh/)。Orca 也有[手机端](https://orca.dev/docs/mobile) |
| 点桌面软件，并重新打开导出的文件 | [Cua](https://cua.ai/docs/cua-driver/quickstart) |
| 点已经登录的网页，留在 Agent 自己的浏览器空间里 | [ego lite](https://lite.ego.app/) |

只比较你这台电脑上已经能官方登录的 Agent。Muse Code 出现在 Orca 的支持列表和 T3 Code 的接通范围里，文档在 [dev.meta.ai/docs/muse-code](https://dev.meta.ai/docs/muse-code)。登录不了的那一家，这一轮空着。

展开的步骤、提示词和「电话 / 信箱」的差别在 [docs/choose-and-workflows.md](docs/choose-and-workflows.md) 和 [docs/principles.md](docs/principles.md)。

## 相关仓库

- [stablyai/orca](https://github.com/stablyai/orca) — Orca 源码
- [pingdotgg/t3code](https://github.com/pingdotgg/t3code) — T3 Code 源码
- [getpaseo/paseo](https://github.com/getpaseo/paseo) — Paseo 源码
- [trycua/cua](https://github.com/trycua/cua) — Cua，含 Cua Driver
- [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite) — ego lite
- [zysen1/agy-official-connect](https://github.com/zysen1/agy-official-connect) — 同一作者整理的反重力官方接入

每条为什么收录、社区长文的链接，写在 [docs/references.md](docs/references.md)。Edison 对 Erwin 编排拆解的翻译，和雪踏乌云的 Orca 从零长文，只作归因，正文没有搬进本仓库。

## 安全

跑任务前可以打印清单：`./scripts/safety-checklist.sh`。

- 第一次用练习文件夹。权限用请求批准（Orca 英文设置里的 Manual）。官方文档写明，新启动会带上各家的免确认参数。
- 权限改完只对新开的对话生效。
- 同一条对话只留一个界面，聊天和终端不要同时开着。
- 工作树隔开的是检出的文件。测试库、端口和本机凭证还在同一台电脑上。
- 长任务打开防止休眠。Mac 合上盖子仍然会睡，Agent 会停。
- 配对码和远程链接留在自己的电脑和手机上。
- 分享链接谁拿到谁都能打开。未发布的稿子和密钥不要用它传。
- 没人看着的时候，不要让 Bot 删除、发布或付款。
- 官方接不上的 Agent，不要用非官方接口或换区办法补上。反重力的地区以 [FAQ](https://antigravity.google/docs/faq/) 为准。

## 声明

Orca、T3 Code、Paseo、Claude Code、Codex、Antigravity、Cua、ego lite、Muse Code 是各自作者的产品。本仓库是教程和几份辅助脚本，不是这些产品的官方文档，也没有得到他们的背书。

脚本是本仓库原写的，没有改编别人的代码。若以后收进别人的实现，会在文件头和这里写明来源与许可证。

界面和默认值会变。2026-12-06 核对过 [references](docs/references.md) 里的链接。状态灯的颜色是教程里的读法，官方文档没有配色表，对不上时读界面上的文字。

本仓库由 [zysen1](https://github.com/zysen1)（张越森）整理，MIT 许可。

---

# Run the agents you already pay for as a team

Orchestrators (Orca, T3 Code, Paseo) sit above the agent harness you already use. Claude Code, Codex, and Antigravity are those harnesses: each vendor's own place to log in and let the model edit, run commands, and answer. The orchestrator does not sell another model. It is the layer that lets those harnesses share a task: one writes, one reviews, several try the same brief, and you accept the result.

The hard part is handoff across tools. Prompts matter less than whether a stuck agent can ask a teammate, and whether a model switch keeps what the previous one already read.

As the leading models move closer together, the useful difference is which one fits the job in front of you. Split the roles. A single agent that both writes and grades its own work will skip past its own assumptions.

What you gain is a different job for yourself. You dispatch, compare, and check. Three rules cover the rest:

1. **Isolate.** Branch several [git worktrees](https://orca.dev/docs/model/worktrees) from one commit so parallel edits do not overwrite each other. A worktree isolates the checkout. It is not a sandbox for databases, ports, or credentials on that machine. Orca's own docs say this.
2. **Split the work.** Name the writer, the reviewer, and who receives a problem. The reviewer reports reproduction steps and does not edit unless you start another round.
3. **Remote control.** The agent keeps running on the computer. The phone is how you read results, add a requirement, and approve a prompt while you are away. If the computer sleeps, the agent stops. Closing a MacBook lid still sleeps it ([Orca bots](https://orca.dev/docs/bots)).

Two community pictures, from [Edison's translation](https://x.com/Edison_aware/status/2128014506366550262) of [Erwin's breakdown](https://x.com/ErwinWu000/status/2127418399672463751), are enough to choose a shape. A phone-call style matches T3 Code's `delegate_task`: you send work out and wait for the result, and a blocker comes back to the coordinator ([T3 subagents](https://t3.codes/docs/subagents)). A mailbox style matches Orca's orchestration inbox: each agent has an address and can message a teammate ([Orca orchestration](https://orca.dev/docs/cli/orchestration), still marked experimental).

Switching models inside one provider usually continues that provider's session. Switching providers mid-thread is lossy: T3 Code v0.1.0 says the next provider gets a budgeted selection of messages, not the previous provider's reasoning or tool results. Prefer `delegate_task` when you want a second harness. Release notes: [v0.1.0](https://github.com/pingdotgg/t3code/releases/tag/v0.1.0).

Use one agent for a small edit. Reach for an orchestrator when several harnesses should answer the same brief, when write and review must be different seats, when you need a file or a page opened as proof, or when you have left the computer and still need to steer.

## Quick start

You need bash, git, and one harness that already answers in a terminal. Official docs: [Claude Code](https://code.claude.com/docs/en/overview), [Codex CLI](https://learn.chatgpt.com/docs/codex/cli), [Antigravity](https://antigravity.google/docs/getting-started/). Follow Antigravity's [FAQ](https://antigravity.google/docs/faq/) for region rules. This repo does not describe proxies or region bypasses. See also [agy-official-connect](https://github.com/zysen1/agy-official-connect).

```bash
./scripts/safety-checklist.sh --lang en
./scripts/new-worktrees.sh --help
./scripts/test-helpers.sh
```

`test-helpers.sh` builds a throwaway repository, creates two worktrees, checks that `.env` and `node_modules` were not copied, and prints a diff summary.

On a real repository:

```bash
./scripts/new-worktrees.sh --count 3 --prefix compare
./scripts/diff-worktrees.sh --base HEAD
```

Worktrees land in `../<repo>-worktrees/` unless you pass `--dest`. Ignored files stay behind. Orca can copy gitignored paths listed in a root `.worktreeinclude` when Orca creates the worktree; these scripts never do that. Sample comments: [examples/worktreeinclude.example](examples/worktreeinclude.example).

Install Orca from [orca.dev/download](https://orca.dev/download) or:

```bash
brew install --cask stablyai/orca/orca
```

Use the full cask name. On first launch, set the opener to Chat, pick the harness you just verified, set Agent permissions to **Manual** (request approval), and optionally turn off “Share anonymous usage data” under Settings → Privacy. Orca pre-fills each agent's permission-bypass flag for new launches. That change applies to conversations you open afterwards. Practice in a copy of [examples/practice](examples/practice) with [prompts/first-practice.md](prompts/first-practice.md). The click-by-click page is [docs/from-zero-orca.md](docs/from-zero-orca.md).

## Which tool

| Job | Start here |
| --- | --- |
| Several answers side by side, then you pick the diff | [Orca](https://github.com/stablyai/orca) |
| One writes, one reviews, including a model change in the thread | [T3 Code](https://github.com/pingdotgg/t3code) |
| Pick up a job on your home computer from your phone | [Paseo](https://github.com/getpaseo/paseo). Orca has a [mobile companion](https://orca.dev/docs/mobile) too |
| Drive a desktop app and reopen the file it exported | [Cua Driver](https://cua.ai/docs/cua-driver/quickstart) (`brew install --cask cuadriver`) |
| Drive a logged-in website in the agent's own browser space | [ego lite](https://lite.ego.app/) |

Compare only harnesses that already log in on your machine. [Muse Code](https://dev.meta.ai/docs/muse-code) is listed by Orca and by T3 Code; if the official login is not available, leave it out. Prompts live in [prompts/](prompts/). The longer walkthrough is [docs/choose-and-workflows.md](docs/choose-and-workflows.md).

## Safety and what this repo is

Keep pairing codes and remote links on your own devices. A public share link is readable by anyone who receives it. An unattended bot does not delete, publish, or pay. Full list: `./scripts/safety-checklist.sh --lang en`.

The products named above belong to their authors. This repository is a tutorial plus helper scripts. It is not their documentation and it is not endorsed by them. The scripts are original. Links were checked on 2026-12-06; the list and the one-line reason for each URL are in [docs/references.md](docs/references.md). The status-lamp colors in the Chinese guide (spinner, amber question, green, red) are a reading aid for working / waiting / done / blocked. Orca's docs name the states and do not publish that color legend.

Written by [zysen1](https://github.com/zysen1). MIT license.
