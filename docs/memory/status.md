# 项目状态快照（status.md）

<!--
使用说明（勿删）：
- 本文件是「当前状态的快照」，不是日志：每次直接覆盖修改，历史靠 git 记录。
- 每次会话结束前必须更新（规则见根目录 AGENTS.md §6「会话交接」）。
- 全文保持 100 行以内。写给零上下文的读者。
-->

## 最后更新
- 日期：2026-07-28
- 更新者：Claude Code（会话主题：仓库上线 + Antigravity IDE 适配）

## 当前目标（本阶段在做什么）
- 把本护栏模板仓库部署为可运行状态，覆盖用户全部四个 AI 编码工具（Claude Code / Codex / Cursor / Antigravity）。

## 进行中的任务
| 任务 | 状态 | 做到哪了 / 卡在哪 |
|---|---|---|
| Antigravity IDE 适配（Issue #1） | 待验证 | GEMINI.md 适配层、AGENTS.md §3 标识、setup-labels.sh 已改，走 PR 四检查流程中 |

## 刚完成（最近 1-2 次会话）
- 仓库上线：初始 commit 738a477 推送至 na6222711-ctrl/github-ai-guardrails（已转公开）
- ruleset `protect-main` 生效并实测：直推 main 被 GH013 拒绝（4 required checks + PR-only）
- 21 个标签体系建立；合并策略 = 仅 squash + 自动删分支 + auto-merge；secret scanning + push protection 开启

## 已知问题与阻塞
- AI 专用受限 PAT（Contents/PR/Issues R&W，不含 Administration/Workflows）尚未创建——只有仓库所有者本人能建
- AGENTS.md §7 项目基本信息仍是模板占位，接入首个实际项目时填写

## 下一步建议（给下一个会话的接力棒）
1. 确认 Issue #1 的 PR 四检查全绿并合并；机器侧 `~/.gemini/AGENTS.md` 与 `~/.gemini/GEMINI.md` 已同步部署
2. 提醒用户创建 AI 专用受限 PAT（README 第 4 步的精确勾选清单）
3. 把用户的第一个实际项目接入本护栏（复制模板 → 填 AGENTS.md §7 → 跑 setup 脚本）

## 暂时不要做的事
- 不要给任何 AI 工具的凭证勾选 Administration 或 Workflows 权限——这是护栏不可绕过性的根基（README「防护层级」§2）
- 不要用 merge queue（个人账号仓库不可用，solo ruleset 已按此设计）
