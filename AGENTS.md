# Agent Instructions

This repository is a Typst + Touying slide scaffold optimized for AI-assisted deck generation.

## Purpose

Generate reliable, Beamer-quality PDF slides while keeping the editable surface small. In normal deck-writing tasks, edit only `slides/content.typ`.

## Reference Order

Use this order when writing, editing, reviewing, or debugging slides:

1. `quick-references/`
2. `skills/`
3. Existing implementation under `slides/`
4. `vendor/touying/docs`
5. `vendor/typst/docs`

Do not read large upstream docs first. Start with the short local references and only consult upstream docs when local references are insufficient.

## Editable Files

Default editing target:

- `slides/content.typ`

Edit these only when explicitly requested or when the task truly requires it:

- `slides/config.typ`
- `slides/theme.typ`
- `slides/components.typ`
- `Makefile`
- `README.md`
- `quick-references/`
- `skills/`
- `prompts/`

Never edit files under `vendor/` for normal work.

## Deck Writing Rules

- Use predefined components from `slides/components.typ`.
- Keep one message per slide.
- Keep slide titles short.
- Use at most 3 bullets per slide.
- Prefer concrete Japanese over abstract business phrasing.
- Avoid decorative or generic AI phrasing.
- Store images in `assets/images/`.
- Store charts in `assets/charts/`.
- Optional local fonts and icons are fetched with `tools/assets.sh`, not Makefile targets.

## Scaffold Files

- `slides/main.typ`: entry point.
- `slides/config.typ`: deck metadata and brand colors.
- `slides/theme.typ`: Touying theme and font family.
- `slides/components.typ`: approved slide components.
- `slides/content.typ`: normal deck content.
- `briefs/input.md`: source brief for new decks.
- `dist/`: generated outputs.

## Optional Assets

Fetch local fonts or icons only when the deck needs them:

```bash
tools/assets.sh fonts
tools/assets.sh icons
```

The default font family is `biz-udpgothic`. Alternatives:

```bash
FONT_FAMILY=m-plus-1p tools/assets.sh fonts
FONT_FAMILY=noto-cjk tools/assets.sh fonts
```

For icons, fetch only the names used by the deck:

```bash
ICONS="check-circle target users" tools/assets.sh icons
```

## Build And Validation

Use repository commands:

```bash
make check
make build
```

`make check` verifies that `slides/content.typ` is non-empty and does not contain `#set page` or `#show:`, then compiles the PDF.

## Skills

Use the relevant skill before acting:

- `skills/deck-writer.md`: write a new deck.
- `skills/slide-editor.md`: revise an existing deck.
- `skills/visual-reviewer.md`: review rendered PDF or Typst source.
- `skills/typst-debugger.md`: fix compile errors.

## Troubleshooting

For Typst/Touying compile errors:

1. Read `quick-references/troubleshooting.md`.
2. Run `make check`.
3. Fix the first error only.
4. Re-run `make check`.
5. Consult `vendor/typst/docs` or `vendor/touying/docs` only if local references are insufficient.

Keep fixes minimal and avoid unrelated rewrites.
