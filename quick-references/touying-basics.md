# Touying Basics

Touying provides presentation behavior on top of Typst: slides, themes, page size, counters, pauses, and speaker notes.

## Minimal Deck

```typst
#import "@preview/touying:0.7.3": *
#import themes.simple: *

#show: simple-theme.with(aspect-ratio: "16-9")

= Title

== First Slide

Hello, Touying!
```

This scaffold uses `slides/main.typ` as the entrypoint and `#include "content.typ"` for editable deck content.

## Local File Roles

| File | Role | Normal edit? |
| --- | --- | --- |
| `slides/content.typ` | Deck body | Yes |
| `slides/components.typ` | Approved slide APIs | Rare |
| `slides/theme.typ` | Touying theme setup | Rare |
| `slides/config.typ` | Metadata, colors, fonts | Rare |
| `slides/main.typ` | Imports, global text settings | No |

## Slide Types

- Normal slide: `#slide[...]`.
- Heading slide: Touying themes can turn headings such as `== Title` into slides.
- Title slide: use the scaffold `#title-slide(...)`.
- Section slide: use `#section-slide(...)`.
- Message slide: use `#message-slide(...)`.
- Agenda slide: use `#agenda-slide(...)`.
- Beamer-style block slide: use `#block-slide(...)`.
- Comparison slide: use `#comparison-slide(...)`.
- Process slide: use `#process-slide(...)`.
- Timeline slide: use `#timeline-slide(...)`.
- Metric slide: use `#metric-slide(...)`.
- Image slide: use `#image-slide(...)`.
- Dense handout layout: use `#dense-layout-slide(...)`.
- Dense handout table: use `#dense-table-slide(...)`.
- Final takeaway slide: use `#takeaway-slide(...)`.

## Component Picker

| Need | Component | Required args |
| --- | --- | --- |
| Cover | `title-slide` | none; reads config defaults |
| Chapter break | `section-slide` | `title` |
| One big claim | `message-slide` | `title`, `message` |
| Bullets | `bullets-slide` | `title`, `bullets` |
| Two free columns | `two-column-slide` | `title`, `left`, `right` |
| Before/after | `comparison-slide` | `left-title`, `left`, `right-title`, `right` |
| Framed point | `block-slide` | `block-title`, `body` |
| Steps | `process-slide` | `steps` |
| Time plan | `timeline-slide` | `events` |
| KPI | `metric-slide` | `metric`, `label` |
| Image | `image-slide` | `path` |
| Dense grid | `dense-layout-slide` | `title`, `blocks` |
| Dense card | `dense-section-card` | `title`, `body` |
| Dense KPI | `dense-kpi-card` | `label`, `value` |
| Dense table | `dense-table-slide` | `title`, `cells` |
| Dense note | `dense-note` | `body` |
| Closing | `takeaway-slide` | `message` |

## Argument Patterns

```typst
#bullets-slide(
  title: [確認事項],
  lead: [先に条件を揃えます。],
  bullets: (
    [対象部署は営業企画],
    [期間は2週間],
    [成果は工数で見る],
  ),
)
```

Rules: `title` is content, `bullets` is an array, `kind` is a string, `path` is a string.

## Icon Assets

Use local SVG icons from `assets/icons/`.

```bash
make icons
make icons ICONS="check-circle file-text users"
```

Then place an icon in Typst with:

```typst
#icon("check-circle", size: 1.2em)
```

Dense cards can also receive `icon-name`:

```typst
#dense-section-card(title: [現状分析], icon-name: "search", body: [課題を分類します。])
#dense-kpi-card(label: [売上高], value: [6,842百万円], icon-name: "trending-up")
```

Keep icon choices specific to the deck. Do not vendor a full icon library unless explicitly requested.

## Component Examples

Use predefined components instead of hand-rolling layout in `slides/content.typ`.

```typst
#block-slide(
  title: [判断材料],
  block-title: [注意点],
  kind: "alert",
  body: [初回導入では対象部署を1つに絞ります。],
)

#comparison-slide(
  title: [導入前後],
  left-title: [Before],
  left: [- 手作業で転記],
  right-title: [After],
  right: [- Slackに承認を集約],
)

#process-slide(
  title: [進め方],
  steps: (
    [対象帳票を3つ選ぶ],
    [入力項目を固定する],
    [2週間だけ試す],
  ),
)
```

Dense handout example:

```typst
#dense-layout-slide(
  title: [月次レポート],
  lead: [営業利益と解約率を同じ紙面で確認します。],
  columns: (1fr, 1fr, 1fr),
  blocks: (
    dense-kpi-card(label: [売上高], value: [6,842百万円], delta: [前年比 +12.4%], icon-name: "trending-up"),
    dense-kpi-card(label: [営業利益], value: [1,532百万円], delta: [前年比 +18.7%], icon-name: "target", kind: "example"),
    dense-section-card(title: [主要ポイント], number: [1], icon-name: "check-circle", body: [
      - 既存顧客の単価が上昇
      - 解約率は前月比で悪化
      - 追加施策はCS主導
    ]),
  ),
  note: [速報値のため、月末締めで変わる可能性があります。],
)
```

Dense table example:

```typst
#dense-table-slide(
  title: [比較表],
  columns: (1fr, 1fr, 1fr),
  cells: (
    table.header[項目][A案][B案],
    [費用], [100万円], [80万円],
    [期間], [2か月], [1か月],
  ),
)
```

## Raw Touying Escape Hatch

Use raw Touying only when no local component fits:

```typst
#slide[
  #slide-title([短い題名])
  - 1点目
  - 2点目
]
```

If the pattern repeats twice, move it to `slides/components.typ` instead of copying raw layout.

## Heading Controls

Touying recognizes special labels on headings:

| Label | Effect |
| --- | --- |
| `<touying:hidden>` | Suppress the generated slide/page. |
| `<touying:skip>` | Heading does not create a section slide. |
| `<touying:unnumbered>` | Exclude from slide counter. |
| `<touying:unoutlined>` | Exclude from `outline()`. |
| `<touying:unbookmarked>` | Exclude from PDF bookmarks. |
| `<touying:handout>` | Show only in handout mode. |

Example:

```typst
== Outline <touying:hidden>
#components.adaptive-columns(outline(title: none, indent: 1em))
```

## Config Overrides

| Scope | Syntax | Use |
| --- | --- | --- |
| Theme-wide | `#show: simple-theme.with(...)` | Normal setup. |
| Following/current slides | `#show: touying-set-config.with(...)` | Temporary color/page changes. |
| One slide | `#slide(config: config-page(fill: ...))[...]` | Local background or page config. |
| Next slide | `#show: touying-set-config.with(defer: true, ...)` | Appendix/preamble changes. |

Do not use raw `#set page(...)` in Touying slides; Touying manages page state through config.

## Pauses

Insert `#pause` between content blocks for incremental reveal. Use sparingly because each pause creates another PDF step.

## Speaker Notes

Touying supports `#speaker-note[...]` in themes that expose notes. Keep notes out of the initial scaffold unless the delivery workflow requires them.

For pdfpc presenter-console metadata, Touying also supports:

```typst
#pdfpc.speaker-note("Only the speaker sees this.")
```

Export the sidecar with `typst query --root . slides/main.typ --field value --one "<pdfpc-file>" > dist/slides.pdfpc` when that workflow is needed.
