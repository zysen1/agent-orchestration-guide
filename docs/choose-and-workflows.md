# 怎么选，以及几套用法

先记住一句：下面是社区里常用的分工，方便你开工，不是排名。三家都在改，你手上的版本以官网为准。小改动用一个 Agent 就够，不必为了用上工具而用。

| 你现在要做的事 | 先打开 |
| --- | --- |
| 几家同时交一版方案，你并排看 Diff，只合你要的改动 | Orca |
| 一个写、一个审，出了问题当场说清楚；同一条对话里中途换模型 | T3 Code |
| 人出门了，用手机接回家里那台电脑上正在跑的任务 | Paseo。Orca 自己也有手机遥控 |
| 让 Agent 去点桌面软件，把导出的文件重新打开看 | Cua |
| 让 Agent 去点已经登录的网页，而且别占用你正在看的标签 | ego lite |

原理和「电话 / 信箱」的说法在 [principles](principles.md)。Orca 的第一次安装在 [from-zero-orca](from-zero-orca.md)。

## 全员同题对比

适合：你这台电脑上，Claude Code、Codex、反重力已经能在终端里正常用，你想知道同一道题谁更适合，而不是谁全面更强。

做法：

1. 仓库至少有一次提交。用 Orca 的工作树，或者本仓库的 `scripts/new-worktrees.sh`，从同一个起点分出几棵。
2. 每棵工作树只开一家 Agent。把 [同题对比](../prompts/same-task-compare.md) 原样发给每一家。不要把别人的答案贴给下一家。
3. 都停了之后，用 `scripts/diff-worktrees.sh` 或 Orca 的 Diff 看每棵改了什么。
4. 只合你要的那份。其他分支留着，直到你确认不需要。

国内模型不要先假设都能接进 Orca。T3 Code 的产品说明把 Muse Code 列在可以接通的 Harness 里；Orca 的支持列表里也有 Muse Code，文档指向 Meta。能不能登录，以 [Muse Code 文档](https://dev.meta.ai/docs/muse-code) 和你打开 T3 / Orca 时实际检测到的结果为准。列表里没有、或者登录失败的，这一轮就不要算进去。

官方接不上的，不要用非官方接口硬凑。

## 一写一审

适合：同一件事要做几轮，而且你希望审的人专门找茬。

用 T3 Code 把角色定死。提示词在 [写作者](../prompts/writer.md)、[审稿者](../prompts/reviewer.md)、[协调者](../prompts/coordinator.md)。

一轮的顺序：

1. 协调者写明：谁写、谁审、出了问题退给谁。审稿者不改文件，除非你单独批准下一轮。
2. 写的人交文件、改了什么、他怎么确认过。
3. 审的人按真实用户的顺序走一遍。每个问题带上复现步骤：从哪开始、点了什么、看到了什么、预期是什么。
4. 有异议就退回写的人，让他对着步骤改。不要收成一句「整体完成度很高」。
5. 你只看 Diff 和复现步骤，决定合还是再来一轮。

跨家一起干，用 T3 的 `delegate_task`，让子对话留在那一家自己的历史里。同一家里面换模型，通常还是原会话。换成另一家再接着同一条线程，官方写明交接有损耗。见 [T3 v0.1.0 说明](https://github.com/pingdotgg/t3code/releases/tag/v0.1.0) 和 [子任务文档](https://t3.codes/docs/subagents)。

开头那种「你没看我代码」的来回，就是这套分工要逼出来的对话：审的人必须指出具体位置，写的人必须对着那个位置回答。

## 拉到同一张桌上

适合：任务能拆开，队友之间的问题不必每句都经过你。

在 Orca 里，这是邮箱和 Bot 群：每个 Bot 有名字，群里可以互相点名。远程成员的回复回到你这条帖子下面。见 [Bots](https://orca.dev/docs/bots)。实验中的编排命令也可以让工人按地址发信，见 [Orchestration](https://orca.dev/docs/cli/orchestration)。第一次使用如果实验面板打不开，就先用 Bot 或几棵工作树，不要卡在那组命令上。

在 Paseo 里，Agent 按 ID 互发提示词，也可以各自拿一棵工作树。见 [Paseo 编排文档](https://paseo.sh/docs/orchestration)。

你要先写好谁做什么。没有分工的群，只是多了几个同时改文件的进程。

## 自己做一个常驻 Bot

适合：有一类活你会反复叫它做。给它一个身份、一套边界，在 Slack、Linear 或 GitHub 里 @ 它。它在自己的工作树里改，你回来看 Pull Request。

这和给一个常驻助手派活是同一类用法。Orca 的 Bot 跑在你指定的那台电脑上，用的是那台电脑上已经登录的 Claude Code、Codex 或其他支持的 Agent。默认只有你能叫它。你如果把别人加进「谁可以叫它」，对方就是在用你的权限、你的电脑。见 [Bot security](https://orca.dev/docs/bots/security) 和 [Connectors](https://orca.dev/docs/bots/connectors)。

身份说明用 [Bot 身份](../prompts/bot-identity.md)。至少写清这三条：

- 改代码时使用单独的工作树，不要动你正在用的检出。
- 没人看着的时候，不做删除、发布、付款。
- 拿不准的批准，停下来问你。

电脑要醒着。Slack、GitHub、Linear 来的请求，Orca 文档写明会等电脑回来，最多大约一天。

## 出门用手机接着指挥

两家都能做，场景稍微不一样。

- 家里已经开着 Orca，你要看进度、补一句、批权限：用 Orca 手机端。配对见 [Mobile](https://orca.dev/docs/mobile)。智能体还在原来那台电脑上。
- 你想把「手机接回家里这台常开的电脑」当成主界面，桌面、手机、网页、命令行走的是同一套 daemon：用 [Paseo](https://paseo.sh/)。下载在 [paseo.sh/download](https://paseo.sh/download)。桌面版打开就会起本地 daemon。手机配对在 Settings → 你的主机 → Pair Device，或者命令行 `paseo daemon pair`。中继默认要你自己打开，流量端到端加密。也可以走 Tailscale 直连。见 [Connectivity](https://paseo.sh/docs/connectivity)。

出门前都要确认电脑不会睡。合盖的 Mac 会睡，手机没有可连的对象。

配对码留在自己的设备上。

## 网页验收和桌面软件

文件和命令行能直接核对的，就不要绕去点界面。

需要点已经登录的网页时，用 [ego lite](https://lite.ego.app/)。它是你和 Agent 一起用的 Chromium 浏览器，Agent 通过 `ego-browser` 在自己的 Space 里操作，你原来的标签还在。文档说明：页面内容会被 Agent 读走并交给它使用的模型；浏览器数据留在本机，并不等于页面内容不会进入模型上下文。从只读的核对开始。介绍在 [产品说明](https://lite.ego.app/document/en/docs/product-introduce)，仓库在 [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite)。

需要点本机桌面软件时，用 [Cua](https://cua.ai/) 的 Cua Driver。官方 Quickstart 在 [cua.ai/docs/cua-driver/quickstart](https://cua.ai/docs/cua-driver/quickstart)。macOS 上 Homebrew 的 cask 名是 `cuadriver`（[formulae.brew.sh/cask/cuadriver](https://formulae.brew.sh/cask/cuadriver)）：

```bash
brew install --cask cuadriver
```

系统要求和推荐安装路径以 Quickstart 为准，这里不复述会过期的版本号。源码在 [trycua/cua](https://github.com/trycua/cua) 的 `libs/cua-driver`。

验收导出时，用 [打开刚导出的图](../prompts/open-the-export.md)。它说导出完成之后，你要看到它把文件重新打开，并报告真实路径、尺寸，以及标题有没有被裁掉。

## 一段可以照着做的下午

1. 终端里确认一家 Agent 能回答。
2. 按 [从零](from-zero-orca.md) 装上 Orca，权限设为 Manual，在 `examples/practice` 的副本里改完清单。
3. 如果这次要对比，分三棵工作树，跑同题提示词，用 `diff-worktrees.sh` 看摘要。
4. 如果这次要互审，打开 T3 Code，按写作者和审稿者的提示词走一轮。
5. 出门前打开防止休眠，配好你要用的那个手机端。配对码留在自己的设备上。
