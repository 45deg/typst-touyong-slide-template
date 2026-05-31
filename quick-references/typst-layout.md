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

## Slides

For two columns, prefer `two-column-slide` in `slides/components.typ`.
For centered pages, use `message-slide`, `quote-slide`, or `section-slide`.

## Images

Store images in `assets/images/`.

```typst
#image("../assets/images/example.png", width: 80%)
```

## Text Size

Use restrained sizes:

- Title: 28-34pt.
- Message: 30-38pt.
- Body: 18-22pt.
- Caption: 14-16pt.
