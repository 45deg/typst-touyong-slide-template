#import "@preview/touying:0.7.3": *
#import themes.simple: *
#import "config.typ": *

#let deck-theme = simple-theme.with(
  aspect-ratio: "16-9",
  footer: deck-footer,
  primary: brand-primary,
)

#set text(
  font: ("Hiragino Sans", "Arial Unicode MS"),
  size: 21pt,
  fill: brand-ink,
  lang: "ja",
)

#set par(justify: false, leading: 0.72em)
#set heading(numbering: none)
