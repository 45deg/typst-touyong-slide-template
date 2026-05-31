#import "@preview/touying:0.7.3": *
#import themes.simple: *
#import "config.typ": *

#let slide-title(title) = {
  text(size: 30pt, weight: "bold", fill: brand-ink)[#title]
  v(0.75em)
}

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
