# Troubleshooting

Start here before opening official docs.

## Compile Errors

- Bracket mismatch: check the nearest `(`, `[`, and `{` before the reported line.
- Missing comma: named argument lists need commas between entries.
- Content vs string: slide text usually needs `[text]`, not `"text"`.
- Function argument error: verify names against `slides/components.typ`.
- Import error: paths are relative to the current Typst file.
- Package version error: confirm `@preview/touying:0.7.3` is available.
- Font warning: Typst will fall back if a listed font is unavailable.

## PDF Fails

Run:

```bash
make check
```

Then fix the first error only and rebuild.

## Minimal Change Rule

When debugging, change the smallest related block. Do not rewrite the theme, config, or components unless the error is definitely there.
