---
name: confluence-editing
description: >
  Confluence ページの作成・編集時に適用する標準フォーマットルール。
  MCP server 経由で Confluence を操作する際に参照する。
---

# Confluence 編集スキル

特に指定がない限り、以下のルールに従って Confluence ページを作成・編集する。

## ページタイトル

- タイトルを見出し1（h1）として本文中に繰り返し記述しない。Confluence はページタイトルを自動で h1 として表示するため、本文は h2 から開始する。
- 子ページを作成する際、同階層に既存の子ページがある場合はタイトルの prefix を統一する。
  - 例: 既存ページが `[Design] 認証フロー` であれば、新規ページも `[Design] セッション管理` のように揃える。

## 見出し（Header）

- 見出しはコンテンツブロックの区切りとして扱う。
- ブロックの区切りごとに前後に1行の空行を挿入し、視覚的な分離を確保する。

## コードブロック

- コードブロックでは行番号を表示しない。
- コードの言語に適した format（syntax highlight）を選択する。
  - Python → `python`、Bash → `bash`、SQL → `sql` など。
- Confluence のフォーマット選択肢に存在しない言語（PromQL, HCL など）の場合は、format 指定なし（plain text）で構わない。

## リンク

- 関連する Wiki ページや外部記事のリンクが判明している場合は、ドキュメントの末尾に `## References` ブロックを作成し、そこにまとめる。
- リンクは URL を直接表示せず、ページや記事のタイトルをリンクテキストにする。
  - ✅ `[Prometheus Query Basics](https://...)`
  - ❌ `https://prometheus.io/docs/prometheus/latest/querying/basics/`
- 本文中で特定のページを参照する場合はインラインリンクとし、References にも重複して記載して構わない。

## 言語

- 入力ソース（参照するドキュメント、コード、会話など）の言語は問わない。どの言語のリソースでも読み込んでよい。
- ドキュメントとして Confluence に出力する言語は**英語**とする。

## 作図

- 図を作成する場合は draw.io（Diagrams for Confluence）マクロを使用する。
- <!-- TODO: draw.io の詳細な作図ルール（スタイル、色、レイアウト等）を別スキルとして定義し、ここから参照する -->
