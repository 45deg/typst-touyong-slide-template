# Typst Basics

Use this before opening `vendor/typst/docs`.

## Markup

- Headings: `= Section`, `== Slide heading`.
- Bullets: start a line with `-`. Keep slide bullets short.
- Emphasis: `_italic_`, `*bold*`, and backticks for code.
- Comments: `// comment`.
- Include files with `#include "content.typ"`.
- Import symbols with `#import "components.typ": *`.

## Syntax Cheat Sheet

| Need | Typst form | Note |
| --- | --- | --- |
| Call function | `#text(size: 20pt)[Text]` | `#` enters code from markup. |
| Content argument | `[Visible text]` | Use for slide text and rich markup. |
| String argument | `"file.png"` | Use for paths, ids, raw metadata. |
| Named argument | `title: [結論]` | Needs commas in calls. |
| Optional empty | `none` | Common sentinel in components. |
| Array | `([A], [B], [C])` | Trailing comma is OK and safer. |
| Dictionary | `(key: "value")` | Access with `.key` if needed. |
| Spread items | `..items` | Expands arguments or content arrays. |

## Code Mode

Typst markup becomes code after `#`.

```typst
#let title = "Short title"
#text(size: 24pt, weight: "bold")[Important]
```

Use square brackets for content blocks: `[visible slide text]`.
Use quotes for strings: `"16-9"` or `"slides.pdf"`.

Code blocks use `{ ... }`; visible content uses `[ ... ]`.

```typst
#let x = {
  let a = 1
  a + 2
}

#block[
  This is visible.
]
```

## Data

- Arrays: `(1, 2, 3)` or `([A], [B], [C])`.
- Named values: `(title: [Intro], count: 3)`.
- Dictionaries are usually written as named argument records.

## Content vs String

| Use content when | Use string when |
| --- | --- |
| Text appears on slide | File path or URL |
| Text may contain markup | Theme option such as `"16-9"` |
| Passing `title`, `body`, `bullets` | Comparing `kind == "alert"` |

Wrong: `title: "結論"` for local slide components.
Right: `title: [結論]`.

## Paths

- From `slides/content.typ`, images usually use `"../assets/images/name.png"`.
- From `slides/main.typ`, includes use `"content.typ"` because both are in `slides/`.
- Package import uses `@preview`, local import uses a quoted path.

## Units

- Length: `pt`, `em`, `cm`, `mm`, `%`.
- Ratios in layout: `1fr`, `2fr`.
- Colors: `rgb("#1f5eff")`, `white`, `black`.

## Common Errors

- Missing comma in argument lists.
- Using `"text"` where a component expects `[content]`.
- Forgetting `#` before a function call.
- Mismatched `(`, `[`, or `{`.
- Importing a file path from the wrong directory.
- Using raw HTML/CSS habits; Typst layout is functions plus content blocks.
