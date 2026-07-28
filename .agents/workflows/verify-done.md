# verify-done

完成宣称前的证据闸门。在你打算说「完成 / 修好 / 通过 / 可以合并」之前，必须完整执行本工作流。规则来源：AGENTS.md §1「完成」的定义。

## 步骤

1. 调用 `verification-before-completion` 技能。核心原则：证据先于断言。
2. 逐条重新运行本仓库的 lint / build / test 命令（见 AGENTS.md §7；未配置则运行关联 Issue「如何验证」中列出的命令），原样收集全部输出，不得删减。
3. 打开关联 Issue 的验收标准，逐条对照：
   - 有命令 + 原样输出支持的 → 标记 `verified`，把证据写进 PR「验收标准对照」。
   - 没有证据的 → 只能标记 `partial` / `blocked` / `unverified`，并写明缺什么。
4. 检查本分支 diff：`git diff origin/main --stat` 与逐文件通读，确认没有做到一半的代码、没有与任务无关的改动。
5. 更新 `docs/memory/status.md` 与 `docs/progress/issue-<N>.md`（AGENTS.md §6）。
6. 把第 2 步输出原样粘贴进 PR「实际执行的命令与输出」；没运行的命令写进「未测试/未覆盖范围」。
7. 自检清单逐项核对：只勾真实完成的项。有任何一项勾不了 → PR 保持 Draft，向用户如实报告 `partial` 及缺口。
8. 全部通过后才允许 `gh pr ready`。

## 禁止

- 禁止跳过第 2 步直接引用旧输出。
- 禁止用 Antigravity 生成的 Walkthrough / Task List / 截图替代命令输出。
- 禁止在任何一步失败时输出「差不多好了」「应该没问题」——只允许 verified / partial / blocked / unverified 四种状态词。
