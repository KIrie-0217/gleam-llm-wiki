# Maintainer Guide

Operational details for maintaining the Gleam LLM Wiki. Read `AGENTS.md` first for project overview and Gleam-specific rules.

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

#### Bulk Ingest with Sub-agents

For bulk ingest, follow the **parallel read, sequential compile** pattern:

**Phase 1 — Parallel Read:** Split raw sources into independent groups.
Dispatch each group to a sub-agent that reads sources and produces
structured notes (summary, key concepts, code examples, cross-reference
candidates). Sub-agents write notes to a temporary staging area — they
do NOT write to `wiki/` directly.

**Phase 2 — Sequential Compile:** The main agent reads all notes from
Phase 1 and compiles them into wiki pages. This ensures cross-references
are consistent, pages are properly interlinked, and no duplicate or
conflicting pages are created.

**Phase 3 — Index & Log:** Update `wiki/index.md` score table and
append to `wiki/log.md`.

Key principles:
- Sub-agents must never write to `wiki/` — only the main agent compiles
- Each sub-agent group must be independent (no cross-group dependencies)
- Notes should include: source paths, extracted concepts, code examples,
  suggested page names, and cross-reference candidates

#### Sub-agent Configuration

**wiki-reader** — Reads raw sources and produces structured notes.
Agent config: `.kiro/agents/wiki-reader.json`
Staging area: `./tmp/`

**wiki-linter** — Runs full lint (Step 1 script + Step 2 semantic checks).
Agent config: `.kiro/agents/wiki-linter.json`
Output: `./tmp/lint-report.md`

#### Sub-agent Prompt Template

Each Phase 1 sub-agent receives the following input:

```
## Input
- Source group: <group name>
- Files to read: <list of glob patterns>

## Output
Write a single file to ./tmp/<group-name>.md with this structure:

### <suggested-page-name>
**Sources**: <raw/ file paths read>
**Key concepts**: <bullet points>
**Code examples**:
  ```gleam
  <code from source>
  ```
**External links**: <URLs found but not fetched>
**Cross-references**: <suggested [[wikilinks]] to other pages>
```

### Lint

Periodic health checks. Run when asked, or after a batch of ingests.

**Step 1 — Run `./scripts/wiki-lint.sh`** (deterministic, no LLM needed)

This script checks:
1. **Missing pages**: `[[wikilinks]]` that point to non-existent pages
2. **Orphan check**: wiki pages with no incoming `[[wikilinks]]`
3. **Frontmatter check**: all pages have required fields
4. **Index sync**: all wiki pages listed in `index.md` with current scores
5. **Stale tmp/ files**: leftover files from ingest phases

Same input always produces same output regardless of model or context.

**Step 2 — LLM sub-agent review** (judgment-based, run without prior conversation context)

6. **Stale sources**: wiki pages whose `raw/` source has been updated since `last_verified`
7. **Code check**: examples use deprecated syntax or violate conventions
8. **Contradiction check**: conflicting claims between pages
9. **Version check**: `gleam_version` in frontmatter vs current Gleam release

Run as a sub-agent without the current session's context to reduce bias.

**After lint, update:**
- Fix what can be fixed automatically (broken links, missing index entries)
- Flag what needs human review
- Append lint results to `wiki/log.md`
- Update `confidence` scores in affected pages

### Supersession

When Gleam releases a new version that changes behavior:

1. Update affected wiki pages with new information
2. Set `superseded_by:` in frontmatter of outdated claims if needed
3. Update `gleam_version` to the new version
4. Reset `last_verified` date
5. Log the update with action `supersede`

## Log Format

`wiki/log.md` is append-only. Each entry uses this format for grep-ability:

```markdown
## [YYYY-MM-DD] <action> | <title>

- **operator**: <who triggered this>
- **action**: ingest | lint | query-filed | update | supersede
- **sources**: <raw/ paths or URLs processed>
- **pages_created**: <list of new pages>
- **pages_updated**: <list of updated pages>
- **decisions**: <key choices made by the operator during this operation>
- **issues_found**: <any problems detected>
- **notes**: <free-form observations>
```

**decisions field guidelines:**
- Record operator choices that shaped the output (e.g., page structure, what to include/exclude, compilation strategy)
- Include rejected alternatives when relevant (e.g., "per-version pages → rejected in favor of thematic pages")
- This field preserves the *why* behind the wiki's structure for future sessions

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
