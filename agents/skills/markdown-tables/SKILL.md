---
name: markdown-tables
description: Use when writing ANY Markdown table, to align columns and heading separators with even spacing so tables remain readable in raw (non-rendered) markdown. Trigger on creating or editing tables (| ... | syntax), including docs, reports, and runbooks.
---

# Markdown Table Formatting

Always format Markdown tables so that columns and the heading separator row are
**evenly aligned with padding spaces**. This makes tables human-readable in raw
markdown (e.g. when viewed in a plain editor or a terminal), not only after
rendering.

## Rules

1. **Pad every cell** with trailing spaces so the `|` pipe delimiters line up
   vertically across all rows in the table.
2. **Width of each column** = the longest cell in that column (including the
   header text).
3. **Separator row** uses dashes `-` filling the full column width, in the form
   `| --- | --- |` — i.e. `| ` + dashes + ` |` per column, matching the same
   column width used by the data/header rows.
4. Each cell is written as `| ` (pipe + single space) ... content ... ` ` (single
   trailing space) `|`. Trailing padding fills the space between the last content
   character and the closing pipe.
5. **Empty cells** render as spaces of the column width (so delimiters still align).
6. Keep a single space on each side of the content, even at the widest cell.

## Example (before → after)

Before (unaligned):

```
| Action | Command |
| --- | --- |
| Install deps | `npm install` |
| Build | `npm run build` |
```

After (aligned):

```
| Action       | Command         |
| ------------ | --------------- |
| Install deps | `npm install`   |
| Build        | `npm run build` |
```

Notice how the header separator (`---`) is padded to exactly the column width so
both `|` delimiters stay in a straight column.

## Notes

- Applies to tables in any Markdown file (`.md`) regardless of project.
- Don't change the *content* — only re-align padding.
- Preserve cell content and any inline code/links exactly; pad with spaces only.
- If a table uses a different separator style (e.g. `:---:` for alignment), keep
  that style but still pad to the full column width with the appropriate `-`
  and alignment colons in the correct positions.