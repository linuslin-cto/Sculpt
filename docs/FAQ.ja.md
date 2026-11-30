# FAQ（日本語）— 概要 · anchors: dry-run / R=4k / parallel / paper-notes / cite / ask-for-help

詳細（EN）: [FAQ.md](FAQ.md) · 中文: [FAQ.zh-CN.md](FAQ.zh-CN.md) · Deutsch: [FAQ.de.md](FAQ.de.md) · Francais: [FAQ.fr.md](FAQ.fr.md) · Espanol: [FAQ.es.md](FAQ.es.md) · 한국어: [FAQ.ko.md](FAQ.ko.md) · pt-BR: [FAQ.pt-BR.md](FAQ.pt-BR.md) · Hub: [docs/README.md](README.md) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order).

**Offline first**（API キー不要）: `make self-evolution` · `make check` · [SUPPORT · Offline first](../SUPPORT.md#offline-first).

## API キーは必要ですか？

オフライン demo と大半のユニットテストには **不要** です。可能な限り Offline 再現を優先してください:

```bash
make self-evolution
make check
# または: go test ./demo -run TestSelfEvolution -count=1
# ほか: make help · make ci-local
```

ライブベンチ（`--substrate oc|cx`）は `.env` のプロバイダキーが必要です — Offline 実証のあとで · [.env.example](../.env.example).

## fork で Actions CI が動かない理由は？

`.github/workflows/` はトークンに `workflow` スコープが付くまでローカルのみのことがあります（[ROADMAP](ROADMAP.md)）。ローカルでは:

```bash
make ci-local
# ほか: make check · make self-evolution · make help · FAQ dry-run/seed
# Windows: powershell -File scripts/ci-local.ps1
```

<a id="what-is---dry-run-----seed"></a>
## `--dry-run` / `--seed` とは？

`--dry-run` はライブ substrate なしで予定ストリームを表示します。`--seed` は RNG を固定（例 `--seed 7`）。デフォルトはオフライン優先：`--bench demo`。詳細：[FAQ.md](FAQ.md#what-is---dry-run-----seed)（EN）· [SETUP](SETUP.md) · `make help`。

<a id="what-does-r4k--p3k-mean"></a>
## `R=4k` / `P=3k` とは？

予算は `--k` に比例：深さ `k` でおおよそ **4k** ロールアウトと **3k** improver セッション。`--k 1` は 1 回の Propose–Probe–Compose。オフライン優先: `make self-evolution` · `make check` · `make help`。詳細: [FAQ.md](FAQ.md#what-does-r4k--p3k-mean) (EN)。

<a id="parallel-vs-sequential"></a>
## Parallel vs sequential？

`parallel` (agg) は広く探索、`sequential` (seq) は深く洗練。オフライン優先: `make self-evolution` · `make check` · `make help`。詳細: [FAQ.md](FAQ.md#parallel-vs-sequential) (EN)。
<a id="where-are-the-method-paper-notes"></a>
## 方法論文のノートはどこ？

リポジトリ内: [docs/papers/README.md](papers/README.md) — [読書順](papers/README.md#suggested-reading-order)（地図 → ノート → Offline 証明 → arXiv）· [Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)。オフライン優先: `make self-evolution` · `make check` · `make help`。
<a id="how-do-i-cite-sculpt--harness"></a>
## Sculpt / Harness² の引用方法は？

GitHub **Cite this repository**（[CITATION.cff](../CITATION.cff)）· オフライン優先: `make self-evolution` · `make check` · `make help` · [notes](papers/README.md) · [map](papers/README.md#sculpt--harness²) · [読書順](papers/README.md#suggested-reading-order)。BibTeX は README Citation · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)。
<a id="where-should-i-ask-for-help"></a>
## どこで助けを求めるべきですか？

[SUPPORT.md](../SUPPORT.md) を参照（Issue 前チェック: Go / OS / Python / `make self-evolution` · `make check` · `make ci-local` · `make help`）。質問は [Discussions](https://github.com/linuslin-cto/Sculpt/discussions)、不具合・機能は [Issues](https://github.com/linuslin-cto/Sculpt/issues)。セキュリティは [SECURITY.md](../SECURITY.md)。

## その他

キー、`summarize.py`、引用など → [FAQ.md](FAQ.md)（EN）。
