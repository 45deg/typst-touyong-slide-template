# Touying スライドテンプレート

Typst + Touying で PDF スライドを作るための小さなテンプレートです。本文は `slides/content.typ` に集約し、テーマ、ブランド設定、再利用コンポーネントを分けています。

## 必要なもの

- Typst 0.14+
- `make`
- 初回のフォントやアイコン準備に `curl`
- サブモジュール対応の `git`

## 初期セットアップ

```bash
git submodule update --init --recursive
make fonts
make build
```

PDF は `dist/slides.pdf` に生成されます。

ライブプレビューを使う場合:

```bash
make watch
```

簡単な検証ビルドを実行する場合:

```bash
make check
```

## ディレクトリ構成

```text
slides/
  main.typ        エントリーポイント
  config.typ      タイトル、著者、日付、色
  theme.typ       Touying のテーマとフォント
  components.typ  再利用するスライド部品
  content.typ     本体のスライド内容

assets/
  fonts/          ローカルの静的 Noto Sans CJK JP フォント
  icons/          必要な SVG アイコン
  images/         画像アセット
  charts/         グラフアセット

briefs/           新しいデッキの元になるブリーフ
dist/             生成物
vendor/           Typst と Touying のドキュメント用サブモジュール
```

LLM 向けの参照資料と運用手順は `AGENTS.md`、`quick-references/`、`skills/`、`prompts/` にあります。

## フォント

このテンプレートは、静的な日本語 OTF 版の Noto Sans CJK JP を使います。以下を実行してください。

```bash
make fonts
```

これで次のファイルがダウンロードされます。

- `assets/fonts/NotoSansCJKjp-Regular.otf`
- `assets/fonts/NotoSansCJKjp-Bold.otf`

フォントのバイナリはサイズが大きいため git 管理対象外です。`make build`、`make watch`、`make check` は Typst に `--font-path assets/fonts` を渡すので、生成される PDF はプラットフォーム依存の CJK フォントに逃げず、`NotoSansCJKjp-*` が埋め込まれます。

## アイコン

必要な SVG アイコンだけを `assets/icons/` に取得します。デフォルトは Lucide static icons です。Lucide は ISC license で配布されています。

```bash
make icons
make icons ICONS="check-circle file-text users"
```

Typst からは次のように使えます。

```typst
#icon("check-circle", size: 1.2em)
```

アイコンを追加したら `assets/icons/LICENSE` も一緒に保持してください。

## サブモジュール

ドキュメント用のサブモジュールは次の場所にあります。

- `vendor/typst`
- `vendor/touying`

これらは編集対象ではなく、参照用です。初期化するには次を実行します。

```bash
git submodule update --init --recursive
```

必要なら、取得範囲を絞れます。

```bash
git -C vendor/typst sparse-checkout init --cone
git -C vendor/typst sparse-checkout set docs
git -C vendor/touying sparse-checkout init --cone
git -C vendor/touying sparse-checkout set docs
```

## よく使うコマンド

```bash
make fonts       # 静的 Noto Sans CJK JP フォントを取得
make icons       # 必要な Lucide SVG アイコンを取得
make build       # dist/slides.pdf を生成
make watch       # 変更を監視して再生成
make check       # 軽い検証 + コンパイル
make refs        # quick references を一覧表示
make fonts-list  # Typst から見えるフォントを表示
make clean       # 生成済み PDF を削除
```

## デッキの編集

通常の編集対象は次のファイルです。

```text
slides/content.typ
```

全体のメタデータやデザインは次のファイルにあります。

- `slides/config.typ`
- `slides/theme.typ`
- `slides/components.typ`

新しいレイアウトコードを足す前に、既存のコンポーネントを使ってください。
