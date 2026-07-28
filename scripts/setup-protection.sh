#!/usr/bin/env bash
# 用法: 在仓库根目录执行
#   ./scripts/setup-protection.sh solo   # 单人/个人账号仓库(无 merge queue)
#   ./scripts/setup-protection.sh team   # 组织仓库(1 review + code owner + merge queue)
#
# 必须用你本人的 admin 凭证执行(创建 ruleset 需要 Administration 权限);
# 这正是 AI 的受限 token 干不了这件事的原因。
set -euo pipefail

MODE="${1:-solo}"
RULESET_FILE=".github/rulesets/main-protection.${MODE}.json"

if [ ! -f "$RULESET_FILE" ]; then
  echo "找不到 $RULESET_FILE (MODE 只能是 solo 或 team)" >&2
  exit 1
fi

echo "==> 检查 gh 登录状态"
gh auth status

echo "==> 应用 ruleset: $RULESET_FILE"
gh api repos/{owner}/{repo}/rulesets --method POST --input "$RULESET_FILE"

echo "==> 仓库合并策略: 只允许 squash, 合并后自动删分支, 启用 auto-merge"
gh api repos/{owner}/{repo} --method PATCH \
  -F delete_branch_on_merge=true \
  -F allow_auto_merge=true \
  -F allow_merge_commit=false -F allow_rebase_merge=false -F allow_squash_merge=true

echo "==> 当前 rulesets:"
gh api repos/{owner}/{repo}/rulesets --jq '.[] | {id, name, enforcement}'

echo ""
echo "完成。后续提醒:"
echo "  1. 把 .github/CODEOWNERS 中的 @YOUR_GITHUB_USERNAME 换成你的用户名"
echo "  2. 为 AI 工具单独创建 fine-grained PAT(不勾 Administration、不勾 Workflows)"
echo "  3. 私有仓库需 GitHub Pro/Team/Enterprise,规则才会生效; merge queue 仅组织仓库可用"
echo "  4. required check 需要 CI 在 main 上先跑过一次,若 UI 里搜不到 check 名不影响 JSON 导入"
