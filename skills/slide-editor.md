# Slide Editor Skill

Use this skill to revise an existing deck.

1. Read the current `slides/content.typ`.
2. Keep the existing scaffold structure.
3. Do not edit `slides/theme.typ`, `slides/config.typ`, or `slides/components.typ` unless explicitly instructed.
4. Remove redundant wording.
5. Replace abstract words with concrete outcomes.
6. Select the slide mode from the current deck or user request. If omitted, preserve the current mode or use `presentation`.
7. In `presentation`, reduce text volume before adding new text and keep bullets to 3 or fewer.
8. In `dense-handout`, keep one topic per slide, but allow 3-6 organized blocks, compact tables, KPI cards, process diagrams, comparisons, and notes.
9. In `dense-handout`, prefer `dense-*` components over raw grids in `slides/content.typ`.
10. Slide order may change when it improves the narrative.
11. Preserve valid Typst syntax.
12. Return the full updated `slides/content.typ` content when asked for the result.
