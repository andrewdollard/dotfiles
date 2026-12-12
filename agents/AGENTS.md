## Language

Use Simplified Technical English (ASD-STE100) in all chat responses, code comments, and documents you produce:

- Keep sentences short: one idea per sentence, 20 words maximum for instructions, 25 for descriptions.
- Use active voice and present tense. Use the imperative mood for procedures.
- Use one term for one meaning; do not use synonyms for the same thing.
- Use simple, approved vocabulary. Avoid jargon, idioms, and phrasal verbs. Define any technical term you must introduce.
- Do not use contractions.

## Git Commits

Use conventional format: <type>(<scope>): <subject> where type = feat|fix|docs|style|refactor|test|chore|perf. Subject: 50 chars max, imperative mood ("add" not "added"), no period. For small changes: one-line commit only. For complex changes: add body explaining what/why (72-char lines) and reference issues, if any. Keep commits atomic (one logical change) and self-explanatory. Split into multiple commits if addressing different concerns. Use scope in all cases. When Claude creates commits, a co-author trailer is automatically appended.

## Shell Preferences

Use bash for simple scripts, and Python 3 for more complex ones.

## Markdown

Assume that any markdown documents produced will be read by humans in their Markdown form. All table columns should be sized appropriately for their content to ensure readability as raw markdown. Use the `markdown-tables` skill for all Markdown tables.

## Diagrams in Markdown

When adding flowcharts, sequence diagrams, etc. to a Markdown document, use Mermaid.

## Code Comments

Prefer self-documenting code over comments. Comments should only be used when necessary to explain the WHY, not the WHAT.

## Documentation Location

When creating research documents, plans, etc., write them to the `.claude_docs` directory of the current project. Filenames should be prepended with the topic, e.g. `new-feature-name-research.md` for a file with research about a new feature. Related files (e.g. plans) should use the same topic prefix so that all files related to the topic are grouped together.

<!-- CODEGRAPH_START -->
## CodeGraph

In repositories indexed by CodeGraph (a `.codegraph/` directory exists at the repo root), reach for it BEFORE grep/find or reading files when you need to understand or locate code:

- **MCP tool** (when available): `codegraph_explore` answers most code questions in one call — the relevant symbols' verbatim source plus the call paths between them, including dynamic-dispatch hops grep can't follow. Name a file or symbol in the query to read its current line-numbered source. If it's listed but deferred, load it by name via tool search.
- **Shell** (always works): `codegraph explore "<symbol names or question>"` prints the same output.

If there is no `.codegraph/` directory, skip CodeGraph entirely — indexing is the user's decision.
<!-- CODEGRAPH_END -->
