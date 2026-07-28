# AI 护栏模板仓库（github-ai-guardrails）

这是一套 GitHub 仓库初始设定，目标是用**服务器端强制机制**解决 AI 编码代理的五大问题。
设计基础来自你外接硬碟上的既有架构（AI_REPAIR_OS V4/V5 Claim-Evidence 架构、十代理审计、
TRUTH_GUARD、problem_map.tsv 等），翻译成 GitHub 原生机制。

核心思想（来自你的 V4 文件）：
> 不要求 AI「诚实」，而是建一个系统：没有证据，AI 就无法把状态标成完成。

## 五大问题 → 对应机制

| 问题 | GitHub 机制 | 落点文件 |
|---|---|---|
| **假完成 / 说谎** | 禁直推 main + CI 必须绿灯 + PR 必须附真实命令输出（机器校验）+ AI 凭证不给 admin | `.github/rulesets/`、`workflows/ci.yml`、`workflows/verify-claims.yml` |
| **多代理互相冲突** | Issue label 认领协议 + 每代理独立分支/worktree + merge queue + CODEOWNERS | `docs/branching.md`、`scripts/setup-labels.sh`、`AGENTS.md` §3 |
| **事情做一半** | Issue 强制验收标准 + Draft PR 状态闸 + 占位符扫描 CI + 进度快照 | `ISSUE_TEMPLATE/task.yml`、`workflows/placeholder-scan.yml`、`docs/progress/` |
| **思考不够深** | 改动判级（中型以上先出方案获批准）+ PR 必填影响面/边界情况/回滚 + ADR | `docs/design/`、`docs/adr/`、`workflows/verify-claims.yml` |
| **记忆问题** | 记忆放进仓库 `docs/memory/`（所有工具共读、进版本控制）+ 会话交接规范 + CI 检查 | `docs/memory/`、`workflows/memory-check.yml` |

## 目录结构

```
├── AGENTS.md                          # 唯一事实源：所有 AI 代理的规则（Codex/Cursor 原生读取）
├── CLAUDE.md                          # @AGENTS.md 导入（Claude Code 读取）
├── .cursor/rules/memory.mdc           # 旧版 Cursor 兼容转发（新版原生读 AGENTS.md）
├── .github/
│   ├── CODEOWNERS                     # 保护 .github/、AGENTS.md、记忆目录本身
│   ├── pull_request_template.md       # PR 模板：证据 + 影响面 + 边界 + 回滚 + 自检清单
│   ├── REVIEW_GUIDELINES.md           # 评审人必答清单（含 AI 生成代码专项）
│   ├── ISSUE_TEMPLATE/
│   │   ├── task.yml                   # 任务表单：验收标准/DoD/如何验证 必填
│   │   ├── design-proposal.yml        # 中型改动的方案提案表单
│   │   └── config.yml                 # 禁用空白 issue
│   ├── rulesets/
│   │   ├── main-protection.solo.json  # 单人仓库版（0 review + 仅限 PR 的 admin bypass）
│   │   └── main-protection.team.json  # 组织仓库版（1 review + code owner + merge queue）
│   └── workflows/
│       ├── ci.yml                     # lint + build + test，唯一门禁 job：ci-passed
│       ├── verify-claims.yml          # 校验 PR 证据区块与自检清单（防假完成核心）
│       ├── placeholder-scan.yml       # 扫描新增代码中的 TODO/占位符/空实现
│       └── memory-check.yml           # PR 未更新 status.md 则不许合并
├── docs/
│   ├── WORKFLOW.md                    # Draft PR 工作流：没做完 = Draft
│   ├── branching.md                   # 多代理分支命名 + worktree 隔离规范
│   ├── design/                        # 「先计划后编码」规范 + 设计文档模板
│   ├── adr/                           # 架构决策记录规范 + 模板
│   ├── memory/                        # 项目记忆：status/lessons/decisions/glossary
│   └── progress/                      # 进度快照：issue-<N>.md（中断可接手）
└── scripts/
    ├── setup-labels.sh                # 一键建立 label 体系
    └── setup-protection.sh            # 一键应用 ruleset 与仓库设定
```

## 初始化步骤（按顺序执行）

### 第 1 步：建仓库并推送模板

```bash
cd github-ai-guardrails
git init -b main
git add -A && git commit -m "chore: AI 护栏初始设定"
gh repo create <你的仓库名> --private --source . --push
```

> **计划限制**：私有仓库的 Rulesets/分支保护需要 GitHub Pro/Team/Enterprise；
> Free 计划请用公开仓库，或升级。merge queue 只对**组织**仓库可用（个人账号仓库用 solo 版）。

### 第 2 步：建 label 体系

```bash
./scripts/setup-labels.sh <owner>/<repo>
```

### 第 3 步：让 CI 先跑一次，再应用保护规则

```bash
# 推送后等 Actions 跑完一轮（required check 名称需要存在过）
./scripts/setup-protection.sh solo    # 单人仓库
./scripts/setup-protection.sh team    # 组织仓库（含 merge queue）
```

### 第 4 步（最关键）：给 AI 工具单独的受限凭证

修改 rulesets、仓库设定需要 Administration 权限；推送 `.github/workflows/` 需要 Workflows 权限。
**这两个权限都不给 AI**，AI 就从物理上改不了护栏：

1. GitHub 网页 → Settings → Developer settings → Personal access tokens → **Fine-grained tokens**
2. Repository access：只选目标仓库
3. Permissions 只勾：`Contents: Read and write`、`Pull requests: Read and write`、`Issues: Read and write`
4. **不勾 Administration、不勾 Workflows**
5. 只在跑 AI 的环境里用它：`export GH_TOKEN=github_pat_xxx`
   你自己的全权限登录态不要留在 AI 可读的环境变量或配置里。

### 第 5 步：接入实际项目

- 填写 `AGENTS.md` §末尾的项目基本信息（构建/测试命令）
- 替换 `.github/CODEOWNERS` 里的 `@YOUR_GITHUB_USERNAME`
- 把 `docs/memory/` 各文件里标注「示例」的条目换成真实内容

## 防护层级（为什么 AI 绕不过去）

1. **服务器端（硬）**：Rulesets 禁直推 main、必须 4 个 CI 检查全绿才能合并、禁 force push。
2. **凭证上限（硬）**：AI 的 PAT 没有 Administration/Workflows 权限 → 改不了规则和 CI，`gh api` 只会得到 403。
3. **CI 机器校验（硬）**：PR 没贴真实命令输出→红灯；新增 TODO/占位符→红灯；Ready 状态有未勾选项→红灯；没更新记忆→红灯。
4. **CODEOWNERS（团队版硬 / 单人版靠凭证）**：动 `.github/`、`AGENTS.md`、`docs/adr/` 必须仓库所有者批准。
5. **AGENTS.md（软，减速带）**：行为规范让代理「顺手做对」；恶意绕过由上面 4 层兜底。

## 残余风险（如实说明）

- CI 能证明「测试通过」，不能证明「测试有意义」。AI 仍可能写恒真测试——合并前扫一眼 diff 里的测试改动（`.github/REVIEW_GUIDELINES.md` D 区有专项清单）。
- verify-claims 校验证据「存在且格式完整」，不能鉴别粘贴的输出是否伪造——兜底是 CI 在 GitHub 机器上独立重跑全部命令。
- 单人版的 admin bypass 是留给你人类的后门（CI 基础设施坏了时用）；务必配合第 4 步确保 AI 拿不到 admin 凭证。
