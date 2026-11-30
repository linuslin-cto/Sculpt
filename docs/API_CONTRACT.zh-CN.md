# Sculpt API 契约

[English](API_CONTRACT.md) · [简体中文](API_CONTRACT.zh-CN.md)

运行时不变量（`R=4k`/`P=3k`、resume、library）。离线优先验证：`make self-evolution` · `make check` · `make help` · CLI 默认 `--bench demo` · [EVAL](EVAL.zh-CN.md) · [FAQ](FAQ.zh-CN.md#where-are-the-method-paper-notes) · [论文笔记 · Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [阅读顺序](papers/README.md#suggested-reading-order) · `--dry-run`/`--seed`：[FAQ](FAQ.zh-CN.md)。

Go 框架的关键不变量（与递归 harnessing 方法对齐）：

1. **预算恒等** — 每种 mode 每任务运行 `R = 4k` 次 rollout 与 `P = 3k` 次 improver session。
2. **Propose–Probe–Compose** — 候选在同一任务上探测；选择对标准答案盲视（context 过滤 leak glob）。
3. **Adoption** — 选中的 harness 物化到 `harnesses/<label>/`，并记入 `reflection/*/adoption.json`。
4. **Library** — 成功经验按 domain/mode 存储，并前缀注入同领域后续任务。
5. **Resume** — 已完成 summary 视为缓存命中，除非采纳产物损坏或重新请求了 modes。
6. **Env** — 部署旋钮使用 `SCULPT_*`（例如 `SCULPT_PHASE_WIDTH`、`SCULPT_IMPROVER_MODEL`、`SCULPT_RUNS_DIR`）。

## 预算恒等

每种 mode 每任务运行 `R = 4k` 次 rollout 与 `P = 3k` 次 improver session（不变量 1）。实现于 `core/ledger`。离线优先：`make self-evolution` · `make check`。另见 [FAQ](FAQ.zh-CN.md#r4k--p3k-是什么意思)。

## Adoption

选中的 harness 物化到 `harnesses/<label>/`，并记入 `reflection/*/adoption.json`（不变量 3）。离线采纳由 `make self-evolution` · `make check` 覆盖 — 见 [EVAL](EVAL.zh-CN.md#离线-demo-契约)。

## 盲选择

候选在同一任务上探测；选择对标准答案盲视，context 过滤 leak glob（不变量 2）。实现于 `core/selection`。离线优先：`make self-evolution` · `make check`。

## Library

离线优先：`make self-evolution` · `make check` · [SUPPORT](../SUPPORT.md#offline-first)。成功经验按 domain/mode 存储，并前缀注入同领域后续任务（不变量 4）。实现于 `core/library`。

## Env

离线优先：`make self-evolution` · `make check`，再配 live `SCULPT_*`。部署旋钮使用 `SCULPT_*` 前缀（不变量 6），包括 `SCULPT_PHASE_WIDTH`、`SCULPT_IMPROVER_MODEL`、`SCULPT_RUNS_DIR`。见 [SETUP](SETUP.zh-CN.md)。

## Resume（断点续跑）

离线优先：`make self-evolution` · `make check`，再谈 live 续跑。已完成 summary 视为**缓存命中**，除非采纳产物损坏或重新请求了 modes（不变量 5）。选择失败与 rejudge-merge 路径有树内回归测试覆盖 — 见 [EVAL](EVAL.zh-CN.md)。
## 相关文档

- [SETUP.zh-CN.md](SETUP.zh-CN.md) · [EVAL.zh-CN.md](EVAL.zh-CN.md) · [FAQ.zh-CN.md](FAQ.zh-CN.md) · [`--dry-run`/`--seed`](FAQ.zh-CN.md) · [RELEASING.md](RELEASING.md) · [papers](papers/README.md#sculpt--harness²)
- 架构 Mermaid（PPC · modes · packages · c1–c8）：[README](../README.zh-CN.md#架构)
- 方法笔记：[papers](papers/README.md#sculpt--harness²) · [阅读顺序](papers/README.md#suggested-reading-order)
- 多语言指南：[i18n/README.md](i18n/README.md) · 术语表：[i18n/glossary.zh-CN.md](i18n/glossary.zh-CN.md)
- 离线优先：`make self-evolution` · `make check` · [SUPPORT](../SUPPORT.md#offline-first)
- 本地 CI：`make ci-local`（含 sculpt-check） · [`scripts/ci-local.*`](../scripts/README.md) · `make help`
