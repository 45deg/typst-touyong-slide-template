# Touying Pauses

Pauses create incremental PDF subslides. Source: `vendor/touying/docs/en/tutorials/dynamic/`.

## Basic Use

```typst
First point
#pause
Second point
```

Use pauses for a reveal that changes audience understanding. Do not pause every bullet by default.

`#pause` can be inline or on its own line.

## Meanwhile

Use `#meanwhile` to reveal parallel content on the same subslide sequence.

```typst
First
#pause
Second
#meanwhile
Third
#pause
Fourth
```

This produces two subslides: `First + Third`, then `Second + Fourth`.

## Dense Rules

| Use pause for | Avoid pause for |
| --- | --- |
| Before revealing answer | Every bullet |
| Before showing risk/cost | Tables |
| Step-by-step diagram | Appendix/reference slides |
| Live explanation beat | Pure decoration |

## In Components

Pauses work best between full content blocks:

```typst
#slide[
  #slide-title([結論])
  #beamer-block(title: [先に言うこと], body: [まず小さく試す])
  #pause
  #beamer-block(title: [理由], body: [失敗時の戻し先を残せる])
]
```

In component arguments, prefer separate components over placing `#pause` inside an array item.

## Complex Reveal

| Function | Space when hidden | Use |
| --- | --- | --- |
| `#only("2-")[...]` | No | Temporarily insert/remove. |
| `#uncover("2-")[...]` | Yes | Keep layout stable. |
| `#alternatives[A][B]` | Reserves max size | Swap variants. |

For callback-style animation, specify `repeat` manually:

```typst
#slide(repeat: 3, self => [
  #let (uncover, only, alternatives) = utils.methods(self)
  #uncover("2-")[Shown later]
])
```

## Constraints

- More pauses mean more PDF pages.
- Complex layout plus pauses can be harder to debug.
- Avoid pauses inside dense tables or nested components.
- Review final PDF page count after adding pauses.
- `only/uncover/alternatives` can need callback style in complex contexts.

## Local Rule

For executive slides, use at most one pause per slide unless explicitly requested.
