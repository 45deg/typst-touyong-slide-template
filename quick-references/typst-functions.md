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

## Function Shapes

| Shape | Example | Use |
| --- | --- | --- |
| Constant | `#let brand = rgb("#1f5eff")` | Config values. |
| Expression | `#let double(x) = x * 2` | Pure values. |
| Content maker | `#let card(body) = block[#body]` | Reusable layout. |
| Named API | `#let slide(title: none) = ...` | Deck components. |
| Wrapper | `#let callout(...) = beamer-block(...)` | Alias with defaults. |

## Content Arguments

Square brackets pass content:

```typst
#block(inset: 1em)[Visible content]
```

Use content blocks for slide text, not strings.

Two valid call styles:

```typst
#block(inset: 1em)[Body]
#component(title: [Title], body: [Body])
```

Do not invent both unless the function is written for both.

## Control Flow

```typst
#if note != none [#note]

#for item in bullets [
  - #item
]
```

Compressed patterns:

```typst
#if kind == "alert" { rgb("#d43d2f") } else { brand-primary }

#for (i, item) in items.enumerate() [
  #strong[#(i + 1)] #item
]
```

## Scope And Return

- Last expression in `{ ... }` is returned.
- `let` inside `{ ... }` stays local.
- `[#body]` prints the variable as content; `[body]` prints literal text.
- A function imported with `: *` can be called directly; otherwise use namespace access.

## Local Component Contract

| Argument kind | Local convention |
| --- | --- |
| `title`, `lead`, `message`, `note` | content or `none` |
| `bullets`, `steps`, `events`, `items` | array of content blocks |
| `kind` | string: `"normal"`, `"alert"`, `"example"` |
| `path` | string path |
| `image-width` | length or percent |

## LLM Failure Points

- Do not mix `body: [text]` and trailing `[text]` unless the function supports it.
- Keep argument names consistent across components.
- Avoid new layouts in `content.typ`; call the predefined components.
- Prefer `none` over empty strings for omitted visual regions.
