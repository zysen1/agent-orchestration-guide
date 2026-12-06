# 同题对比

每一棵工作树贴同一份。把任务换掉，其余约束留着。不要把其他 Agent 的答案贴进来。

## 中文

```text
独立完成下面的任务。不要假设还有别的 Agent 在做同一件事，也不要去看其他分支。

任务：
<写清要改什么。给出做完的标准，例如：哪条命令要通过、哪个文件要变成什么样。>

约束：
- 只在当前工作树里改。
- 先用 /plan 或一段短方案说明打算动哪些文件。然后再改。
- 做完列出改动文件，以及你怎么确认过。
- 不要删除、发布或付款。
- 不要修改 Git 配置，不要把 .env 加进提交。
```

## English

```text
Do this task on your own. Do not assume another agent is solving it,
and do not look at other branches.

Task:
<what to change, and what done looks like: a command that should pass, or a file that should read a certain way.>

Constraints:
- Edit only this worktree.
- Start with /plan or a short note listing the files you expect to touch. Then edit.
- When you finish, list the files and how you checked them.
- Do not delete, publish, or pay.
- Do not change git config, and do not stage .env.
```
