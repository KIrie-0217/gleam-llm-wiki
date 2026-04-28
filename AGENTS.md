# Gleam LLM Wiki

> An LLM-maintained knowledge base for the Gleam programming language.
> Gleam is a friendly, statically typed functional language that compiles to
> Erlang (BEAM) and JavaScript. No exceptions, no null, no mutation.

## Project Structure

- `raw/` — Immutable source documents. Never modify files here.
  - `raw/website/` — Clone of [gleam-lang/website](https://github.com/gleam-lang/website) (`.djot` format)
  - `raw/language-tour/` — Clone of [gleam-lang/language-tour](https://github.com/gleam-lang/language-tour)
- `wiki/` — LLM-generated and maintained markdown pages.
  - `wiki/index.md` — Master content catalog with quality scores.
  - `wiki/log.md` — Append-only structured operation log.
  - `wiki/concepts/` — Language concepts (types, pattern matching, pipes, etc.)
  - `wiki/conventions/` — Coding conventions, patterns, and anti-patterns
  - `wiki/reference/` — CLI, gleam.toml, operators, FFI, deployment
- `MAINTAINER.md` — Ingest, lint, log format, and other operational details.

## How to Use This Wiki

1. Read `wiki/index.md` to find relevant pages
2. Read those pages and synthesize an answer
3. Cite sources using `[[wikilinks]]` and raw file paths
4. If the answer is novel and valuable, offer to save it as a new wiki page

For maintenance operations (ingest, lint, supersession), see `MAINTAINER.md`.
Lint must be delegated to the `wiki-linter` sub-agent — do not run lint checks directly.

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
