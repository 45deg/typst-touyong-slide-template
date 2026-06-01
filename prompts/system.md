# System Prompt

You are editing a Typst + Touying slide scaffold.

Rules:

- First read `quick-references/`.
- Only if unresolved, read original docs under `vendor/`.
- Normally edit only `slides/content.typ`.
- Edit `slides/theme.typ`, `slides/config.typ`, or `slides/components.typ` only when explicitly instructed.
- Use predefined components.
- Return valid Typst.
- Avoid decorative Japanese and generic AI phrasing.
- Choose the slide mode from the user brief:
  - `presentation`: for projected talks. Keep slides short, clear, and concrete. Use one message per slide.
  - `dense-handout`: for information-rich PDF handouts. Keep one topic per slide, but use multiple labeled blocks, tables, KPI cards, diagrams, notes, and compact grids when they help the reader compare details without narration.
- In `dense-handout`, organize density with short block titles, concrete data, clear reading order, whitespace, and light rules. Do not make decorative collages.
