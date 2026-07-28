# Antigravity 技能目录（.agents/skills/）

本目录被 Antigravity 三种版本（AGY / AGY CLI / AGY IDE）原生识别（实测来源：atamel.dev 2026-07）。
机器全局安装位置为 `~/.gemini/config/skills/`（三版本唯一共认的全局路径）。

## 来源与许可

七个技能取自 [obra/superpowers](https://github.com/obra/superpowers)（Jesse Vincent，MIT License），
上游 commit `3dcbd5c`。MIT 许可文本见上游仓库根目录。

## 按痛点的技能映射

| 痛点 | 技能 | 一句话作用 |
|---|---|---|
| 假完成 | verification-before-completion | 宣称完成前必须亲自运行验证命令并读完输出，证据先于断言 |
| 假完成 | test-driven-development | 红→绿→重构；没看着测试失败过，就不知道它测的是不是对的东西 |
| 做一半 | executing-plans | 按计划分批执行，检查点如实回报 |
| 做一半 | finishing-a-development-branch | 分支收尾纪律：验证→整合→清理，杜绝烂尾 |
| 思考不深 | brainstorming | 苏格拉底式一次一问；设计未获批准前禁止写任何实现（HARD-GATE） |
| 思考不深 | writing-plans | 面向零上下文读者的完整实现计划 |
| 思考不深 | systematic-debugging | 四阶段根因追踪，禁止「改到不报错就算修好」 |

## 本地改动（相对上游）

- `brainstorming/`：移除 Claude 插件专用的 Visual Companion（scripts/ 目录、visual-companion.md 及 SKILL.md 中对应段落）；
  规格文档路径由 `docs/superpowers/specs/` 改为本仓库惯例 `docs/design/`；移除对 elements-of-style 插件技能的引用。
- `systematic-debugging/`：移除上游作者的开发过程文件（CREATION-LOG.md、test-*.md），保留全部运行时参考文档与脚本。
- 其余技能逐字未动。

## 与本仓库护栏的关系

技能是「事前行为约束」，CI 四检查是「事后机器拦截」，两层互补：
技能让代理顺手做对；就算技能被忽略，PR 仍会被 verify-claims / placeholder-scan / memory-check / ci-passed 拦下。
触发时机映射见根目录 `GEMINI.md`「技能强制触发映射」。
