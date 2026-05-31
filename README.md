# AI Slide Scaffold

Typst + Touying を使い、LLMが安定して高品質なスライドを生成するための scaffold project です。Beamer 相当のPDF出力を保ちながら、LLMが通常編集する範囲を `slides/content.typ` に限定します。

## Structure

```text
slides/              Typst deck source
quick-references/    LLMが最初に読む短い実務メモ
skills/              deck作成・編集・レビュー・debug用の作業手順
prompts/             LLM運用プロンプト
briefs/              入力ブリーフ
assets/              画像・図表・ロゴ
vendor/              Typst / Touying 公式docsのsubmodule
dist/                生成PDF
```

## Submodules

このリポジトリは `vendor/typst` と `vendor/touying` を参照します。公式リポジトリ全体を毎回読む前提にはせず、docs を sparse-checkout します。

```bash
git submodule update --init --recursive

cd vendor/typst
git sparse-checkout init --cone
git sparse-checkout set docs

cd ../touying
git sparse-checkout init --cone
git sparse-checkout set docs
```

必要な場合のみ README、examples、package metadata、theme examples を追加してください。不要なソースコード全体は取得しません。

## Build

```bash
make build
```

生成物は `dist/slides.pdf` です。

## Watch

```bash
make watch
```

## Check

```bash
make check
```

`check` は `slides/content.typ` が空でないこと、`#set page` や `#show:` を含まないことを軽く検証してからPDFをcompileします。

## LLM Editing Rule

通常、LLMに編集させるファイルは `slides/content.typ` だけです。

指示がある場合のみ、以下を編集します。

- `slides/config.typ`: タイトル、著者、日付、ブランドカラー
- `slides/theme.typ`: Touying theme、ページ比率、基本文字設定
- `slides/components.typ`: LLMが使う定型スライド部品

## Reference Order

LLMは次の順序で参照します。

1. `quick-references/`
2. `skills/`
3. `slides/` の既存実装
4. `vendor/touying/docs`
5. `vendor/typst/docs`

公式docsを最初から大きく読むのではなく、まず短いローカル参照で解決します。

## Quick References

`quick-references/` は公式docsのコピーではなく、スライド作成に必要な実務メモです。Typst構文、layout、関数、math、Touyingの基本、pause、文体ルール、troubleshootingを短くまとめています。

## Skills

- `skills/deck-writer.md`: 新規deck作成
- `skills/slide-editor.md`: 既存deck修正
- `skills/visual-reviewer.md`: PDFまたはTypstソースレビュー
- `skills/typst-debugger.md`: compile error修正

## New Deck Workflow

1. `briefs/input.md` または `prompts/user-template.md` に要件を書く。
2. LLMに `quick-references/` と `skills/deck-writer.md` を読ませる。
3. `slides/content.typ` だけを更新する。
4. `make build` を実行する。
5. PDFを確認し、必要なら `skills/visual-reviewer.md` の観点で修正する。

## Debug Workflow

1. `make check` を実行する。
2. 最初のcompile errorだけを見る。
3. `quick-references/troubleshooting.md` を確認する。
4. 未解決なら `vendor/typst/docs` または `vendor/touying/docs` を確認する。
5. 最小差分で直し、再度 `make check` を実行する。

## Contributor Notes

- `vendor/` 配下のdocsを直接改変しないでください。
- 通常deckでは predefined components だけを使ってください。
- 1スライド1メッセージ、箇条書き最大3点を守ってください。
- 画像や図表は `assets/` に置いてください。
- `dist/` は生成物置き場です。
