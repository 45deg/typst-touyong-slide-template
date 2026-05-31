#import "@preview/touying:0.7.3": *
#import themes.simple: *
#import "config.typ": *

#let slide-title(title) = {
  text(size: 30pt, weight: "bold", fill: brand-ink)[#title]
  v(0.75em)
}

#let beamer-block(title: none, body: none, kind: "normal") = {
  let accent = if kind == "alert" {
    rgb("#d43d2f")
  } else if kind == "example" {
    brand-accent
  } else {
    brand-primary
  }
  let fill = if kind == "alert" {
    rgb("#fff4f2")
  } else if kind == "example" {
    rgb("#f0fbf6")
  } else {
    brand-surface
  }

  block(
    fill: fill,
    stroke: 0.8pt + accent,
    inset: 1em,
    radius: 7pt,
    width: 100%,
  )[
    #if title != none [
      #text(size: 18pt, weight: "bold", fill: accent)[#title]
      #v(0.45em)
    ]
    #if body != none [
      #body
    ]
  ]
}

#let callout(title: none, body: none, kind: "normal") = beamer-block(
  title: title,
  body: body,
  kind: kind,
)

#let title-slide(
  title: deck-title,
  subtitle: deck-subtitle,
  author: deck-author,
  date: deck-date,
) = slide[
  #align(center + horizon)[
    #text(size: 42pt, weight: "bold", fill: brand-primary)[#title]
    #v(0.8em)
    #text(size: 24pt, fill: brand-muted)[#subtitle]
    #v(2em)
    #text(size: 18pt)[#author]
    #v(0.3em)
    #text(size: 16pt, fill: brand-muted)[#date]
  ]
]

#let section-slide(title: none, kicker: none) = slide[
  #align(center + horizon)[
    #if kicker != none [
      #text(size: 16pt, fill: brand-accent, weight: "bold")[#kicker]
      #v(0.7em)
    ]
    #text(size: 40pt, fill: brand-primary, weight: "bold")[#title]
  ]
]

#let message-slide(title: none, message: none, note: none) = slide[
  #slide-title(title)
  #v(1.2em)
  #text(size: 34pt, weight: "bold", fill: brand-primary)[#message]
  #if note != none [
    #v(1.5em)
    #text(size: 19pt, fill: brand-muted)[#note]
  ]
]

#let bullets-slide(title: none, bullets: (), lead: none) = slide[
  #slide-title(title)
  #if lead != none [
    #text(size: 20pt, fill: brand-muted)[#lead]
    #v(0.8em)
  ]
  #for item in bullets [
    - #item
  ]
]

#let two-column-slide(
  title: none,
  left-title: none,
  left: none,
  right-title: none,
  right: none,
) = slide(composer: (1fr, 1fr))[
  #slide-title(title)
  #if left-title != none [
    #text(weight: "bold", fill: brand-primary)[#left-title]
    #v(0.4em)
  ]
  #left
][
  #v(3.2em)
  #if right-title != none [
    #text(weight: "bold", fill: brand-primary)[#right-title]
    #v(0.4em)
  ]
  #right
]

#let quote-slide(title: none, quote: none, source: none) = slide[
  #slide-title(title)
  #v(1em)
  #block(
    fill: brand-surface,
    inset: 1em,
    radius: 6pt,
    width: 100%,
  )[
    #text(size: 28pt, weight: "bold")[#quote]
    #if source != none [
      #v(1em)
      #align(right)[#text(size: 17pt, fill: brand-muted)[#source]]
    ]
  ]
]

#let block-slide(title: none, block-title: none, body: none, kind: "normal") = slide[
  #slide-title(title)
  #v(0.8em)
  #beamer-block(title: block-title, body: body, kind: kind)
]

#let agenda-slide(title: [本日の流れ], items: (), lead: none) = slide[
  #slide-title(title)
  #if lead != none [
    #text(size: 19pt, fill: brand-muted)[#lead]
    #v(0.8em)
  ]
  #for item in items [
    #block(fill: brand-surface, inset: 0.75em, radius: 6pt, width: 100%)[
      #text(size: 21pt, weight: "bold", fill: brand-ink)[#item]
    ]
    #v(0.45em)
  ]
]

#let comparison-slide(
  title: none,
  left-title: none,
  left: none,
  right-title: none,
  right: none,
  left-kind: "normal",
  right-kind: "example",
) = slide(composer: (1fr, 1fr))[
  #slide-title(title)
  #beamer-block(title: left-title, body: left, kind: left-kind)
][
  #v(3.2em)
  #beamer-block(title: right-title, body: right, kind: right-kind)
]

#let process-slide(title: none, lead: none, steps: ()) = slide[
  #slide-title(title)
  #if lead != none [
    #text(size: 19pt, fill: brand-muted)[#lead]
    #v(0.9em)
  ]
  #for step in steps [
    #grid(columns: (2.2em, 1fr), gutter: 0.7em)[
      #align(center)[
        #block(fill: brand-primary, inset: 0.45em, radius: 99pt)[
          #text(fill: white, weight: "bold")[→]
        ]
      ]
    ][
      #block(fill: brand-surface, inset: 0.75em, radius: 6pt, width: 100%)[
        #step
      ]
    ]
    #v(0.45em)
  ]
]

#let timeline-slide(title: none, lead: none, events: ()) = slide[
  #slide-title(title)
  #if lead != none [
    #text(size: 19pt, fill: brand-muted)[#lead]
    #v(0.9em)
  ]
  #for event in events [
    #grid(columns: (1.2em, 1fr), gutter: 0.8em)[
      #text(size: 22pt, fill: brand-accent)[●]
    ][
      #block(fill: brand-surface, inset: 0.75em, radius: 6pt, width: 100%)[
        #event
      ]
    ]
    #v(0.45em)
  ]
]

#let metric-slide(title: none, metric: none, label: none, note: none) = slide[
  #slide-title(title)
  #align(center + horizon)[
    #text(size: 58pt, weight: "bold", fill: brand-primary)[#metric]
    #v(0.45em)
    #if label != none [
      #text(size: 24pt, weight: "bold", fill: brand-ink)[#label]
    ]
    #if note != none [
      #v(0.8em)
      #text(size: 18pt, fill: brand-muted)[#note]
    ]
  ]
]

#let image-slide(
  title: none,
  path: none,
  caption: none,
  image-width: 82%,
) = slide[
  #slide-title(title)
  #align(center)[
    #if path != none [
      #image(path, width: image-width)
    ]
    #if caption != none [
      #v(0.6em)
      #text(size: 15pt, fill: brand-muted)[#caption]
    ]
  ]
]

#let takeaway-slide(title: [結論], message: none, next: none) = slide[
  #align(center + horizon)[
    #text(size: 18pt, weight: "bold", fill: brand-accent)[#title]
    #v(0.8em)
    #text(size: 38pt, weight: "bold", fill: brand-primary)[#message]
    #if next != none [
      #v(1.2em)
      #beamer-block(title: [次にやること], body: next, kind: "example")
    ]
  ]
]
