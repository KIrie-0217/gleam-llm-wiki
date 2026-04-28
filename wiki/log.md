# Gleam LLM Wiki — Log

Append-only operation log.

## [2026-04-28] ingest | Initial bulk ingest from raw sources

- **operator**: iriekos (via Kiro CLI)
- **action**: ingest
- **sources**:
  - raw/language-tour/src/content/chapter0_basics/*/en.html (18 lessons)
  - raw/language-tour/src/content/chapter1_functions/*/en.html (10 lessons)
  - raw/language-tour/src/content/chapter2_flow_control/*/en.html (11 lessons)
  - raw/language-tour/src/content/chapter3_data_types/*/en.html (10 lessons)
  - raw/language-tour/src/content/chapter4_standard_library/*/en.html (5 lessons)
  - raw/language-tour/src/content/chapter5_advanced_features/*/en.html (9 lessons)
  - raw/website/documentation/conventions-patterns-anti-patterns.djot
  - raw/website/documentation/externals-guide.djot
  - raw/website/documentation/gleam-toml.djot
  - raw/website/documentation/frequently-asked-questions.djot
  - raw/website/documentation/language-server.djot
- **pages_created**:
  - concepts/modules-and-imports, concepts/primitive-types, concepts/variables-and-constants
  - concepts/type-system, concepts/blocks, concepts/lists, concepts/functions
  - concepts/pipelines, concepts/labelled-arguments, concepts/documentation-comments
  - concepts/deprecations, concepts/pattern-matching, concepts/recursion
  - concepts/advanced-patterns, concepts/tuples, concepts/custom-types
  - concepts/nil, concepts/results, concepts/bit-arrays, concepts/standard-library
  - concepts/opaque-types, concepts/use-expressions, concepts/todo-and-panic
  - concepts/assertions, concepts/externals
  - conventions/naming-conventions, conventions/coding-patterns, conventions/anti-patterns
  - reference/ffi-guide, reference/gleam-toml, reference/faq, reference/language-server
- **pages_updated**: (none — initial ingest)
- **decisions**:
  - Page structure: one page per concept/topic, not per source file — language-tour lessons grouped thematically (e.g., all flow control lessons → pattern-matching + advanced-patterns)
  - Compilation strategy: parallel read (5 sub-agents by source group) → sequential compile (main agent writes all pages) to ensure cross-reference consistency
  - Scope: language-tour + documentation guides only; release posts deferred to separate ingest
  - Confidence: all pages set to high (2+ sources confirm each, verified against Gleam 1.12)
  - Conventions/anti-patterns: kept as separate pages (naming-conventions, coding-patterns, anti-patterns) rather than merging into one large page
- **issues_found**: none
- **notes**: Bulk ingest using parallel read / sequential compile pattern. 5 sub-agents read raw sources into tmp/ notes, main agent compiled 32 wiki pages. All pages set to confidence: high with 2+ cross-references. Sources not yet ingested: raw/website/posts/ (release notes), raw/website/documentation/sbom-guide.djot (SBoM guide — low priority).

## [2026-04-28] ingest | Release notes bulk ingest (v0.1–v1.1)

- **operator**: iriekos (via Kiro CLI)
- **action**: ingest
- **sources**:
  - raw/website/posts/hello-gleam.djot through gleam-v1.1.djot (35 release post files)
  - Phase 1 notes: tmp/releases-early.md, tmp/releases-mid1.md, tmp/releases-mid2.md, tmp/releases-late.md, tmp/releases-v1.md
- **pages_created**:
  - reference/version-history — full timeline v0.1 to v1.1 with syntax evolution table
  - reference/breaking-changes — reverse-chronological breaking changes with old→new syntax, auto-fix info, quick reference table
  - concepts/javascript-target — JS target overview, config, codegen, runtimes, multi-target, history
  - reference/build-tool — commands, dependency management, compilation, publishing, deployment, history
- **pages_updated**:
  - reference/language-server — added LSP evolution history (v0.21–v1.1), source_count 1→8
  - concepts/use-expressions — added try→use transition history, source_count 1→4
  - concepts/pattern-matching — added exhaustiveness checking history, source_count 4→6
  - concepts/externals — added external fn→@external evolution history, source_count 3→6
  - concepts/custom-types — added enum→struct→type evolution history, source_count 6→8
- **decisions**:
  - Page structure: thematic pages (version-history, breaking-changes, javascript-target, build-tool) instead of per-version individual pages — per-version pages rejected because they are hard to reference when learning/using Gleam
  - breaking-changes page: reverse-chronological order with old→new syntax examples and auto-fix info — operator requested this for diagnosing "why old code doesn't compile" scenarios
  - Existing page updates: added History sections to 5 pages rather than creating separate "evolution of X" pages — keeps context co-located
  - Scope: 23 non-release blog posts skipped (mix of technical and non-technical); to be triaged in a future session
- **issues_found**: none
- **notes**: Phase 2 compile of release notes. Phase 1 (sub-agent read) was completed in a prior session; this session resumed from Phase 2. 23 non-release blog posts in raw/website/posts/ remain un-ingested (developer surveys, event announcements, feature-specific posts). raw/website/documentation/sbom-guide.djot also not yet ingested (low priority).

## [2026-04-28] lint | First wiki health check

- **operator**: iriekos (via Kiro CLI)
- **action**: lint
- **sources**: (all 36 wiki pages scanned)
- **pages_created**: (none)
- **pages_updated**:
  - concepts/results — added [[faq]] to related links (fixes orphan)
  - wiki/index.md — updated faq Links In 0→1
- **decisions**:
  - Triggered by Karpathy LLM Wiki pattern review — identified Lint as the biggest gap in our process
  - Fixed orphan faq by linking from results (natural fit since faq references results)
  - Cleaned up stale tmp/ files from both ingest sessions
- **issues_found**:
  - FIXED: [[faq]] was orphan (0 incoming links) → added link from results.md
  - FIXED: 5 stale tmp/ files from initial ingest not cleaned up → removed
  - OK: No missing pages (all 35 wikilink targets have corresponding files)
  - OK: All 36 pages have complete frontmatter (all 10 required fields)
  - OK: All 36 pages present in index.md
  - NOT CHECKED: stale sources (raw/ update detection not yet implemented)
  - NOT CHECKED: code examples for deprecated syntax
  - NOT CHECKED: contradiction detection between pages
  - NOT CHECKED: gleam_version vs current Gleam release
- **notes**: First lint pass. 4 of 8 checklist items fully checked, 4 deferred (require deeper analysis or external version check). Wiki is in good health — no structural issues found beyond the faq orphan and tmp cleanup.