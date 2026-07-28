# 进度快照：Issue #3 —— Antigravity 行为级强化：superpowers 七技能 + verify-done/deep-plan 工作流

- 状态：in-progress
- 最后更新：2026-07-28 20:10，UTC+8 / 执行者：AI 代理 claude（Claude Code 会话：Antigravity 行为级强化）
- 关联 PR：#4（Draft）
- 当前分支：agent/claude/3-antigravity-skills

## 已完成（每条必须附验证方式）

- [x] 七技能复制入 .agents/skills/（含按痛点映射的 README）—— 验证：`ls .agents/skills/ | wc -l` → 8
- [x] brainstorming 本地适配（移除 Visual Companion 与插件引用、规格路径改 docs/design/）—— 验证：`grep -ci "visual" .agents/skills/brainstorming/SKILL.md` → 0
- [x] systematic-debugging 清理上游开发文件 —— 验证：`ls .agents/skills/systematic-debugging/` 无 CREATION-LOG.md 与 test-*.md
- [x] 两个工作流（verify-done / deep-plan）—— 验证：`wc -c .agents/workflows/*.md` 均 < 12000
- [x] GEMINI.md 技能强制触发映射一节 —— 验证：七个技能名 grep 全部命中

## 未完成（对照 Issue 验收标准）

- [ ] 验收标准 6（PR 四检查全绿）—— 下一步：填 PR 模板转 Ready 等 checks
- [ ] 机器侧全局技能同步 ~/.gemini/config/skills/ —— 下一步：合并后由本会话执行（不入库）

## 当前卡点 / 风险

- 无

## 关键上下文（接手者必读）

- 来源：obra/superpowers（MIT，commit 3dcbd5c）。技能挑选与痛点映射逻辑见 .agents/skills/README.md
- 技术决策：弃 spec-kit 入模板仓库（按项目初始化才合适）；弃 .antigravity/skills/ 路径（实测三版本共认的是 .agents/skills/，来源 atamel.dev）
- 踩过的坑：brainstorming/scripts/frame-template.html 含 placeholder 字样会触发 placeholder-scan——已整目录移除，接手者勿从上游原样补回

## 恢复指引

1. 先运行 `gh pr checks 4` 确认检查状态（预期：4 项全绿）
2. 有红灯按对应 CI 粘性评论修复后 push
3. 合并后按 Issue #3「如何验证」逐条验证，并同步全局技能目录
