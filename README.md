# Gleam LLM Wiki

An LLM-maintained knowledge base for the [Gleam](https://gleam.run/) programming language, following the [LLM Wiki pattern](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f).

> **This is an unofficial community project, not affiliated with the Gleam core team.**

## What is this?

A structured, interlinked Markdown wiki compiled from Gleam's official documentation by LLMs. Instead of re-deriving knowledge from raw docs on every query, the wiki accumulates and compounds — cross-references are pre-built, conventions are extracted, and code examples are verified.

The `AGENTS.md` file is the schema. Point your LLM agent at this directory and it will know how to navigate and use the wiki.

## Structure

```
gleam-llm-wiki/
├── raw/                  # Immutable official sources
│   ├── website/          # gleam-lang/website (.djot docs)
│   └── language-tour/    # gleam-lang/language-tour
├── wiki/                 # LLM-compiled knowledge
│   ├── index.md          # Master catalog with quality scores
│   ├── log.md            # Operation audit trail
│   ├── concepts/         # Types, pattern matching, pipes, etc.
│   ├── conventions/      # Coding conventions and anti-patterns
│   └── reference/        # CLI, gleam.toml, operators, FFI
├── AGENTS.md             # Schema for LLM agents (entry point)
├── MAINTAINER.md         # Ingest, lint, and operational details
└── README.md
```

## How it works

1. **Raw sources** — Official Gleam documentation is cloned into `raw/`
2. **Ingest** — An LLM reads the sources and compiles structured wiki pages
3. **Query** — Agents read `wiki/index.md` to find relevant pages, then synthesize answers
4. **Lint** — Health checks detect contradictions, orphan pages, and outdated content

Every wiki page traces back to its source. Every change is logged. See `AGENTS.md` for the full schema.

## Updating

```bash
./scripts/update-raw.sh
```

Then ask your LLM agent to re-ingest changed sources.

## Sources

All wiki content is derived from official Gleam documentation, licensed under [Apache 2.0](https://github.com/gleam-lang/website/blob/main/LICENCE):

- [gleam.run](https://gleam.run/documentation/)
- [tour.gleam.run](https://tour.gleam.run/)
- [hexdocs.pm/gleam_stdlib](https://hexdocs.pm/gleam_stdlib/)

## License

Apache 2.0. See [LICENSE](LICENSE).

Wiki content is derived from Gleam's official documentation (© Louis Pilfold, Apache 2.0).
The Gleam name and logo are trademarks of their respective owners.
