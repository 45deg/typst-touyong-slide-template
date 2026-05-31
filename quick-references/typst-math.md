# Typst Math

Use math only when it clarifies the slide.

## Basic Syntax

- Inline math: `$x + y$`.
- Display math:

```typst
$
  f(x) = x^2 + 2x + 1
$
```

## Common Forms

- Fraction: `$a / b$`.
- Subscript: `$x_i$`.
- Superscript: `$x^2$`.
- Grouping: `$(x + 1)^2$`.

## Multi-line Equations

Use line breaks with `\` and align around `&`.

```typst
$
  f(x) &= x^2 + 2x + 1 \
       &= (x + 1)^2
$
```

## Slide Sizing

If math looks too large, wrap it:

```typst
#text(size: 18pt)[$ E = m c^2 $]
```
