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
- Square root: `$sqrt(x)$`.
- Vector/matrix: `$vec(1, 2)$`, `$mat(1, 2; 3, 4)$`.
- Text in math: `$a "is natural"$`.
- Code value in math: `$#x < 17$`.

## Multi-line Equations

Use line breaks with `\` and align around `&`.

```typst
$
  f(x) &= x^2 + 2x + 1 \
       &= (x + 1)^2
$
```

Multiple `&` alignment points alternate right and left alignment:

```typst
$
  x &= 9 && "given" \
  x &= 21 & "divide by 3"
$
```

## Math Calls

Inside math, calls like `frac(a, b)` are math calls, not normal code calls:

- Arguments stay in math mode.
- Use `#value` to pass a code value.
- `;` groups rows for 2D arguments such as `mat(...)`.
- Escape literal comma or semicolon with `\,` or `\;`.

## Slide Sizing

If math looks too large, wrap it:

```typst
#text(size: 18pt)[$ E = m c^2 $]
```

For accessibility-heavy documents, use `#math.equation(alt: "...", block: true, $ ... $)`.
