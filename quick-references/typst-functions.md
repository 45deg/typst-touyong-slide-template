# Typst Functions

Use functions only in `slides/components.typ` unless instructed.

## Definitions

```typst
#let name = "value"
#let component(title: none, body: none) = [
  #text(weight: "bold")[#title]
  #body
]
```

Named arguments keep calls readable:

```typst
#component(title: [Result], body: [Short text])
```

Optional arguments use defaults such as `none`, `()`, or `[:]`.

## Content Arguments

Square brackets pass content:

```typst
#block(inset: 1em)[Visible content]
```

Use content blocks for slide text, not strings.

## Control Flow

```typst
#if note != none [#note]

#for item in bullets [
  - #item
]
```

## LLM Failure Points

- Do not mix `body: [text]` and trailing `[text]` unless the function supports it.
- Keep argument names consistent across components.
- Avoid new layouts in `content.typ`; call the predefined components.
