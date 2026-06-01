# Deck Writer Skill

Use this skill to write a new deck.

1. Read `quick-references/writing-rules.md`, `quick-references/touying-basics.md`, and the relevant Typst reference.
2. Edit only `slides/content.typ`.
3. Use only predefined components from `slides/components.typ`.
4. Do not create arbitrary new layouts in `content.typ`.
5. Keep Japanese concise, concrete, and free of generic AI phrasing.
6. Select the slide mode from the brief. If omitted, use `presentation`.
7. In `presentation`, use one message per slide and at most 3 bullets per slide.
8. In `dense-handout`, keep one topic per slide, but allow 3-6 organized blocks, tables, KPI cards, process diagrams, comparisons, and notes.
9. In `dense-handout`, use the `dense-*` components instead of hand-built layout code.
10. Keep titles short.
11. Return valid Typst.
12. If quick references are insufficient, read `vendor/touying/docs` or `vendor/typst/docs` and cite the file checked in the work log.
