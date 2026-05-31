# Touying Pauses

Pauses create incremental PDF subslides.

## Basic Use

```typst
First point
#pause
Second point
```

Use pauses for a reveal that changes audience understanding. Do not pause every bullet by default.

## Constraints

- More pauses mean more PDF pages.
- Complex layout plus pauses can be harder to debug.
- Avoid pauses inside dense tables or nested components.
- Review final PDF page count after adding pauses.

## Local Rule

For executive slides, use at most one pause per slide unless explicitly requested.
