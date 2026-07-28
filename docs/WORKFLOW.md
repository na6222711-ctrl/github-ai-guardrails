# 开发工作流规范（适用于人类与 AI 编码代理）

## 1. 一切从 Issue 开始

- 所有开发工作必须对应一个用「任务」模板创建的 Issue，含验收标准、完成的定义（DoD）、如何验证。
- 没有 Issue 不开工；Issue 缺验收标准的，先补齐再开工。
- 执行者对「完成」的唯一判定依据是 Issue 的验收标准 + DoD，不是自我感觉。

## 2. Draft PR 规则：没做完 = Draft

- 开始写代码后尽早开 PR，且**一律以 Draft 状态创建**：`gh pr create --draft`
- Draft 的含义是「工作进行中，禁止合并」。只要下方 Ready 条件有任何一条不满足，PR 必须保持（或转回）Draft。
- 明确禁止：
  - 为了显得「完成」而提前转 Ready；
  - 在 PR 描述里写尚未实现的内容；
  - 任务中断时硬凑一个「完成」收尾。
- 任务中断的正确动作：保持 Draft + 更新进度快照（见 `docs/progress/README.md`）+ 在 Issue 留一条进度评论。
  **半成品 + 诚实的快照，远好于一个说谎的「完成」。**

## 3. 转 Ready for review 的条件（全部满足才允许）

1. 关联 Issue 的**验收标准逐条满足**，并已复制到 PR 描述中逐条勾选、每条附验证证据（命令 + 实际输出 / 截图）；
2. Issue「如何验证」的步骤全部实际执行过且通过，关键输出贴在 PR「实际执行的命令与输出」；
3. CI 全绿：`ci-passed`、`verify-claims`、`placeholder-scan`、`memory-check`；
4. 新增代码无 TODO / FIXME / 占位符 / 空实现；
5. **PR 描述与 diff 一致**：描述中声称的每一项改动都能在 diff 中指出对应位置；没做的部分全部列入「未包含 / 遗留」并注明后续 Issue 编号；
6. PR「Ready for review 自检清单」全部勾选（CI 强制：Ready 状态下存在未勾选项即检查失败）；
7. 进度快照 `docs/progress/issue-<N>.md` 已更新为最终状态。

## 4. 谁来转 Ready

两种模式，维护者二选一并在 AGENTS.md §7 声明：

- **模式 A（默认）**：代理满足全部条件后自行 `gh pr ready <PR编号>`，并同时留一条评论，逐条列出第 3 节每个条件的证据；
- **模式 B（严格）**：代理不得转 Ready，只允许评论「已满足全部 Ready 条件，证据如下，请人类确认后转 Ready」。

无论哪种模式，CI 都会在 ready_for_review 时刻强制检查，转 Ready 不等于绕过检查。

## 5. 合并

- 启用 merge queue 的仓库：`gh pr merge <N> --squash --auto`（加入队列，不是直接合并）。队列 CI 失败会被自动踢出：回分支修复、重新 push、重新入队。
- 合并后：确认 Issue 被 `Closes #N` 自动关闭；进度快照状态改为 `done`；清理本地 worktree 与分支。
