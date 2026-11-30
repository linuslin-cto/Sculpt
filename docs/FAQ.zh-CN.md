# 常见问题（FAQ）

[English](FAQ.md) · [简体中文](FAQ.zh-CN.md)

上手一小时内的短答（共享锚点：dry-run / R=4k / parallel / paper-notes / cite / ask-for-help）。语言：[EN](FAQ.md) · [de](FAQ.de.md) · [fr](FAQ.fr.md) · [es](FAQ.es.md) · [ja](FAQ.ja.md) · [ko](FAQ.ko.md) · [pt-BR](FAQ.pt-BR.md)。更细说明见 [SETUP](SETUP.zh-CN.md) · [EVAL](EVAL.zh-CN.md) · [SUPPORT](../SUPPORT.md) · [文档入口](README.md) · [论文笔记](papers/README.md#sculpt--harness²) · [阅读顺序](papers/README.md#suggested-reading-order)。本地门禁：`make ci-local` · 离线：`make self-evolution` · `make check`。

## 需要 API Key 吗？

离线 demo 与多数单测 **不需要** — [离线优先](../SUPPORT.md#offline-first) / 术语 [离线优先](i18n/glossary.zh-CN.md)：

```bash
make self-evolution
make check
# or: go test ./demo -run TestSelfEvolution -count=1
make demo
# or: go run ./cmd/sculpt-demo --output runs/demo --k 1 --seed 7
# also: make help · make ci-local
```

线上基准（`--substrate oc|cx`、付费模型）需要在 `.env` 配置提供商密钥——从 [`.env.example`](../.env.example) 复制，且须在离线实证之后（`make self-evolution` · `make check`）· [阅读顺序](papers/README.md#suggested-reading-order)。

安装 CLI：`go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@v0.1.0`（以及同方式的 `sculpt`、`sculpt-judge`、`sculpt-report`、`sculpt-check`；也可用 `@latest`）。默认 `--bench demo`（离线优先）。

## `scripts/summarize.py` 在哪里？

**不在**仓库根目录。离线 demo 会在每次 run 的 harness 树下生成它（例如 `runs/demo/.../harness/scripts/summarize.py`）。基线 harness 使用正数-only 求和；PPC 会改写脚本以计入贷方——这就是 +100 pt 约定——用 `make self-evolution` · `make check` 验证。

<a id="what-does-r4k--p3k-mean"></a>
## `R=4k` / `P=3k` 是什么意思？

预算随 `--k` 缩放：递归深度为 `k` 时大约 **4k** 次 rollout、**3k** 次 improver session。单步 Propose–Probe–Compose 用 `--k 1`。离线优先：`make self-evolution` · `make check` · `make help`。
见架构预算行与 Mermaid 流水线：[README](../README.zh-CN.md#架构) · [API 约定](API_CONTRACT.zh-CN.md)。

<a id="what-is---dry-run-----seed"></a>
## `--dry-run` / `--seed` 是什么？

`--dry-run` 打印计划中的 harness 步骤，不调用线上 substrate（Offline first 之后更安全）。`--seed` 固定随机种子以便复现（示例常用 `--seed 7`）。默认仍是 Offline first：`--bench demo`。详见 [SETUP](SETUP.zh-CN.md) · README CLI Usage · `make help`。

<a id="parallel-vs-sequential"></a>
## 并行和串行有何区别？

线上 --modes 之前请先走离线优先（make self-evolution · make check）· [阅读顺序](papers/README.md#suggested-reading-order) · `make help`。

| 模式 | Flag | 行为 |
|------|------|------|
| 并行（`agg`） | `--modes parallel` | 候选池更宽，再合成 |
| 串行（`seq`） | `--modes sequential` | 跨 `K` 步更深精炼 |

示意图：[README · 并行更宽 · 串行更深](../README.zh-CN.md#并行更宽--串行更深) · 方法对照：[Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [阅读顺序](papers/README.md#suggested-reading-order)。

## 为什么我 fork 上的 Actions CI 不跑？

`.github/workflows/` 在发布 token 具备 `workflow` 权限前可能仅留在本地（[ROADMAP](ROADMAP.md)）。请本地跑同等检查（fmt · vet · test · self-evolution · sculpt-check — 或 `make check` · `make self-evolution` — [scripts/README.md](../scripts/README.md)）：

```bash
make ci-local
# 另有: make check · make self-evolution · make help · FAQ dry-run/seed
# 或: bash scripts/ci-local.sh
# Windows: powershell -File scripts/ci-local.ps1
# 另有: make help
```

<a id="where-are-the-method-paper-notes"></a>
## 方法论文笔记在哪里？

仓库内索引：[docs/papers/README.md](papers/README.md) — 请先看 [建议阅读顺序](papers/README.md#suggested-reading-order)（对照 → 笔记 → 离线实证 → arXiv） · 英文摘录 · 中文笔记 · [Sculpt ↔ Harness² 对照](papers/README.md#sculpt--harness²) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)。产品文档仍走 [文档入口](README.md)；离线验证继续用 `make self-evolution` · `make check` · 第一小时：[贡献指南](../CONTRIBUTING.md) · `make help`。

<a id="how-do-i-cite-sculpt--harness"></a>
## 如何引用 Sculpt / Harness²？

用 GitHub **Cite this repository**（[CITATION.cff](../CITATION.cff) · 离线优先：`make self-evolution` · `make check` · [论文笔记](papers/README.md) · [对照](papers/README.md#sculpt--harness²) · [阅读顺序](papers/README.md#suggested-reading-order)），方法论文 BibTeX 见 README 引用区（[arXiv:2610.14224](https://arxiv.org/abs/2610.14224)） · `make help`。

<a id="where-should-i-ask-for-help"></a>
## 去哪里求助？

见 [SUPPORT.md](../SUPPORT.md)（含提 Issue 前清单：Go / OS / Python /
`make self-evolution` · `make check` · `make ci-local` · `make help`）。开放提问优先 [Discussions](https://github.com/linuslin-cto/Sculpt/discussions)，缺陷/功能用 [Issues](https://github.com/linuslin-cto/Sculpt/issues)。
安全问题走 [SECURITY.md](../SECURITY.md) 或
[私密 advisory](https://github.com/linuslin-cto/Sculpt/security/advisories/new)，不要开公开 Issue。
维护者名单见 [MAINTAINERS.md](../MAINTAINERS.md)。
