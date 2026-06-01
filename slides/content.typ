#import "components.typ": *

#dense-layout-slide(
  title: [1 レポートサマリー],
  lead: [概況、主要指標、判断材料を1枚で確認します。],
  columns: (1.05fr, 1.45fr, 0.95fr),
  blocks: (
    dense-section-card(title: [エグゼクティブサマリー], icon-name: "file-text", body: [
      売上高は前年同期比で増加。営業利益は粗利改善と販管費抑制により伸長しました。
      下期は海外市場と新製品投入が焦点です。
    ]),
    dense-section-card(title: [売上高・営業利益], icon-name: "trending-up", body: [
      #table(
        columns: (0.8fr, 1fr, 1fr, 1fr, 1fr),
        inset: (x: 0.35em, y: 0.3em),
        stroke: 0.4pt + rgb("#d9e1ea"),
        table.header[四半期][1Q][2Q][3Q][4Q],
        [売上高], [3,850], [4,180], [4,960], [6,842],
        [営業益], [920], [1,070], [1,310], [1,532],
      )
      #v(0.35em)
      #grid(columns: (auto, 1fr), gutter: 0.45em)[売上][#rect(width: 88%, height: 5pt, fill: brand-primary)]
      #grid(columns: (auto, 1fr), gutter: 0.45em)[利益][#rect(width: 72%, height: 5pt, fill: brand-accent)]
    ]),
    dense-section-card(title: [主要ポイント], icon-name: "check-circle", body: [
      - 売上高は +12.4%
      - 営業利益は +18.7%
      - 新製品Aは計画比120%
      - 下期は海外市場を強化
    ]),
    dense-kpi-card(label: [売上高], value: [6,842百万円], delta: [前年同期比 +12.4%], icon-name: "trending-up"),
    dense-kpi-card(label: [営業利益], value: [1,532百万円], delta: [前年同期比 +18.7%], icon-name: "target", kind: "example"),
    dense-kpi-card(label: [営業利益率], value: [22.4%], delta: [前年差 +1.1pt], icon-name: "presentation"),
  ),
  note: [数値は2024年6月時点の管理会計ベースです。],
)

#dense-table-slide(
  title: [2 比較表],
  lead: [サービス候補を同じ評価軸で比較します。],
  columns: (1.05fr, 1.25fr, 1.25fr, 1.25fr, 1fr),
  cells: (
    table.header[比較項目][自社A][競合B][競合C][備考],
    [主な特徴], [更新頻度を一元管理], [導入が簡単], [低価格], [要件により変動],
    [初期費用], [100万円], [50万円], [30万円], [税抜],
    [月額費用], [20万円], [15万円], [10万円], [100名想定],
    [導入期間], [2-3か月], [1-2か月], [1か月], [平均的なケース],
    [拡張性], [高い], [中], [低い], [外部システム連携],
    [サポート], [専任担当], [メール・電話], [メールのみ], [日本語対応],
    [導入社数], [850社], [420社], [230社], [2024年6月時点],
  ),
  note: [評価は公開情報とヒアリング結果をもとにした概算です。],
)

#dense-layout-slide(
  title: [3 プロセス],
  lead: [業務フローと導入ステップを横並びで示します。],
  columns: (1fr, 1fr, 1fr, 1fr, 1fr),
  blocks: (
    dense-section-card(title: [要件定義], number: [01], icon-name: "users", body: [
      - 現状分析
      - 課題整理
      - 要件定義書作成
      - 合意形成
      #v(0.2em)
      #strong[目安: 2週間]
    ]),
    dense-section-card(title: [設計], number: [02], icon-name: "file-text", body: [
      - 基本設計
      - 詳細設計
      - 画面設計
      - データ設計
      #v(0.2em)
      #strong[目安: 2-3週間]
    ]),
    dense-section-card(title: [開発・構築], number: [03], icon-name: "settings", body: [
      - アプリ開発
      - 環境構築
      - データ移行準備
      - 単体テスト
      #v(0.2em)
      #strong[目安: 4-6週間]
    ]),
    dense-section-card(title: [テスト], number: [04], icon-name: "list-check", body: [
      - 結合テスト
      - システムテスト
      - UAT
      - 性能テスト
      #v(0.2em)
      #strong[目安: 2週間]
    ]),
    dense-section-card(title: [本番導入], number: [05], icon-name: "database", body: [
      - 本番反映
      - 操作トレーニング
      - 運用設計
      - 保守開始
      #v(0.2em)
      #strong[目安: 1-2週間]
    ]),
  ),
  note: [各フェーズの成果物レビューと合意を徹底し、手戻りを抑えます。],
)

#dense-layout-slide(
  title: [4 タイムライン],
  lead: [プロジェクト計画とマイルストーンを月次で管理します。],
  columns: (2.2fr, 0.9fr),
  blocks: (
    dense-section-card(title: [2024年 上期計画], icon-name: "clock", body: [
      #table(
        columns: (0.9fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
        inset: (x: 0.24em, y: 0.3em),
        stroke: 0.35pt + rgb("#d9e1ea"),
        table.header[フェーズ][4月][5月][6月][7月][8月][9月],
        [要件定義], [4/1-4/30], [], [], [], [], [],
        [設計], [], [5/1-6/15], [], [], [], [],
        [開発], [], [], [6/16-8/15], [], [], [],
        [テスト], [], [], [], [8/1-9/30], [], [],
        [導入準備], [], [], [], [], [10/1-10/15], [],
        [運用改善], [], [], [], [], [], [10/17-],
      )
      #v(0.35em)
      #text(size: dense-caption-size, fill: brand-muted)[主要マイルストーン: 6/15 設計完了、8/16 結合テスト完了、10/16 導入判定]
    ]),
    dense-section-card(title: [サイドノート], icon-name: "circle-alert", kind: "example", body: [
      - 毎週の定例会で進捗確認
      - リスク発生時は即日共有
      - 各マイルストーンで品質レビュー
      - 遅延時はスコープを再調整
    ]),
  ),
  note: [日程は現時点の想定です。要件確定後に再調整します。],
)

#dense-layout-slide(
  title: [5 ダッシュボード],
  lead: [KPI、構成比、推移を同じ画面でモニタリングします。],
  columns: (1fr, 1fr, 1fr, 1fr, 1fr),
  blocks: (
    dense-kpi-card(label: [売上高], value: [6,842百万円], delta: [前年比 +12.4%], icon-name: "trending-up"),
    dense-kpi-card(label: [営業利益], value: [1,532百万円], delta: [前年比 +18.7%], icon-name: "target", kind: "example"),
    dense-kpi-card(label: [粗利率], value: [34.8%], delta: [前年差 +2.1pt], icon-name: "check-circle"),
    dense-kpi-card(label: [新規顧客数], value: [582社], delta: [前年比 +9.8%], icon-name: "users"),
    dense-kpi-card(label: [解約率], value: [1.2%], delta: [前月比 -0.3pt], icon-name: "circle-alert", kind: "alert"),
    dense-section-card(title: [売上高の推移], body: [
      #grid(columns: (auto, 1fr), gutter: 0.45em)[1Q][#rect(width: 58%, height: 7pt, fill: brand-primary)]
      #grid(columns: (auto, 1fr), gutter: 0.45em)[2Q][#rect(width: 72%, height: 7pt, fill: brand-primary)]
      #grid(columns: (auto, 1fr), gutter: 0.45em)[3Q][#rect(width: 66%, height: 7pt, fill: brand-primary)]
      #grid(columns: (auto, 1fr), gutter: 0.45em)[4Q][#rect(width: 88%, height: 7pt, fill: brand-primary)]
    ]),
    dense-section-card(title: [製品別構成比], body: [
      #grid(columns: (auto, 1fr, auto), gutter: 0.35em)[製品A][#rect(width: 88%, height: 7pt, fill: brand-primary)][38%]
      #grid(columns: (auto, 1fr, auto), gutter: 0.35em)[製品B][#rect(width: 63%, height: 7pt, fill: brand-accent)][27%]
      #grid(columns: (auto, 1fr, auto), gutter: 0.35em)[製品C][#rect(width: 47%, height: 7pt, fill: rgb("#3fa66b"))][20%]
      #grid(columns: (auto, 1fr, auto), gutter: 0.35em)[その他][#rect(width: 35%, height: 7pt, fill: rgb("#a0a9b5"))][15%]
    ]),
    dense-section-card(title: [営業利益率の推移], body: [
      #table(
        columns: (1fr, 1fr, 1fr, 1fr, 1fr),
        inset: (x: 0.35em, y: 0.3em),
        stroke: 0.35pt + rgb("#d9e1ea"),
        table.header[][1Q][2Q][3Q][4Q],
        [2023], [25%], [27%], [28%], [29%],
        [2024], [28%], [30%], [32%], [34%],
      )
    ]),
  ),
  note: [速報値のため、月次締めで変わる可能性があります。],
)

#dense-layout-slide(
  title: [6 事例紹介],
  lead: [顧客、課題、実施内容、成果を横並びで整理します。],
  columns: (1fr, 1fr, 1fr, 1fr),
  blocks: (
    dense-section-card(title: [背景・課題], icon-name: "database", body: [
      - 業務が部門ごとに分断
      - データ集計に時間がかかる
      - 在庫の可視化が不十分
      - 経営判断が遅れる
    ]),
    dense-section-card(title: [実施内容], icon-name: "settings", body: [
      - 業務プロセスを標準化
      - 当社システムを導入
      - ダッシュボード可視化
      - 現場向けトレーニング
    ]),
    dense-section-card(title: [成果・効果], icon-name: "trending-up", body: [
      - 月次集計時間を60%削減
      - 在庫回転率が25%向上
      - 欠品率を1.8pt改善
      - 意思決定のスピード向上
    ]),
    dense-section-card(title: [お客様の声], icon-name: "users", kind: "example", body: [
      「データに基づいた迅速な意思決定が可能になり、収益性が大きく改善しました。」
      #v(0.35em)
      #text(size: dense-caption-size, fill: brand-muted)[株式会社○○ 経営企画部長]
    ]),
    dense-kpi-card(label: [月次集計時間], value: [60%削減], delta: [手作業を半減], icon-name: "clock"),
    dense-kpi-card(label: [在庫回転率], value: [25%向上], delta: [滞留在庫を圧縮], icon-name: "check-circle"),
    dense-kpi-card(label: [欠品率], value: [1.8pt改善], delta: [販売機会損失を抑制], icon-name: "target"),
    dense-kpi-card(label: [投資回収期間], value: [8か月], delta: [初年度内に回収], icon-name: "presentation", kind: "example"),
  ),
  note: [顧客名と数値は事例化用に一部加工しています。],
)

#dense-layout-slide(
  title: [7 マトリクス],
  lead: [優先度と実現難易度で施策を分類します。],
  columns: (1.4fr, 1fr),
  blocks: (
    dense-section-card(title: [優先度ポートフォリオ], icon-name: "target", body: [
      #table(
        columns: (1fr, 1fr),
        inset: (x: 0.45em, y: 0.45em),
        stroke: 0.5pt + rgb("#d9e1ea"),
        [#block(fill: rgb("#edf9f1"), inset: 0.55em, radius: 4pt)[#strong[クイックウィン] #linebreak()施策A: 業務自動化 #linebreak()施策B: レポート改善]],
        [#block(fill: rgb("#fff1ee"), inset: 0.55em, radius: 4pt)[#strong[戦略的重点領域] #linebreak()施策D: 新製品開発 #linebreak()施策E: 海外展開]],
        [#block(fill: rgb("#eef5ff"), inset: 0.55em, radius: 4pt)[#strong[見直し・低優先] #linebreak()施策G: プロセス見直し #linebreak()施策H: ツール統合]],
        [#block(fill: rgb("#f5f6fa"), inset: 0.55em, radius: 4pt)[#strong[長期検討領域] #linebreak()施策I: M&A検討 #linebreak()施策J: 新規事業探索]],
      )
      #v(0.35em)
      #text(size: dense-caption-size, fill: brand-muted)[縦軸: 影響度 / 横軸: 実現難易度]
    ]),
    dense-section-card(title: [考え方], icon-name: "lightbulb", body: [
      影響度と実現難易度の2軸で施策を評価し、リソース配分を決めます。
      #v(0.35em)
      #strong[評価基準]
      - 影響度: 売上・利益・顧客価値
      - 実現難度: コスト・工数・技術難度
    ]),
    dense-section-card(title: [実施順序], icon-name: "list-check", kind: "example", body: [
      - 短期: 6か月内に実施
      - 中期: 6-18か月で実施
      - 長期: 18か月以降で検討
    ]),
  ),
)

#dense-table-slide(
  title: [8 詳細表],
  lead: [予算計画と費用内訳を表形式で示します。],
  columns: (1.15fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  cells: (
    table.header[科目][2023上期][2023下期][2024上期][2024下期][前年比],
    [売上高], [12,145], [12,987], [13,650], [14,850], [+12.4%],
    [売上原価], [7,012], [7,538], [7,785], [8,365], [+11.0%],
    [売上総利益], [5,133], [5,449], [5,865], [6,485], [+16.7%],
    [販管費], [3,201], [3,412], [3,450], [3,750], [+8.9%],
    [人件費], [1,520], [1,631], [1,640], [1,770], [+8.2%],
    [広告宣伝費], [610], [645], [660], [700], [+8.4%],
    [その他経費], [1,071], [1,136], [1,150], [1,280], [+10.1%],
    [営業利益], [1,932], [2,037], [2,415], [2,735], [+19.7%],
    [営業利益率], [15.9%], [15.7%], [17.7%], [18.4%], [+2.3pt],
  ),
  note: [2024年度計画は2024年6月時点の前提に基づく概算値です。],
)

#dense-layout-slide(
  title: [9 複合レイアウト],
  lead: [図解、主要ポイント、データハイライトを1枚にまとめます。],
  columns: (1.1fr, 1.15fr, 1fr),
  blocks: (
    dense-section-card(title: [ビジネスモデル], icon-name: "database", body: [
      #table(
        columns: (1fr, 1fr),
        inset: (x: 0.35em, y: 0.35em),
        stroke: 0.4pt + rgb("#d9e1ea"),
        table.header[インプット][アウトカム],
        [人材], [製品・サービス],
        [データ], [顧客満足向上],
        [資本], [収益の拡大],
        [パートナー], [社会的価値],
      )
    ]),
    dense-section-card(title: [プロセス], icon-name: "settings", body: [
      #align(center)[
        #block(fill: rgb("#edf5ff"), stroke: 0.6pt + brand-primary, inset: 0.7em, radius: 5pt)[開発]
        #v(0.25em)
        #text(size: dense-kpi-value-size, fill: brand-primary)[↓]
        #v(0.25em)
        #block(fill: rgb("#edf5ff"), stroke: 0.6pt + brand-primary, inset: 0.7em, radius: 5pt)[提供]
        #v(0.25em)
        #text(size: dense-kpi-value-size, fill: brand-primary)[↓]
        #v(0.25em)
        #block(fill: rgb("#edf5ff"), stroke: 0.6pt + brand-primary, inset: 0.7em, radius: 5pt)[改善]
      ]
    ]),
    dense-section-card(title: [主要ポイント], icon-name: "check-circle", body: [
      - 顧客価値を起点に改善
      - データを活用し意思決定を短縮
      - パートナー連携で提供価値を拡大
      - 社会価値の創出を継続
    ]),
    dense-kpi-card(label: [顧客満足度], value: [92.3%], icon-name: "users"),
    dense-kpi-card(label: [売上成長率], value: [+12.4%], icon-name: "trending-up"),
    dense-kpi-card(label: [営業利益率], value: [18.1%], icon-name: "target"),
  ),
)
