# 分支与工作区规范（多代理协作）

## 1. 分支命名

所有 AI 代理的工作分支必须遵循：

    agent/<agent-name>/<issue-number>-<slug>

- `<agent-name>`：代理标识，小写，固定枚举：`claude`、`codex`、`cursor`、`copilot`、`gemini`。
  人类分支用 `feat/`、`fix/` 等常规前缀，不占用 `agent/` 命名空间。
- `<issue-number>`：对应 GitHub Issue 编号（必填，无 issue 不开分支）。
- `<slug>`：2–4 个英文单词的短描述，kebab-case。

示例：`agent/claude/42-fix-login-timeout`、`agent/codex/57-add-csv-export`

## 2. 分支所有权规则

- `agent/<name>/*` 分支归该代理独占。其他代理和人类只可读（checkout、diff、cherry-pick），不可 push、不可 rebase、不可删除。
- 需要基于他人未合并的工作时：不要在对方分支上继续，而是从对方分支拉出自己的新分支
  `agent/<自己>/<新issue号>-<slug>`，并在两个 issue 里互相留言说明依赖关系。
- 分支生命周期：随 PR 合并由 GitHub 自动删除（仓库设置已开启 delete_branch_on_merge）。合并前任何人不得手动删除他人分支。

## 3. 起点与同步

- 分支一律从最新的 `origin/main` 拉出。开工前必须 `git fetch origin`。
- 长时间任务每天至少一次 `git rebase origin/main`（只 rebase 自己的独占分支，
  rebase 后允许 `git push --force-with-lease` 到自己的分支；`--force` 一律禁止）。

## 4. 本地隔离：git worktree

多个代理共用一台机器/一个 clone 时，必须用 worktree 隔离，禁止在同一个工作目录里互相切分支（会互踩未提交文件）。

    # 主 clone 保持在 main，只用于 fetch
    cd ~/work/myrepo
    git fetch origin

    # 每个代理每个任务一个独立 worktree（目录名 = 仓库-代理-issue号）
    git worktree add ../myrepo-claude-42 -b agent/claude/42-fix-login-timeout origin/main
    git worktree add ../myrepo-codex-57  -b agent/codex/57-add-csv-export  origin/main

    # 代理只在自己的 worktree 目录内工作
    cd ../myrepo-claude-42

    # 任务结束（PR 合并后）清理
    git worktree remove ../myrepo-claude-42
    git worktree prune

规则：
- 一个 worktree 只服务一个任务分支；代理不得 cd 进他人 worktree 目录写文件。
- 主 clone 的 main 永远保持干净，任何人不在主 clone 里做开发。

## 5. 任务认领（Issue = 唯一任务源）

- 只允许认领带 `status:ready` 的 issue，按 P0 → P1 → P2 顺序取。
- 认领 = 原子换 label + CLAIM 留言 + 竞态复核（见 AGENTS.md §3）。
- `status:in-progress` 超过 48 小时无 commit/comment 的 issue，维护者摘掉 `agent:*` 与
  `status:in-progress`、恢复 `status:ready` 并留言说明回收——防止代理崩溃后任务永久锁死。
- 跨职责区（见 CODEOWNERS）的任务打 `conflict-risk` 标签，同一时间只允许一个跨区任务进行。
