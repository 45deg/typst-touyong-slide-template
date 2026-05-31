#import "components.typ": *

#title-slide()

#section-slide(
  kicker: [Scaffold],
  title: [LLMが壊しにくいスライド基盤],
)

#message-slide(
  title: [設計方針],
  message: [編集面を狭くし、品質を安定させる],
  note: [通常のdeck生成では、この `content.typ` だけを変更します。],
)

#bullets-slide(
  title: [参照順序],
  lead: [LLMは短いローカル資料から確認します。],
  bullets: (
    [まず `quick-references/` を読む],
    [未解決なら `skills/` と既存実装を見る],
    [最後に `vendor/` の公式docsへ戻る],
  ),
)

#two-column-slide(
  title: [役割分担],
  left-title: [固定する領域],
  left: [
    - `config.typ`
    - `theme.typ`
    - `components.typ`
  ],
  right-title: [主に編集する領域],
  right: [
    - `content.typ`
    - `briefs/input.md`
    - 必要な画像や図表
  ],
)

#quote-slide(
  title: [運用ルール],
  quote: [1スライド1メッセージ。箇条書きは最大3点。],
  source: [quick-references/writing-rules.md],
)
