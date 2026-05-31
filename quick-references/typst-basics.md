# Typst Basics

Use this before opening `vendor/typst/docs`.

## Markup

- Headings: `= Section`, `== Slide heading`.
- Bullets: start a line with `-`. Keep slide bullets short.
- Emphasis: `_italic_`, `*bold*`, and backticks for code.
- Comments: `// comment`.
- Include files with `#include "content.typ"`.
- Import symbols with `#import "components.typ": *`.

## Code Mode

Typst markup becomes code after `#`.

```typst
#let title = "Short title"
#text(size: 24pt, weight: "bold")[Important]
```

Use square brackets for content blocks: `[visible slide text]`.
Use quotes for strings: `"16-9"` or `"slides.pdf"`.

## Data

- Arrays: `(1, 2, 3)` or `([A], [B], [C])`.
- Named values: `(title: [Intro], count: 3)`.
- Dictionaries are usually written as named argument records.

## Common Errors

- Missing comma in argument lists.
- Using `"text"` where a component expects `[content]`.
- Forgetting `#` before a function call.
- Mismatched `(`, `[`, or `{`.
- Importing a file path from the wrong directory.
