# Gleam LLM Wiki

> An LLM-maintained knowledge base for the Gleam programming language.
> Gleam is a friendly, statically typed functional language that compiles to
> Erlang (BEAM) and JavaScript. No exceptions, no null, no mutation.
>
> This schema co-evolves with the wiki. Update it as patterns emerge from usage.

## Project Structure

- `raw/` — Immutable source documents. Never modify files here.
  - `raw/website/` — Clone of [gleam-lang/website](https://github.com/gleam-lang/website) (`.djot` format)
  - `raw/language-tour/` — Clone of [gleam-lang/language-tour](https://github.com/gleam-lang/language-tour)
- `wiki/` — LLM-generated and maintained markdown pages.
  - `wiki/index.md` — Master content catalog with quality scores. Update on every operation.
  - `wiki/log.md` — Append-only structured operation log.
  - `wiki/concepts/` — Language concepts (types, pattern matching, pipes, etc.)
  - `wiki/conventions/` — Coding conventions, patterns, and anti-patterns
  - `wiki/reference/` — CLI, gleam.toml, operators, FFI, deployment
- `scripts/` — Utility scripts (e.g., `update-raw.sh`)
- `AGENTS.md` — This file. Schema and operational instructions.

## Page Conventions

### Frontmatter (required)

```yaml
---
title: Page Title
type: concept | convention | reference | comparison
sources:
  - raw/website/documentation/externals-guide.djot
  - https://gleam.run/documentation/externals
related:
  - "[[pattern-matching]]"
  - "[[custom-types]]"
confidence: high | medium | low
gleam_version: "1.12"
source_count: 2
created: YYYY-MM-DD
updated: YYYY-MM-DD
last_verified: YYYY-MM-DD
---
```

**Confidence rules:**
- `high` — 2+ sources confirm, no contradictions, verified against current Gleam version
- `medium` — 1 source, or not yet verified against current version
- `low` — inferred by LLM without direct source, or potentially outdated

### Naming

- Filenames: kebab-case matching the concept (e.g., `pattern-matching.md`)
- Cross-references: use `[[wikilinks]]` for all internal links
- Source references: always link back to `raw/` file paths or official URLs

### Code Examples

- Always include runnable Gleam code examples
- Show both good and bad patterns when documenting conventions
- Use `gleam` as the language identifier in fenced code blocks
- Include type annotations in all examples (per Gleam convention)

## Workflows

### Ingest

When new raw sources are added or updated:

1. Read the source document(s) in `raw/`
2. Discuss key takeaways with the user
3. Create or update wiki pages in the appropriate subdirectory
4. Set frontmatter: `confidence`, `gleam_version`, `source_count`, dates
5. Add `[[wikilinks]]` to related pages; update those pages' `related:` fields
6. Update `wiki/index.md` — add/update entries in the score table
7. Append to `wiki/log.md` using the structured format below

### Query

When answering questions about Gleam:

1. Read `wiki/index.md` to identify relevant pages
2. Read those pages and synthesize an answer
3. Cite sources using `[[wikilinks]]` and raw file paths
4. If the answer is novel and valuable, offer to save it as a new wiki page

### Lint

Periodic health checks. Run when asked, or after a batch of ingests.

**Checklist:**

1. **Orphan check**: wiki pages with no incoming `[[wikilinks]]`
2. **Missing pages**: `[[wikilinks]]` that point to non-existent pages
3. **Stale sources**: wiki pages whose `raw/` source has been updated since `last_verified`
4. **Code check**: examples use deprecated syntax or violate conventions
5. **Contradiction check**: conflicting claims between pages
6. **Index sync**: all wiki pages listed in `index.md` with current scores
7. **Frontmatter check**: all pages have required fields
8. **Version check**: `gleam_version` in frontmatter vs current Gleam release

**After lint, update:**
- Fix what can be fixed automatically (broken links, missing index entries)
- Flag what needs human review
- Append lint results to `wiki/log.md`
- Update `confidence` scores in affected pages

## Log Format

`wiki/log.md` is append-only. Each entry uses this format for grep-ability:

```markdown
## [YYYY-MM-DD] <action> | <title>

- **operator**: <who triggered this>
- **action**: ingest | lint | query-filed | update | supersede
- **sources**: <raw/ paths or URLs processed>
- **pages_created**: <list of new pages>
- **pages_updated**: <list of updated pages>
- **issues_found**: <any problems detected>
- **notes**: <free-form observations>
```

## Index Format

`wiki/index.md` contains a score table per category:

```markdown
# Gleam LLM Wiki — Index

## Concepts

| Page | Confidence | Sources | Gleam Ver. | Verified | Links In |
|------|-----------|---------|------------|----------|----------|
| [[pattern-matching]] | high | 3 | 1.12 | 2026-04-28 | 8 |
| [[custom-types]] | high | 2 | 1.12 | 2026-04-28 | 6 |
| [[bit-arrays]] | medium | 1 | 1.12 | 2026-04-28 | 2 |

## Conventions
...

## Reference
...
```

## Gleam-Specific Rules

These rules MUST be followed when generating or reviewing Gleam code.

### Language Fundamentals

- NO exceptions, NO null, NO mutation, NO implicit conversions
- All data structures are immutable
- Division by zero returns zero (not an error)
- Int and Float operators are separate: `+` vs `+.`, `>` vs `>.`
- String concatenation uses `<>`
- Pipe operator `|>` passes result as first argument
- `echo` for debug printing (any type); `io.println` for strings only
- No `return` keyword — last expression is the return value
- Blocks `{ }` for grouping (not parentheses)

### Conventions (from official guide)

- Always use qualified imports for functions: `list.map()` not `map()`
- Types and constructors MAY be imported unqualified
- Annotate all public function arguments and return types
- Use `Result` for fallible functions, never `Option` or `panic`
- Module names are singular: `app/user` not `app/users`
- Treat acronyms as single words: `Json` not `JSON`
- Conversion functions: `x_to_y` pattern (e.g., `json_to_string`)
- Failible functions: use domain-specific names, `try_` prefix as fallback
- Use core libraries: `gleam_stdlib`, `gleam_time`, `gleam_http`, `gleam_erlang`, `gleam_otp`, `gleam_javascript`
- Tool config in `gleam.toml` under `[tools.<name>]`, not separate files
- Source directories: `src/` (library), `test/` (tests), `dev/` (dev tools)

### Anti-Patterns (from official guide)

- NO abbreviations — write names in full
- NO premature module splitting — prefer fewer, well-designed modules
- NO panicking in libraries — always return Result
- NO global namespace pollution — use package-namespaced directories
- NO namespace trespassing — don't place modules in other packages' dirs
- NO grouping by design pattern — group by business domain
- NO check-then-assert — use pattern matching or `result.try`
- NO `Dynamic` type for FFI — create specific external types
- NO catch-all `_` patterns when all variants should be explicit
- NO category theory abstractions — solve specific problems concretely

### Supersession

When Gleam releases a new version that changes behavior:

1. Update affected wiki pages with new information
2. Set `superseded_by:` in frontmatter of outdated claims if needed
3. Update `gleam_version` to the new version
4. Reset `last_verified` date
5. Log the update with action `supersede`
