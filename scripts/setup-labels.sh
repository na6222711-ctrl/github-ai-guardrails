#!/usr/bin/env bash
# 用法: ./scripts/setup-labels.sh owner/repo
set -euo pipefail
REPO="${1:?usage: setup-labels.sh owner/repo}"

label() { gh label create "$1" --repo "$REPO" --color "$2" --description "$3" --force; }

# --- 任务状态（多代理认领协议）---
label "status:ready"          "0E8A16" "可认领,只有此状态允许开工"
label "status:in-progress"    "FBCA04" "已认领,进行中,他人勿动"
label "status:review"         "1D76DB" "PR待审,分支冻结"
label "status:blocked"        "B60205" "被卡住,详见issue说明"

# --- 认领者身份（多代理常共用同一账号,靠label区分）---
label "agent:claude"          "5319E7" "认领者: Claude Code"
label "agent:codex"           "5319E7" "认领者: Codex"
label "agent:cursor"          "5319E7" "认领者: Cursor"
label "agent:antigravity"     "5319E7" "认领者: Antigravity"
label "agent:human"           "5319E7" "认领者: 人类"

# --- 任务类型 ---
label "type:feat"             "C2E0C6" "新功能"
label "type:fix"              "C2E0C6" "缺陷修复"
label "type:docs"             "C2E0C6" "文档"
label "type:refactor"         "C2E0C6" "重构"
label "type:chore"            "C2E0C6" "杂务/工程配置"

# --- 优先级 ---
label "P0"                    "D93F0B" "最高优先级"
label "P1"                    "E99695" "普通优先级"
label "P2"                    "F9D0C4" "低优先级"

# --- 流程控制 ---
label "task"                  "0052CC" "任务issue(由任务模板创建)"
label "design-proposal"       "8250DF" "方案提案(中型改动)"
label "needs-approval"        "8250DF" "方案待维护者approved评论"
label "needs-human"           "000000" "需要人类决策,代理止步"
label "conflict-risk"         "D4C5F9" "与其他进行中任务改动区域重叠"

# --- CI 豁免标签（仅维护者手动添加）---
label "memory-updated"        "0E8A16" "本PR已确认无需更新项目记忆"
label "no-linked-issue"       "EDEDED" "琐碎改动,豁免关联issue要求"
label "exempt:verify-claims"  "EDEDED" "低风险改动,豁免PR证据检查(慎用)"

echo "全部 label 已创建/更新完毕: $REPO"
