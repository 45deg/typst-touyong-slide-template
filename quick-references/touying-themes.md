# Touying Themes

Do not edit Touying theme source under `vendor/`.

## Representative Themes

- `themes.simple`: minimal and robust. This scaffold uses it.
- `themes.metropolis`: Beamer-like style.
- `themes.university`: institution-oriented title metadata.
- `themes.aqua`, `themes.dewdrop`, `themes.stargazer`: more opinionated visual styles.

## Theme Setup

```typst
#import "@preview/touying:0.7.3": *
#import themes.simple: *

#show: simple-theme.with(
  aspect-ratio: "16-9",
  footer: [Footer],
)
```

For `themes.simple`, useful options include:

| Option | Meaning |
| --- | --- |
| `aspect-ratio` | `"16-9"` or `"4-3"`. |
| `header` | Header content or `self => ...`. |
| `header-right` | Right-side header content. |
| `footer` | Footer content or `self => ...`. |
| `footer-right` | Defaults to current/last slide counter. |
| `primary` | Theme primary color. |
| `subslide-preamble` | Code inserted before each subslide. |

## Scaffold Theme Map

| Setting | Location | Current pattern |
| --- | --- | --- |
| Theme package | `slides/theme.typ` | `themes.simple` |
| Aspect ratio | `slides/theme.typ` | `"16-9"` |
| Footer | `slides/config.typ` | `deck-footer` |
| Primary color | `slides/config.typ` | `brand-primary` |
| Fonts | `slides/theme.typ` | `deck-fonts` |
| Text language | `slides/main.typ` | `lang: "ja"` |

## Safe Customization

```typst
#let deck-theme = simple-theme.with(
  aspect-ratio: "16-9",
  footer: deck-footer,
  primary: brand-primary,
)
```

Change values, not theme internals. Keep brand tokens in `config.typ` and consume them from components.

For Touying page-level customization, prefer config functions:

```typst
#show: simple-theme.with(
  config-colors(primary: rgb("#d94f00")),
  config-page(footer: [Custom Footer]),
  config-common(breakable: false),
)
```

`config-colors(...)` is the theme-level color API. `config-common(breakable: false)` catches slide overflow. Add `clip: true` to visually clip overflowing content.

## Color Tokens

| Token | Use |
| --- | --- |
| `brand-primary` | Titles, metrics, main accents |
| `brand-accent` | Positive/example emphasis |
| `brand-ink` | Body text |
| `brand-muted` | Captions, notes, metadata |
| `brand-surface` | Blocks and soft backgrounds |

## Local Policy

- Keep all theme choices in `slides/theme.typ`.
- Put brand colors in `slides/config.typ`.
- Put reusable layout functions in `slides/components.typ`.
- In normal deck writing, edit only `slides/content.typ`.
