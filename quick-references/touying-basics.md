# Touying Basics

Touying provides presentation behavior on top of Typst: slides, themes, page size, counters, pauses, and speaker notes.

## Minimal Deck

```typst
#import "@preview/touying:0.7.3": *
#import themes.simple: *

#show: simple-theme.with(aspect-ratio: "16-9")

#slide[
  Slide content
]
```

This scaffold uses `slides/main.typ` as the entrypoint and `#include "content.typ"` for editable deck content.

## Slide Types

- Normal slide: `#slide[...]`.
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
- Final takeaway slide: use `#takeaway-slide(...)`.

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

## Pauses

Insert `#pause` between content blocks for incremental reveal. Use sparingly because each pause creates another PDF step.

## Speaker Notes

Touying supports `#speaker-note[...]` in themes that expose notes. Keep notes out of the initial scaffold unless the delivery workflow requires them.
