#import "components.typ": *

#title-slide()

#section-slide(
  kicker: [Proposal],
  title: [問い合わせ待ちを減らす],
)

#message-slide(
  title: [提案の要点],
  message: [FAQ上位60件をSlackで即時回答する],
  note: [問い合わせの半数を占める定型質問から始め、有人対応は未解決案件に集中します。],
)

#agenda-slide(
  title: [本日の確認],
  lead: [導入可否ではなく、90日で試す範囲を決めます。],
  items: (
    [1. 現状の詰まりを確認],
    [2. 回答フローを合意],
    [3. KPIと開始条件を決める],
  ),
)

#bullets-slide(
  title: [現状の詰まり],
  lead: [問い合わせは増えていますが、回答者は増えていません。],
  bullets: (
    [一次回答の中央値が32分],
    [同じ質問が月420件],
    [回答履歴がSlackに散在],
  ),
)

#comparison-slide(
  title: [導入前後],
  left-title: [Before],
  left: [
    - 担当者が過去投稿を検索
    - 回答文を手で貼り付け
    - 未対応がチャンネルに残る
  ],
  right-title: [After],
  right: [
    - BotがFAQ候補を返す
    - 根拠リンクを同時に表示
    - 未解決だけチケット化
  ],
  left-kind: "alert",
  right-kind: "example",
)

#image-slide(
  title: [回答フロー],
  path: "../assets/charts/faq-flow.svg",
  image-width: 72%,
)

#process-slide(
  title: [初期構築],
  lead: [最初から全FAQを対象にせず、問い合わせ上位から固めます。],
  steps: (
    [過去90日の問い合わせを分類する],
    [上位60件の回答と根拠URLを整える],
    [Slackの検証チャンネルで2週間試す],
  ),
)

#image-slide(
  title: [期待効果],
  path: "../assets/charts/response-time.svg",
  image-width: 72%,
)

#timeline-slide(
  title: [90日計画],
  lead: [小さく開始し、利用ログを見て対象FAQを増やします。],
  events: (
    [Day 1-14: FAQ上位60件を整備],
    [Day 15-45: CSチーム内で試験運用],
    [Day 46-90: 営業・導入支援へ展開],
  ),
)

#metric-slide(
  title: [成功条件],
  metric: [50%],
  label: [定型質問の自己解決率],
  note: [対象はFAQ上位60件。未解決・低評価回答は毎週レビューします。],
)

#block-slide(
  title: [開始条件],
  block-title: [初回リリースで必要なもの],
  kind: "normal",
  body: [
    FAQ本文、根拠URL、回答できない場合のエスカレーション先を1件ずつ登録します。
    判断が割れる質問は、初回対象から外します。
  ],
)

#takeaway-slide(
  title: [結論],
  message: [まず上位60件だけ自動回答する],
  next: [
    - 来週までに問い合わせログを抽出
    - CSリーダーが対象FAQを承認
    - 2週間の試験チャンネルを作る
  ],
)
