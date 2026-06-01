# Touying スライドテンプレート

Typst + Touying で PDF スライドを作るための小さなテンプレートです。通常は `slides/content.typ` だけを編集します。

## 必要なもの

- Typst 0.14+
- `make`
- フォントやアイコンを取得する場合は `curl`
- サブモジュール対応の `git`

## 使い方

```bash
git submodule update --init --recursive
make build
```

PDF は `dist/slides.pdf` に生成されます。

```bash
make watch  # 変更を監視して再生成
make check  # 軽い検証 + コンパイル
make clean  # 生成済み PDF を削除
```

## 任意アセット

フォントとアイコンは初期状態では同梱しません。必要なときだけ `tools/assets.sh` で取得します。

```bash
tools/assets.sh fonts
tools/assets.sh icons
```

フォントは BIZ UDPGothic がデフォルトです。別の日本語フォントも選べます。

```bash
FONT_FAMILY=m-plus-1p tools/assets.sh fonts
FONT_FAMILY=noto-cjk tools/assets.sh fonts
```

アイコンは Lucide から必要分だけ取得します。

```bash
ICONS="check-circle target users" tools/assets.sh icons
```

取得したフォントとアイコンは git 管理対象外です。`make build`、`make watch`、`make check` は `assets/fonts` をフォントパスとして参照します。

## ディレクトリ構成

```text
slides/
  main.typ        エントリーポイント
  config.typ      タイトル、著者、日付、色
  theme.typ       Touying のテーマとフォント
  components.typ  再利用するスライド部品
  content.typ     本体のスライド内容

assets/
  fonts/          任意のローカルフォント
  icons/          任意の SVG アイコン
  images/         画像アセット
  charts/         グラフアセット

briefs/           新しいデッキの元になるブリーフ
dist/             生成物
vendor/           Typst と Touying のドキュメント用サブモジュール
```

LLM 向けの参照資料と運用手順は `AGENTS.md`、`quick-references/`、`skills/`、`prompts/` にあります。

## デッキの編集

通常の編集対象は `slides/content.typ` です。全体のメタデータやデザインは次のファイルにあります。

- `slides/config.typ`
- `slides/theme.typ`
- `slides/components.typ`

新しいレイアウトコードを足す前に、既存のコンポーネントを使ってください。

## サブモジュール

ドキュメント用のサブモジュールは次の場所にあります。

- `vendor/typst`
- `vendor/touying`

これらは編集対象ではなく、参照用です。
