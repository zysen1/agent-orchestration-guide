# 出处

每条都写了「为什么收录」。链接在 2026-12-06 用 HTTP 请求核对过，当时都返回 200。X 上的两篇社区长文另外用 oEmbed 核对了作者和开头，本仓库没有转载正文。

产品界面会改。设置名对不上时，以当时的官方页面为准。

## 本仓库作者

- [zysen1/agy-official-connect](https://github.com/zysen1/agy-official-connect) — 同一作者整理的反重力官方接入说明。本仓库提到反重力时，接入方式以那边的官方允许范围为准。

## Orca

- [orca.dev/download](https://orca.dev/download) — 桌面版下载。Mac 在这里分 Apple Silicon 和 Intel，页面上有 Homebrew 命令。
- [安装文档](https://orca.dev/docs/install) — 核对了 `brew install --cask stablyai/orca/orca`、裸名 `orca` 是另一个 cask、以及 Linux 上命令叫 `orca-ide` 的原因。
- [Orca 是什么](https://orca.dev/docs) — 官方对「桌面 IDE、每项任务一棵工作树、用你自己的订阅」的说明。
- [设置](https://orca.dev/docs/settings) — Chat / Terminal、Manual / Auto / Yolo、Keep computer awake、公开分享链接的开关。
- [支持的 Agent](https://orca.dev/docs/agents/supported) — 新启动会预填各家的免确认参数；工作树不是沙箱；列表里有 Claude Code、Codex、Antigravity、Muse Code。
- [Chat UI](https://orca.dev/docs/agents/native-chat) — 聊天界面的范围，以及已有对话会保持自己的权限模式。
- [隐私与遥测](https://orca.dev/docs/telemetry) — 关掉 “Share anonymous usage data” 的位置。同页说明：公开分享的内容，拿到链接的人可以打开。
- [工作树](https://orca.dev/docs/model/worktrees) — `.worktreeinclude` 和 `orca.yaml` 的 `sharedDirectories` 分别复制什么、链接什么。
- [编排命令](https://orca.dev/docs/cli/orchestration) — Run、任务、邮箱、`send --to`。文档标明这是实验功能，面板可能暂时不可用。
- [手机](https://orca.dev/docs/mobile) — 配对码、Relay 和大约 10 分钟过期。
- [Bots](https://orca.dev/docs/bots) — 常驻 Bot、Slack / Linear / GitHub，以及「合盖仍然会睡」。
- [Bot 连接器](https://orca.dev/docs/bots/connectors) — 在这三个产品里怎么 @ 到它。
- [Bot 安全](https://orca.dev/docs/bots/security) — 它够得着什么；别人来叫它时，用的是你的权限。
- [stablyai/orca](https://github.com/stablyai/orca) — 源码仓库，GitHub 上标的许可证是 MIT。

## T3 Code

- [t3.codes](https://t3.codes/) — 官网。自述是编码 Agent 的开源控制面，用你自己的订阅。
- [文档目录](https://t3.codes/docs) — 文档入口。
- [子任务和委派](https://t3.codes/docs/subagents) — `delegate_task` 可以指定另一家、另一棵工作树或另一台已连接的机器。
- [pingdotgg/t3code](https://github.com/pingdotgg/t3code) — 源码仓库，GitHub 上标的许可证是 MIT。商标和名字的使用以仓库里的 TRADEMARK 说明为准，本仓库不使用他们的标志。
- [v0.1.0 发布说明](https://github.com/pingdotgg/t3code/releases/tag/v0.1.0) — 同一家内部换模型通常延续原会话；换成另一家时交接有损耗；跨家协作官方建议用 `delegate_task`。

## Paseo

- [paseo.sh](https://paseo.sh/) — 官网。
- [下载](https://paseo.sh/download) — 桌面版。打开后本地 daemon 会起来。
- [连接](https://paseo.sh/docs/connectivity) — 手机经中继或 Tailscale 接回 daemon。中继要自己打开。
- [编排](https://paseo.sh/docs/orchestration) — Agent 按 ID 互发提示词，也可以分工作树。
- [getpaseo/paseo](https://github.com/getpaseo/paseo) — 源码仓库。GitHub 许可证字段不是一个标准的 SPDX 标识，以仓库里的许可证文件为准。

## 三家 Harness

- [Claude Code](https://code.claude.com/docs/en/overview) — 官方文档入口。
- [Codex CLI](https://learn.chatgpt.com/docs/codex/cli) — 本次核对时，`https://developers.openai.com/codex/cli` 会跳到这里。
- [openai/codex](https://github.com/openai/codex) — Codex 的代码仓库。
- [反重力入门](https://antigravity.google/docs/getting-started/) — 官方安装和第一次运行。
- [反重力 FAQ](https://antigravity.google/docs/faq/) — 地区和账号以这里为准。本仓库不写绕过办法。
- [Muse Code](https://dev.meta.ai/docs/muse-code) — Meta 的官方文档。Orca 支持列表和 T3 Code 的产品说明里都出现了 Muse Code。登录失败就不要算进同题对比。

## 桌面和浏览器

- [Cua](https://cua.ai/) — 桌面操作驱动的产品页。
- [Cua Driver Quickstart](https://cua.ai/docs/cua-driver/quickstart) — 安装和权限以这篇为准。
- [Homebrew cask cuadriver](https://formulae.brew.sh/cask/cuadriver) — 核对了 `brew install --cask cuadriver` 这个名字。
- [trycua/cua](https://github.com/trycua/cua) — 源码。Cua Driver 的说明在 `libs/cua-driver`。GitHub 上标的许可证是 MIT。
- [ego lite](https://lite.ego.app/) — 给 Agent 用的浏览器。
- [ego lite 下载](https://lite.ego.app/download) — 安装包。
- [ego lite 产品说明](https://lite.ego.app/document/en/docs/product-introduce) — Space、已登录的会话，以及页面内容会进入 Agent 所用模型的上下文。
- [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite) — 仓库。GitHub 上标的许可证是 MIT。浏览器本体是单独的免费下载，以他们的 README 为准。

## 社区长文

这两篇只作归因。本仓库用自己的话写了原理和从零步骤，没有把正文搬进来。

- [Edison：编排架构讲解](https://x.com/Edison_aware/status/2128014506366550262) — 2026-12-02 的帖子，作者 Edison（@Edison_aware）。oEmbed 能对上开头：这是他翻译 Erwin 关于 multi-agent 编排的技术帖。本仓库「Harness 和编排是两层」「电话式 / 信箱式」用了这套讲解的大意。
- [Erwin 的英文原帖](https://x.com/ErwinWu000/status/2127418399672463751) — Edison 那篇翻译所依据的原帖，作者 Erwin（@ErwinWu000）。oEmbed 能对上开头：他要讲清 Harness 和编排工具的差别。收录是为了归因，不是第二份教程。
- [雪踏乌云：Orca 从零长文](https://x.com/Pluvio9yte/status/2128488283781116005) — 2026-12-03 的帖子，作者雪踏乌云（@Pluvio9yte）。oEmbed 和页面标题能对上《万字长文，Orca保姆级从 0 到 1 教程》。从零那篇的顺序（先有账号、再安装、先关 Yolo、先在练习文件夹里跑）参考了这套社区教程的范围，步骤按 Orca 官方文档重写过。

## 本仓库没有写成官方结论的部分

- 状态灯的颜色。转圈、琥珀色问号、绿色、红色，是这篇教程用来记「正在做 / 等你 / 做完或闲着 / 受阻」的读法。Orca 文档写了 working / waiting / done，没有查到一张官方配色表。界面不一致时，读面板上的文字。
- 中文按钮的逐字标签。英文文档用的是 Manual、Chat、Keep computer awake、“Share anonymous usage data”。中文界面里的「请求批准」「聊天」「防止电脑休眠」是这些设置的对应说法，本次没有在一台中文系统上逐一点对。
- 各家许可证如果和 GitHub 摘要不一致，以仓库根目录的许可证文件为准。
