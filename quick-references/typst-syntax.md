# Typst Syntax Cheat Sheet

Source: compressed from `vendor/typst/docs/content/reference/language/{syntax,scripting,styling,context}.typ`. Use this when syntax is the question; use `typst-layout.md` or `touying-basics.md` when slide design is the question.

## 0. Mental Model

| Concept | Meaning | Example |
| --- | --- | --- |
| Markup mode | Default writing mode | `= Title`, `- item`, `*bold*` |
| Code mode | Values, functions, logic | `#let x = 1`, `#text(red)[A]` |
| Math mode | Formula syntax | `$x^2$`, `$ x &= 1 $` |
| Content | Rich visible document value | `[Hello *Typst*]` |
| String | Plain data value | `"../assets/a.png"` |
| Element function | Function that creates document content | `text`, `block`, `image`, `heading` |
| Set rule | Configure default properties | `#set text(size: 21pt)` |
| Show rule | Transform selected elements | `#show heading: set text(blue)` |

## 1. Mode Switching

| From | To | Syntax | Notes |
| --- | --- | --- | --- |
| Markup | Code | `#expr` | Hash starts one code expression. |
| Markup/code | Math | `$x^2$` | No spaces = inline math. |
| Markup/code | Display math | `$ x^2 $` | Spaces after first/before last `$`. |
| Code | Markup/content | `[Text #value]` | Produces a `content` value. |
| Code | Multi-statement code | `{ let x = 1; x + 2 }` | Produces joined output. |
| Code expression in text | Force end | `#name;続き` | `;` ends expression if parsing is ambiguous. |

Rule of thumb: after `#` enters code, additional `#` is not needed until you enter `[...]` content or `$...$` math.

## 2. Markup Syntax

| Need | Syntax | Function-ish idea |
| --- | --- | --- |
| Paragraph break | blank line | `parbreak` |
| Strong | `*strong*` | `strong[...]` |
| Emphasis | `_emph_` | `emph[...]` |
| Raw/code text | `` `print(1)` `` | `raw(...)` |
| Link | `https://typst.app/` | `link(...)` |
| Label | `<intro>` | `label` |
| Reference | `@intro` | `ref` |
| Heading | `= Heading` | `heading[...]` |
| Bullet | `- item` | `list[...]` |
| Numbered | `+ item` | `enum[...]` |
| Term list | `/ Term: description` | `terms[...]` |
| Line break | `\` | `linebreak` |
| Comment | `// line`, `/* block */` | ignored |
| Escape | `\#`, `\$`, `\[` | literal special char |
| Unicode escape | `\u{1f600}` | codepoint |

## 3. Code Literals

| Type | Syntax | Slide use |
| --- | --- | --- |
| none | `none` | Omitted optional component arg. |
| auto | `auto` | Let Typst choose. |
| bool | `true`, `false` | Flags. |
| int/float | `10`, `0xff`, `3.14`, `1e5` | Counts, scale. |
| length | `2pt`, `1em`, `3mm` | Text/layout sizes. |
| angle | `90deg`, `1rad` | Rotation. |
| fraction | `1fr`, `2fr` | Grid/composer shares. |
| ratio | `80%`, `100%` | Widths, relative sizes. |
| string | `"hello"` | Paths, raw values. |
| label | `<intro>` | Cross references. |
| content | `[*Hello*]` | Rich slide text. |
| array | `(1, 2, 3)` | Ordered values. |
| one-item array | `(x,)` | Comma matters. |
| dictionary | `(name: "A", n: 2)` | Named values. |

## 4. Blocks And Joining

| Block | Delimiters | Purpose | Returns |
| --- | --- | --- | --- |
| Code block | `{ ... }` | statements, local vars, logic | joined output of expressions |
| Content block | `[ ... ]` | markup as a value | content |
| Parenthesized | `( ... )` | grouping, arrays, calls | expression result |

```typst
#{
  let a = [from]
  let b = [*world*]
  [hello ]
  a + [ the ] + b
}
```

Inside `{...}`, separate statements with line breaks or `;`. `let` returns `none`, so it usually does not print.

## 5. Function Calls

| Form | Example | Meaning |
| --- | --- | --- |
| Positional args | `#rgb("#1f5eff")` | Values by position. |
| Named args | `#text(size: 20pt)[A]` | Values by parameter name. |
| Trailing content | `#block[A][B]` | Multiple content args. |
| Named content | `#component(body: [A])` | Common in this scaffold. |
| Spread array | `#min(..nums)` | Expands items as args. |
| Unnamed function | `it => block[#it]` | Lambda for `show`, `map`, etc. |
| Method call | `#"abc".len()` | Equivalent to type-scoped function. |
| Field access | `dict.name`, `emoji.face` | Dictionary/module/symbol/content field. |

Do not mix call styles unless the function supports it:

```typst
#block(inset: 1em)[Body]
#block(inset: 1em, body: [Body]) // wrong: block has trailing content
```

## 6. Let, Scope, Destructuring

```typst
#let name = "Typst"
#let add(x, y) = x + y
#let component(title: none, body: none) = [
  #text(weight: "bold")[#title]
  #body
]
```

| Pattern | Example | Notes |
| --- | --- | --- |
| File scope | `#let x = 1` | Visible after definition in file. |
| Block scope | `{ let x = 1; x }` | Local to block. |
| Reassign | `x = x + 1` | Existing binding only. |
| Discard | `let _ = arr.remove(0)` | Ignore side-effect return. |
| Array destructure | `let (x, y) = (1, 2)` | Shapes must match. |
| Rest destructure | `let (a, .., b) = items` | `..` once. |
| Dict destructure | `let (Homer: h) = books` | Rename field. |
| Function destructure | `((a, b)) => a + b` | Useful after `zip`. |

Identifiers may contain letters, numbers, `_`, and `-`; they must start with a letter or `_`. Kebab case is normal: `brand-primary`, `slide-title`.

## 7. Conditions And Loops

```typst
#if note != none [
  #note
] else [
  No note
]

#for item in items [
  - #item
]
```

| Construct | Shape | Notes |
| --- | --- | --- |
| if | `if cond [..] else {..}` | Body can be content or code. |
| else-if | `else if cond [..]` | Chain as needed. |
| for array | `for x in xs [..]` | Joins each iteration output. |
| for dict | `for (k, v) in dict [..]` | Direct key/value iteration. |
| for string | `for ch in "abc" [..]` | Iterates grapheme clusters. |
| while | `while cond {..}` | Prefer `for` when possible. |
| break/continue | `break`, `continue` | Loop control. |

## 8. Operators

Higher precedence binds first.

| Level | Operators | Meaning |
| --- | --- | --- |
| 7 | unary `-`, unary `+` | sign |
| 6 | `*`, `/` | multiply/divide |
| 5 | `+`, `-` | add/subtract or content join |
| 4 | `==`, `!=`, `<`, `<=`, `>`, `>=`, `in`, `not in` | comparisons |
| 3 | `not`, `and` | logical not/and |
| 2 | `or` | logical or |
| 1 | `=`, `+=`, `-=`, `*=`, `/=` | assignment |

Use `#(1 + 2)` in markup for binary expressions; `#1 + 2` will not mean the same thing in visible text.

## 9. Modules And Packages

| Need | Syntax | Result |
| --- | --- | --- |
| Include content | `#include "content.typ"` | Inserts evaluated content. |
| Import module | `#import "config.typ"` | Module available as `config`. |
| Rename module | `#import "config.typ" as cfg` | Module as `cfg`. |
| Import items | `#import "config.typ": deck-title, brand-primary` | Names in scope. |
| Import all | `#import "components.typ": *` | All exported `let`s in scope. |
| Package | `#import "@preview/touying:0.7.3": *` | Community package. |

Paths are relative to the current `.typ` file, not the project root.

## 10. Set And Show Rules

| Rule | Syntax | Scope |
| --- | --- | --- |
| Set | `#set text(size: 21pt)` | Until end of current block/file. |
| Scoped set | `#[ #set text(red) Red only ]` | Inside content block only. |
| Set-if | `set text(red) if critical` | Conditional styling in code. |
| Show-set | `#show heading: set text(blue)` | Style selected elements. |
| Transform show | `#show heading: it => block[#it.body]` | Rebuild selected element. |
| Show everything | `#show: template` | Transform rest of document. |
| Text selector | `#show "bad": "good"` | Replace literal text. |
| Regex selector | `#show regex("\\w+"): emph` | Pattern transform. |
| Field selector | `#show heading.where(level: 1): ...` | Match element fields. |
| Label selector | `#show <intro>: ...` | Match labeled element. |

Local scaffold rule: do not put `#set page` or `#show:` in `slides/content.typ`; they belong in theme/main files.

## 11. Context

Use `context` when code needs the style or location where content is placed.

| Need | Shape | Caution |
| --- | --- | --- |
| Read current style | `#context text.lang` | Result is contextual content. |
| Read counter here | `#context counter(heading).get()` | Needs location context. |
| Locate label | `#context locate(<back>).position()` | May require compiler iterations. |
| Current location | `#context here()` | Use inside context expression. |

Context values are opaque outside placement. Keep dependent logic inside the context block:

```typst
#context [
  #counter(heading).get()
]
```

If Typst warns that the document did not converge, inspect `context`, `state`, `locate`, and `query` usage first.

## 12. Math Mode

| Need | Syntax | Notes |
| --- | --- | --- |
| Inline | `$x^2$` | No inner edge spaces. |
| Display | `$ x^2 $` | Inner edge spaces. |
| Subscript | `$x_1$` | Bottom attachment. |
| Superscript | `$x^2$` | Top attachment. |
| Fraction | `$(a+b)/5$` | Slash builds fraction. |
| Line break | `$x \ y$` | Backslash. |
| Alignment | `$x &= 2 \ &= 3$` | Align at `&`. |
| Variable from code | `$#x$` | Code expression in math. |
| Symbol field | `$arrow.r.long$` | Dot access. |
| Text in math | `$a "is natural"$` | Quoted text. |
| Matrix rows | `$mat(1, 2; 3, 4)$` | `;` groups row arrays. |
| Math call with code | `$lim_x op("lim", limits: #true)_x$` | Hash for code values. |
| Escape | `$x\^2$` | Literal special char. |

## 13. Slide Scaffold Defaults

| What | Use in `slides/content.typ` |
| --- | --- |
| Titles/body | content blocks: `title: [結論]` |
| Optional missing | `none` or omit arg if default exists |
| Lists | arrays of content: `([A], [B], [C])` |
| Images | string path: `"../assets/images/a.png"` |
| Component kind | string: `"normal"`, `"alert"`, `"example"` |
| Columns | predefined component first; raw `slide(composer:)` only if needed |
| Styling | prefer existing `slides/components.typ`; avoid local `#set` unless scoped |

## 14. Fast Error Decoder

| Error smell | Likely cause | Fix |
| --- | --- | --- |
| `expected comma` | Missing comma in call/array/dict | Add trailing comma. |
| Prints `body` literally | Forgot `#` inside content | Use `#body`. |
| Binary expression prints oddly | Used `#1 + 2` | Use `#(1 + 2)`. |
| Component rejects arg | Wrong parameter name | Compare with `slides/components.typ`. |
| Text arg loses markup | Used string | Use `[content]`. |
| Path not found | Relative to wrong file | Recalculate from caller file. |
| Duplicate pages | Pauses | Count `#pause`; each creates subslide. |
| Style affects too much | Set/show scope too wide | Wrap in `#[ ... ]` or move to component. |
