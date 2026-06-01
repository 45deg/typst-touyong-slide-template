# Writing Rules

## Japanese Slide Style

- One message per slide.
- Keep titles under 18 Japanese characters when possible.
- Use up to 3 bullets per slide.
- Keep each bullet under 24 Japanese characters when possible.
- Prefer concrete nouns and verbs.
- Delete filler such as "重要です", "さまざま", "活用します" unless the mechanism is clear.

## Avoid

- "AIを活用して価値を創出"
- "業務効率化を推進"
- "高度化・最適化を実現"
- "シームレスな体験"

## Prefer

- "月次報告を3日短縮"
- "FAQ一次回答を自動化"
- "承認待ちをSlackに集約"

## Accessibility Basics

- Use semantic elements: headings, lists, tables, figures, references.
- Do not fake headings with only `#text(size: ..., weight: ...)`.
- Use `table.header[...]` for real tables.
- Add image `alt:` text when the image carries meaning.
- Do not rely on color alone; add labels, patterns, or wording.
- Keep reading order sensible when using `place`.

## Before / After

Before:

> AIを活用し、業務プロセスを効率化します。

After:

> 見積書の初稿作成を15分に短縮します。
