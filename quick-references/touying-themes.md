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

## Local Policy

- Keep all theme choices in `slides/theme.typ`.
- Put brand colors in `slides/config.typ`.
- Put reusable layout functions in `slides/components.typ`.
- In normal deck writing, edit only `slides/content.typ`.
