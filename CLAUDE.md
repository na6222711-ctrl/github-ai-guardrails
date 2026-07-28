@AGENTS.md

# Claude Code 专属配置

上方 `@AGENTS.md` 已加载本仓库全部代理规则与记忆协议（含「每次会话开始必读」与「会话交接规范」）。

- 修改通用规则请编辑根目录 `AGENTS.md`，禁止把其内容复制到本文件。
- 会话结束前严格执行 AGENTS.md §6「会话交接」：先更新 `docs/memory/status.md` 再收尾。
- Claude Code 自带的 auto memory 只放本机琐碎信息（本地端口、个人调试习惯）；
  一切项目级事实必须写入 `docs/memory/`——auto memory 是机器本地的，其他工具和队友看不到。
