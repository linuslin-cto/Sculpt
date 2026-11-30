# 评测与自进化计分

[English](EVAL.md) · [简体中文](EVAL.zh-CN.md)

判分 → 报告 → Δ。离线契约：`make self-evolution` · `make check` · `make help`（+100 pt）· CLI 默认 `--bench demo` · [实证](../README.zh-CN.md#实证) · [FAQ](FAQ.zh-CN.md#where-are-the-method-paper-notes) · [论文笔记 · Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [阅读顺序](papers/README.md#suggested-reading-order) · 可用 `--dry-run` / `--seed` 预览（[FAQ](FAQ.zh-CN.md)）。

Sculpt 对齐上游实验管线：

1. **Refine** — `sculpt-demo` / `sculpt` 运行 Propose–Probe–Compose，写出任务 `summary.json` 与采纳的 harness。
2. **Judge refined** — `sculpt-judge` 将选中 run 写入 `judged.json`。
3. **Judge bases** — `sculpt-judge --bases` 将参考执行写入 `base_judged.json`。
4. **Report** — `sculpt-report` 打印 refined 指标；若存在 bases，则输出 **base → refined Δ**（自进化增益，百分点）。

未评分的 judge 失败不计入分母（不会被强制记为 0）。

## 离线 demo 契约

确定性 ledger demo 使用精确匹配评分（`n_passed` / `n_criteria`）：

| 阶段 | 期望 |
|------|------|
| Base harness（仅正数求和） | 0% |
| 一轮 PPC 之后 | 100% |
| Δ | **+100 pt** |

`make self-evolution` · `make check`（或 `go test ./demo -run TestSelfEvolution`）覆盖采纳与 library；
`TestSelfEvolutionScored` 覆盖 judge → bases → report 计分。
完整本地门禁：`make ci-local`（fmt · vet · test · self-evolution · sculpt-check；见 `make help`） · [FAQ](FAQ.zh-CN.md)。

基线 harness 的正数-only `scripts/summarize.py` 位于 run 的 harness 树下（不在仓库根目录）。见 [FAQ.zh-CN.md](FAQ.zh-CN.md) ·
[SUPPORT · 离线优先](../SUPPORT.md#offline-first) · `make check`。

## 论文线上峰值（参考）

方法论文报告的峰值（定性目标，不是 CI 门槛）· 离线优先：`make self-evolution` · `make check` · 对照：[Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [阅读顺序](papers/README.md#suggested-reading-order)：

| Bench | 相对 base 的峰值增益 |
|-------|----------------------|
| WorkBuddy (`wb`) | +11.5 pt |
| JobBench (`jb`) | +4.5 pt |
| LAB (`lab`) | +11.8 pp 部分通过率 |

常量位于 `eval.PaperGains`；当 bench 名匹配时会出现在 report 的 delta 区块。

## 相关文档

- [FAQ.zh-CN.md](FAQ.zh-CN.md) — 密钥、harness 内 `summarize.py`、预算、[`--dry-run`/`--seed`](FAQ.zh-CN.md)
- [SETUP.zh-CN.md](SETUP.zh-CN.md) — 安装与环境变量
- [API_CONTRACT.zh-CN.md](API_CONTRACT.zh-CN.md) — 预算 / resume 不变量
- [papers/README.md](papers/README.md#sculpt--harness²) — 方法笔记 · 对照 · [阅读顺序](papers/README.md#suggested-reading-order)
- [SUPPORT · 离线优先](../SUPPORT.md#offline-first) — 零 Key +100 pt 路径 · `make check` · `make ci-local`
- 架构 Mermaid：[README](../README.zh-CN.md#架构)
