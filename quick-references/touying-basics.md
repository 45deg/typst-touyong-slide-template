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

## Pauses

Insert `#pause` between content blocks for incremental reveal. Use sparingly because each pause creates another PDF step.

## Speaker Notes

Touying supports `#speaker-note[...]` in themes that expose notes. Keep notes out of the initial scaffold unless the delivery workflow requires them.
