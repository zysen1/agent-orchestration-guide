# 脚本

这三个脚本是本仓库自己写的辅助工具，用来分出工作树、对比改动、打印安全清单。它们不是另一个编排器：不启动 Agent，不联网，不调用 Orca、T3 Code 或 Paseo 的命令。

代码是原写的，没有从那些项目里抄实现。工作树行为用的是 Git 自己的 `git worktree`。`.worktreeinclude` 是 Orca 的约定，说明见 [从零使用 Orca](../docs/from-zero-orca.md)，脚本不会按那个文件复制密钥。

需要 bash 和 Git。macOS 自带的 bash 3.2 可以用。在仓库根目录运行。

## new-worktrees.sh

从当前仓库的某个提交分出 1 到 12 棵工作树，每棵一条新分支。默认放在仓库旁边的 `../<仓库名>-worktrees/`，避免嵌进当前检出。

```bash
./scripts/new-worktrees.sh --help
./scripts/new-worktrees.sh --count 3 --prefix compare
./scripts/new-worktrees.sh --dry-run --count 2 --dest "$HOME/agent-wt"
```

不会复制 `.env`、`node_modules`，以及其他被 Git 忽略的文件。仓库里如果已经有 `.worktreeinclude`，脚本只会提醒你：Orca 在它自己建工作树时才会读那个清单。

## diff-worktrees.sh

把每棵工作树和同一个 base 比较，打印新提交、未提交改动和 `git diff --stat`。加 `--patch` 会附上截断的补丁。脚本不合并、不删除。

```bash
./scripts/diff-worktrees.sh --help
./scripts/diff-worktrees.sh --base main
./scripts/diff-worktrees.sh --patch --max-lines 40 ../myrepo-worktrees/compare-1
```

不写路径时，比较当前仓库里除了你正站着的这一棵以外的工作树。

## safety-checklist.sh

把练习前的安全清单打到终端。`--lang cn`、`--lang en` 或默认的双语。

```bash
./scripts/safety-checklist.sh --help
./scripts/safety-checklist.sh
```

## 测试

`test-helpers.sh` 会在临时目录里建一个小仓库，检查 `--help`、拒绝把工作树建进仓库内部、确认 `.env` 和 `node_modules` 没有被复制，再跑一次对比。

```bash
./scripts/test-helpers.sh
```

看到 `test-helpers: ok` 就是通过。测试结束会删掉临时目录。
