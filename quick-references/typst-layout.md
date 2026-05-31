# Typst Layout

Prefer predefined slide components. Use this only when editing components.

## Core Tools

- `#align(center)[...]` centers content in its container.
- `#box(width: 100%)[...]` creates an inline container.
- `#block(fill: ..., inset: ..., radius: ...)[...]` creates a block.
- `#grid(columns: (1fr, 1fr), gutter: 1em)[...][...]` makes manual columns.
- `#stack(dir: ttb, spacing: 1em, ...items)` stacks content.
- `#v(1em)` adds vertical space.
- `#h(1em)` adds horizontal space.

## Layout Cheat Sheet

| Need | Use | Avoid |
| --- | --- | --- |
| Two columns | `slide(composer: (1fr, 1fr))[...][...]` | Manual `h()` spacing. |
| Touying columns | `#cols[...][...]` | Hand-tuned absolute positions. |
| Card/block | `block(fill:, stroke:, inset:, radius:)` | Nested cards. |
| Center whole slide | `align(center + horizon)[...]` | Many `#v(...)` guesses. |
| Horizontal layout | `grid(columns:, gutter:)` | Tables for layout. |
| Vertical rhythm | `v(0.4em)` to `v(1.2em)` | Large blank gaps. |
| Repeated rows | `for item in items [...]` | Copy-paste blocks. |

## Size Defaults For Slides

| Element | Size | Notes |
| --- | --- | --- |
| Page text | `21pt` | Set in `slides/main.typ`. |
| Slide title | `30pt` | `slide-title(...)`. |
| Body bullet | inherited | Keep lines short. |
| Big message | `34pt` to `38pt` | One sentence only. |
| Metric | `58pt` | One number or short phrase. |
| Caption | `15pt` | Muted, optional. |

## Slides

For two columns, prefer `two-column-slide` in `slides/components.typ`.
For centered pages, use `message-slide`, `quote-slide`, or `section-slide`.

If editing components, prefer:

```typst
#slide(composer: (1fr, 1fr))[
  #slide-title(title)
  Left
][
  #v(3.2em)
  Right
]
```

Touying's `slide` default composer is column-oriented. Multiple trailing content blocks become columns:

```typst
#slide[
  Left
][
  Right
]
```

For standalone equal-height columns, `#cols` uses `lazy-layout` by default:

```typst
#cols[
  Main
  #lazy-v(1fr)
  Bottom label
][
  Longer main
  #lazy-v(1fr)
  Bottom label
]
```

Use `v(1fr)` inside full slide columns; use `lazy-v(1fr)` inside `cols`/`lazy-layout`.

## Page Model

Touying manages page settings. In themes/components, prefer:

```typst
config-page(
  margin: (x: 4em, y: 2em),
  footer: [Footer],
)
```

Do not add raw `#set page(...)` to normal slide content; Touying may reset it.

## Images

Store images in `assets/images/`.

```typst
#image("../assets/images/example.png", width: 80%)
```

Use `image-slide(...)` in normal deck content:

```typst
#image-slide(
  title: [現場写真],
  path: "../assets/images/example.png",
  caption: [2026年5月時点],
)
```

## Text Size

Use restrained sizes:

- Title: 28-34pt.
- Message: 30-38pt.
- Body: 18-22pt.
- Caption: 14-16pt.

## Japanese Layout Notes

- Do not justify Japanese slide paragraphs; scaffold sets `justify: false`.
- Prefer short manual line breaks over long wrapped headlines.
- Keep Latin labels short: `Before`, `After`, `Step 1`.

## Tables

Use tables sparingly on slides. When needed:

```typst
#table(
  columns: (auto, 1fr, auto),
  table.header[項目][説明][状態],
  [A], [短い説明], [OK],
)
```

- Prefer `table.header[...]` for the first row.
- Use `1fr` to give the description column remaining width.
- If the table gets dense, split it into bullets or a process slide.
