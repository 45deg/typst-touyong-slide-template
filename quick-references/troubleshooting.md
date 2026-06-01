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

## Error Decoder

| Symptom | First check | Usual fix |
| --- | --- | --- |
| `expected comma` | Previous argument line | Add trailing comma. |
| `unknown variable` | Import and spelling | Import from `components.typ` or fix name. |
| `unexpected argument` | Component signature | Match `slides/components.typ`. |
| `expected content` | Used string | Replace `"text"` with `[text]`. |
| Image missing | Relative path | From `slides/content.typ`, use `../assets/...`. |
| Chinese-style glyphs | Font fallback | Run `tools/assets.sh fonts` or add a Japanese font to `deck-fonts`. |
| Many duplicate pages | Pauses | Count `#pause`; each creates subslide. |
| Overflow creates extra pages | Touying breakable content | Use `config-common(breakable: false)` while debugging. |
| Raw page settings ignored | Touying resets `#set page` | Use `config-page(...)`. |
| `touying-get-config().x.y` fails | Config access returns content | Use string key: `touying-get-config("x.y")`. |

## Fast Isolation

1. Run `make check`.
2. Fix the first reported error only.
3. If line number points at a component call, compare against `slides/components.typ`.
4. If brackets are unclear, temporarily comment out the nearest whole slide.
5. For Touying page/overflow issues, compare with `vendor/touying/docs/en/tutorials/layout.md`.
6. Re-run `make check`.

## PDF Fails

Run:

```bash
make check
```

Then fix the first error only and rebuild.

## Minimal Change Rule

When debugging, change the smallest related block. Do not rewrite the theme, config, or components unless the error is definitely there.
