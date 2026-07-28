# 项目状态快照（status.md）

<!--
使用说明（勿删）：
- 本文件是「当前状态的快照」，不是日志：每次直接覆盖修改，历史靠 git 记录。
- 每次会话结束前必须更新（规则见根目录 AGENTS.md §6「会话交接」）。
- 全文保持 100 行以内。写给零上下文的读者。
-->

## 最后更新
- 日期：2026-07-28
- 更新者：Claude Code（会话主题：Antigravity 行为级强化——superpowers 七技能 + 两个工作流）

## 当前目标（本阶段在做什么）
- 针对用户三大高危痛点（假完成 / 做一半 / 思考不深），在 Antigravity 侧完成「事前行为约束」层，与既有 CI「事后拦截」层互补。

## 进行中的任务
| 任务 | 状态 | 做到哪了 / 卡在哪 |
|---|---|---|
| Antigravity 行为级强化（Issue #3） | 待验证 | 七技能入 .agents/skills/、两工作流入 .agents/workflows/、GEMINI.md 触发映射已加，走 PR 四检查流程中 |

## 刚完成（最近 1-2 次会话）
- Antigravity 基础适配合并（PR #2，squash 527d6b4）：GEMINI.md 六节差异规则、AGENTS.md §3 标识、agent:antigravity 标签
- 首次完整走通护栏流程：Issue→认领→worktree→Draft PR→四检查全绿→auto-merge
- 仓库上线并实测保护规则（直推 main 被 GH013 拒绝）；secret scanning + push protection 开启

## 已知问题与阻塞
- AI 专用受限 PAT（Contents/PR/Issues R&W，不含 Administration/Workflows）尚未创建——只有仓库所有者本人能建
- AGENTS.md §7 项目基本信息仍是模板占位，接入首个实际项目时填写
- 技能在 Antigravity IDE 内的实际加载未做人工验证（无 headless 验证命令），需用户打开 IDE 确认技能面板

## 下一步建议（给下一个会话的接力棒）
1. 确认 Issue #3 的 PR 四检查全绿并合并；机器侧全局技能已同步到 ~/.gemini/config/skills/（三版本共认路径）
2. 接入首个实际项目时执行 spec-kit 的 Antigravity 集成：`specify init --ai agy`（本轮评估后有意延后，理由见 Issue #3「替代方案」）
3. 提醒用户创建 AI 专用受限 PAT；用户在 Antigravity 打开本仓库，确认 Rules 面板载入 AGENTS.md+GEMINI.md、技能列表出现 7 项

## 暂时不要做的事
- 不要给任何 AI 工具的凭证勾选 Administration 或 Workflows 权限——护栏不可绕过性的根基（README「防护层级」§2）
- 不要用 merge queue（个人账号仓库不可用，solo ruleset 已按此设计）
- 不要把 spec-kit 脚手架装进本模板仓库（按项目初始化，不随模板分发；见 Issue #3 记录）
