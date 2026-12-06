# 从零使用 Orca

这篇按第一次使用的顺序来。命令都在本仓库根目录执行。原理在 [principles](principles.md)。做完第一次练习之前，先把安全清单过一遍：

```bash
./scripts/safety-checklist.sh
```

界面文案会随版本变。这篇里的英文设置名来自 Orca 文档（2026-12-06 核对）。中文界面如果用了不同的词，以设置项的含义为准，不要按旧截图死找按钮。

## 1. 先让一家 Agent 在终端里能用

Orca 不自带模型。先确认下面至少一家，在终端里登录之后能正常回答一句：

| 你已经在用的 | 官方入口 |
| --- | --- |
| Claude Code | [文档](https://code.claude.com/docs/en/overview) |
| Codex | [CLI 文档](https://learn.chatgpt.com/docs/codex/cli) |
| 反重力 Antigravity | [入门](https://antigravity.google/docs/getting-started/) |

反重力的地区以官网为准。名单里没有的地区，走官方说明里的办法。不要用非官方接口绕过去。[FAQ](https://antigravity.google/docs/faq/)，以及 [agy-official-connect](https://github.com/zysen1/agy-official-connect)。

终端里能问通，再装 Orca。

## 2. 安装

下载页：[https://orca.dev/download](https://orca.dev/download)

- Mac 打开下载页，Apple Silicon 和 Intel 是两个包，按你的芯片选。文档要求 macOS 13.4 或更高。
- 也可以用 Homebrew。务必写全名，裸的 `orca` 是另一个无关的 Plotly cask：

```bash
brew install --cask stablyai/orca/orca
```

升级是 `brew upgrade --cask stablyai/orca/orca`。稳定版走这个 cask。RC 的装法以 [安装文档](https://orca.dev/docs/install) 为准。

Windows 和 Linux 的安装包也在下载页和安装文档里。Linux 上，你自己的终端里命令常常叫 `orca-ide`，因为系统里的 `orca` 可能是 GNOME 读屏。Orca 自己开出来的终端里仍然可以用 `orca`。细节以安装文档为准。

源码和协议在 [github.com/stablyai/orca](https://github.com/stablyai/orca)（MIT）。

第一次启动时，它会要家目录的访问权限，用来添加仓库；如果本机有 `~/.claude` 或 `~/.codex`，可能会问你要不要导入。然后是一块空的落地页，你从这里加入第一个目录。

## 3. 第一次先设这四项

这四项决定第一次练习会不会在你没点头的时候改文件。

### 打开方式选聊天

设置里可以选 Chat 或 Terminal。新手先用聊天。每家 Agent 还可以单独覆盖。已有的对话保持原来的界面。见 [Chat UI](https://orca.dev/docs/agents/native-chat) 和 [Settings](https://orca.dev/docs/settings)。

要换界面时，用它提供的「在终端中继续 / 在聊天中继续」，不要同一条对话两边同时开着。

### 默认智能体选你刚跑通的那家

设置 → Agents，在 New agents 里选默认。列表里没有的，先回到终端确认那家已经装好并且在 `PATH` 上，再在 Orca 里刷新。装在 `PATH` 外面的，要填可执行文件的完整路径。

### 关掉 Yolo，权限改成请求批准

Orca 的权限有三档：Manual、Auto、Yolo。

- Manual 就是这篇说的「请求批准」：改文件、跑命令之前先问你。第一次练习用这档。
- Auto 让支持的 Agent（文档写的是 Claude、Claude Agent Teams 和 Codex）自己批过日常操作。等你知道它会干什么之后再考虑。
- Yolo 会带上各家的免确认参数。官方支持列表写明：新启动会预填这些参数，例如 Claude 的 `--dangerously-skip-permissions`、Codex 的 `--dangerously-bypass-approvals-and-sandbox`，以及其他 Agent 自己的 `--yolo`。工作树隔开的是检出，不是沙箱。

入口：Settings → Agents → Agent permissions。改完只对新开的终端和结构化聊天生效。已经开着的对话保持原样。自定义过启动参数的那一家，全局开关不会替你改掉，那是为了不冲掉你自己写的命令。

所以：改完之后，关掉当前练习对话，新开一条再开始。

官方原文在 [Supported agents](https://orca.dev/docs/agents/supported)。

### 可选：关掉遥测

Settings → Privacy，关掉 “Share anonymous usage data”。文档写明这不影响你继续用功能。也可以在当次启动时设 `DO_NOT_TRACK=1` 或 `ORCA_TELEMETRY_DISABLED=1`。关掉产品遥测，不会关掉账号、手机配对、分享链接这些你另外打开的功能。见 [Privacy & Telemetry](https://orca.dev/docs/telemetry)。

## 4. 在练习文件夹里跑第一次

不要拿客户资料或未发布的稿子练。

本仓库自带一份很小的练习目录：[examples/practice](../examples/practice)。你可以把它复制到别处，或者自己新建一个文件夹，放两三份不心疼的文件。

它还不是 Git 仓库也没关系。添加项目时如果提示不是 Git 仓库，按文件夹打开。

打开这个文件夹，新开一条对话（确认权限已经是 Manual），把 [第一次练习](../prompts/first-practice.md) 贴进去。短的说法是：

```text
先看看这个文件夹里有哪些文件。
然后只改 checklist.md：在清单末尾补两点，内容要具体，和现有两项不重复。
不要修改或删除其他文件。
做完告诉我你改了哪几行。
```

它请求权限时，看清楚路径和命令再同意。做完之后自己点开 `checklist.md`，对一下它说的那几行。`notes.md` 应该原样还在。

## 5. 看状态，再决定要不要打字

Orca 可以显示 Agent 的 working / waiting / done。本教程用下面这套读法看灯。官方文档没有一张「颜色对照表」，界面改了就以文字为准：

| 你看到的 | 含义 | 你要做的 |
| --- | --- | --- |
| 转圈 | 正在做 | 先让它做完，或者看它正在跑的命令 |
| 琥珀色问号 | 在等你 | 先处理这一条。它可能在等批准，也可能在等你补一句 |
| 绿色 | 做完，或者暂时没事 | 打开它改过的文件，自己看一遍 |
| 红色 | 受阻 | 打开看原因。不要在旁边再开一条同样的任务撞上去 |

先处理等你的那一条，再发新要求。

## 6. 先出方案，再动手

能用 `/plan` 的（Claude Code、Codex 这一类常见），先发 `/plan`，让它写出打算改什么。没有这条命令的，就明文写：「先给方案，不要改文件。我回复可以改了，再动手。」

方案出来之后，直接在计划或文稿里划词批注，把要改的地方标完，再一次发给它。比在对话框里重写一篇小作文更不容易漏。

## 7. 同一个对话不要开两份

聊天界面和终端是同一条会话的两种表面。官方支持把一条对话从聊天移到终端，或移回去，会话还在。

练习时只留一边。要换，先离开另一边，再用界面上的继续动作。两边同时开着，批准和上下文会对不齐。

## 8. 要对比，就分工作树

两个工作区如果打开的是同一个文件夹，同时改同一份文件会打架。普通文件夹项目可以开很多工作区，它们仍然是那一个目录。

要并排交方案：先让这个目录成为一个 Git 仓库，并且至少有一次提交。然后每个方案一棵工作树。

在 Orca 里建工作树时，它有自己的一套共享规则，见 [Worktrees](https://orca.dev/docs/model/worktrees)：

- 新工作树一开始是干净检出。被 Git 忽略的依赖、缓存、本地密钥都不会跟着过来。
- `.worktreeinclude` 放在仓库根目录，列出要复制（不是符号链接）的被忽略路径，例如 `.env`、`.vscode/settings.json`。空行和 `#` 注释可以写。目前只支持字面路径。
- `orca.yaml` 里的 `worktree.sharedDirectories` 用来按链接共享大目录，例如 `node_modules`。路径必须是主检出里真实存在、并且已被忽略的目录。

复制 `.env` 意味着每棵工作树都有一份密钥。不需要就不要写进清单。示例在 [examples/worktreeinclude.example](../examples/worktreeinclude.example)，那个文件不会生效，生效的名字必须是仓库根目录的 `.worktreeinclude`。

不想开 Orca 也可以先把目录分出来。本仓库的脚本只做 `git worktree add`，故意不复制 `.env` 和 `node_modules`：

```bash
./scripts/new-worktrees.sh --help
./scripts/new-worktrees.sh --count 3 --prefix compare
./scripts/diff-worktrees.sh --help
```

说明和测试在 [scripts/README.md](../scripts/README.md)。

Orca 还有一套实验中的编排命令（Run、任务、邮箱）。文档写明面板可能暂时不可用。第一次用不到它。见 [Orchestration](https://orca.dev/docs/cli/orchestration)。

## 9. 电脑一睡，活就停

长任务打开防止休眠。英文设置是 Keep computer awake，三档大致是：一直醒着（On）、只在有 Agent 干活时醒着（Agent）、关闭（Off）。状态栏上的咖啡图标（Caffeinate）是同一个开关。

Orca 的 Bot 文档写了一句需要单独记住的话：这个开关防的是空闲睡眠；Mac 合上盖子仍然会睡。合盖跑长任务，手机会连不回去。

## 10. 手机只遥控，不把电脑带出门

电脑和手机都安装 Orca，按 [Mobile](https://orca.dev/docs/mobile) 的配对流程来。桌面端给出一次性配对码，手机里选配对并填上。文档写明：没使用的手机二维码大约 10 分钟过期；Relay 配对需要登录，局域网配对还要一个地址。

出门前确认电脑醒着、电源还在。智能体继续跑在家里的电脑上。手机用来看结果、补要求、处理批准。

配对码和远程访问链接不要发给别人。那是你家机器的入口。

## 11. 分享链接是公开的

Orca 可以把 HTML 或 Markdown 发成公开查看链接（Artifacts）。新配置里「允许发布公开链接」默认可以是开的。谁拿到链接谁都能打开。未发布的稿子、客户资料和密钥不要用它传。关掉发布开关不会删掉已经发出去的链接。见 [Settings 里的 Artifacts](https://orca.dev/docs/settings) 和 [遥测页对分享的说明](https://orca.dev/docs/telemetry)。

## 12. 第一次跑通之后

回到 [选型和工作流](choose-and-workflows.md)：什么时候留下 Orca 并排挑，什么时候改用 T3 Code 做一写一审，什么时候用 Paseo 从手机接回家里的任务。验收时把 [打开刚导出的图](../prompts/open-the-export.md) 留在手边。
