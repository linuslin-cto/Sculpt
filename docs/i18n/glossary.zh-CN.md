# 术语表（简体中文）

离线优先路径：`make self-evolution` · `make check` · [SUPPORT](../../SUPPORT.md#offline-first) · [i18n](README.md) · [论文笔记](../papers/README.md#sculpt--harness²) · [阅读顺序](../papers/README.md#suggested-reading-order)。

保持中英文文档用词一致。命令、路径、标志与环境变量一律保留英文原文。
英文权威表：[glossary.md](glossary.md)。

| English | 简体中文 | Notes |
|---------|----------|-------|
| harness | harness / 外围系统 | 首次可写「harness（外围系统）」 |
| harnessing | harnessing / 精炼外围系统 | 过程名，可保留英文 |
| Propose–Probe–Compose (PPC) | Propose–Probe–Compose（提出–探测–合成） | 方法专名，优先保留英文 |
| task-level recursion | 任务级递归 | |
| harnessing-level recursion | Harnessing 级递归 | |
| improver | improver（改进器） | 不译成「改进者」以免歧义 |
| proposer | proposer | |
| rollout | rollout | |
| substrate | substrate（执行基底） | `oc` = OpenCode，`cx` = Codex · 离线优先之后（布局） |
| parallel / sequential | 并行 / 串行 | 命名空间仍用 `agg` / `seq` · 离线优先：`make self-evolution` · `make check` |
| experience library | 经验库 | 路径仍为 `library/` · 离线优先：`make check` |
| adoption | 采纳 | 离线优先：`make self-evolution` · `make check` |
| blind selection | 盲选 | 不对标准答案可见 |
| dry-run / seed | dry-run / seed（空跑预览 + 种子） | 标志名不译 · [FAQ](../FAQ.zh-CN.md) |
| judge | judge（评分） | CLI 名 `sculpt-judge` 不译 |
| report | report（汇总报告） | CLI 名 `sculpt-report` 不译 |
| self-evolution | 自进化 | `make self-evolution` · `make check` · 测试 `TestSelfEvolution` |
| base / refined | base / refined（基线 / 精炼） | 报告中的 Δ 用「增益」 |
| ledger | ledger | demo 任务数据形态 |
| guardrails | guardrails（护栏） | 文件名不译 |
| tool guidance | tool guidance（工具指引） | |
| domain stream | 领域任务流 | |
| resume | 断点续跑 / resume | |
| preflight | 预检 | CLI `sculpt-check` · 默认 `--bench demo` = 离线优先 |
| transport attempts | 传输重试 | `SCULPT_TRANSPORT_ATTEMPTS` |
| dependencies | 依赖目录 | `SCULPT_DEPENDENCIES` |
| private advisory | 私密安全报告（GitHub Advisories） | 优先于公开 Issue；见 [SECURITY.md](../../SECURITY.md) |
| ci-local | 本地 CI（对齐草稿 Actions 门禁） | `make ci-local` · sculpt-check · `scripts/ci-local.*` · `make help` · 徽章 → [scripts/README.md](../../scripts/README.md) |
| Offline-first | 离线优先：零 API Key 先证明 +100 pt | `make self-evolution` · `make check` · 布局 demo/CLI · Why-teams / 状态 / 实证 节拍  · FAQ 概要 ×8  · `make help` |
| Architecture Mermaid (×4) | 共用图：E2E PPC · --modes · 包图 · c1–c8 | Status / Internationalization 节拍；各语言保持 Mermaid 源同步 |
| paper notes / Harness² | 仓库内方法笔记 + Sculpt↔论文对照 · 阅读顺序 | [docs/papers/README.md](../papers/README.md#sculpt--harness²) · [阅读顺序](../papers/README.md#suggested-reading-order) · arXiv:2610.14224 · 不重新分发上游代码 |
