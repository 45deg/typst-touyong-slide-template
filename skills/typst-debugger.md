# Typst Debugger Skill

Use this skill for Typst or Touying compile errors.

1. Read `quick-references/troubleshooting.md`.
2. Run `make check` and capture the first error.
3. Inspect the smallest related block.
4. If unresolved, read the relevant file under `vendor/typst/docs` or `vendor/touying/docs`.
5. Make the smallest possible fix.
6. Do not change unrelated slides.
7. Explain the cause briefly.
8. Re-run `make check`.
