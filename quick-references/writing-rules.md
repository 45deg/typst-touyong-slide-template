# Writing Rules

## Japanese Slide Style

- Use the mode requested in the brief: `presentation` or `dense-handout`.
- Default to `presentation` when the mode is omitted.

## Presentation Mode

- One message per slide.
- Keep titles under 18 Japanese characters when possible.
- Use up to 3 bullets per slide.
- Keep each bullet under 24 Japanese characters when possible.
- Prefer concrete nouns and verbs.
- Delete filler such as "重要です", "さまざま", "活用します" unless the mechanism is clear.

## Dense Handout Mode

Use this for information-rich PDF slides that readers inspect without live narration.

- Keep one topic per slide, but allow 3-6 organized blocks.
- Use compact tables, KPI cards, process blocks, comparisons, timelines, matrices, and notes.
- Give every block a short title so the reading order is obvious.
- Prefer numbers, dates, targets, and named owners over abstract claims.
- Keep each sentence short; remove filler before reducing font size.
- Use light rules, whitespace, and labels to separate sections.
- Do not create arbitrary layouts in `slides/content.typ`; use `dense-*` components.

Good dense-handout patterns:

| Pattern | Use |
| --- | --- |
| Report summary | Main result, trend, key points, next action. |
| Comparison table | Options, criteria, cost, timing, risks. |
| Process | Phases, owners, outputs, rough duration. |
| Timeline | Milestones, decisions, dependencies, notes. |
| KPI dashboard | Current value, delta, target, cause. |
| Case study | Context, action, result, customer quote. |
| Matrix | Priority, difficulty, portfolio, segment. |
| Detail table | Budget, schedule, issue list, assumptions. |
| Composite layout | Diagram plus points plus data highlights. |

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
