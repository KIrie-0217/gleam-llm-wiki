---
title: Version History
type: reference
sources:
  - raw/website/posts/hello-gleam.djot
  - raw/website/posts/gleam-v0.3-released.djot
  - raw/website/posts/gleam-v0.4-released.djot
  - raw/website/posts/gleam-v0.5-released.djot
  - raw/website/posts/gleam-v0.6-released.djot
  - raw/website/posts/gleam-v0.7-released.djot
  - raw/website/posts/gleam-v0.8-released.djot
  - raw/website/posts/gleam-v0.9-released.djot
  - raw/website/posts/gleam-v0.10-released.djot
  - raw/website/posts/gleam-v0.11-released.djot
  - raw/website/posts/gleam-v0.12-and-gleam-otp-v0.1-released.djot
  - raw/website/posts/gleam-v0.13-released.djot
  - raw/website/posts/gleam-v0.14-released.djot
  - raw/website/posts/gleam-v0.15-released.djot
  - raw/website/posts/v0.16-gleam-compiles-to-javascript.djot
  - raw/website/posts/gleam-v0.17-released.djot
  - raw/website/posts/gleam-v0.18-released.djot
  - raw/website/posts/gleam-v0.19-released.djot
  - raw/website/posts/gleam-v0.20-released.djot
  - raw/website/posts/v0.21-introducing-the-gleam-language-server.djot
  - raw/website/posts/gleam-v0.22-released.djot
  - raw/website/posts/gleam-v0.23-released.djot
  - raw/website/posts/gleam-v0.24-released.djot
  - raw/website/posts/v0.25-introducing-use-expressions.djot
  - raw/website/posts/v0.26-incremental-compilation-and-deno.djot
  - raw/website/posts/v0.27-hello-panic-goodbye-try.djot
  - raw/website/posts/v0.28-monorepos-fast-maps-and-more.djot
  - raw/website/posts/v0.29-gleam-gets-autocompletion.djot
  - raw/website/posts/v0.30-local-dependencies-and-enhanced-externals.djot
  - raw/website/posts/v0.31-keeping-dependencies-explicit.djot
  - raw/website/posts/v0.32-polishing-syntax-for-stability.djot
  - raw/website/posts/v0.33-exhaustive-gleam.djot
  - raw/website/posts/v0.34-multi-target-projects.djot
  - raw/website/posts/gleam-version-1.djot
  - raw/website/posts/gleam-v1.1.djot
  - raw/website/posts/fault-tolerant-gleam.djot
  - raw/website/posts/auto-imports-and-tolerant-expressions.djot
  - raw/website/posts/supercharged-labels.djot
  - raw/website/posts/convenient-code-actions.djot
  - raw/website/posts/context-aware-compilation.djot
  - raw/website/posts/improved-performance-and-publishing.djot
  - raw/website/posts/gleam-gets-rename-variable.djot
  - raw/website/posts/hello-echo-hello-git.djot
  - raw/website/posts/global-rename-and-find-references.djot
  - raw/website/posts/gleam-javascript-gets-30-percent-faster.djot
  - raw/website/posts/no-more-dependency-management-headaches.djot
  - raw/website/posts/formalising-external-apis.djot
  - raw/website/posts/the-happy-holidays-2025-release.djot
  - raw/website/posts/upgrading-hex-security.djot
  - raw/website/posts/javascript-source-maps.djot
related:
  - "[[breaking-changes]]"
  - "[[javascript-target]]"
  - "[[build-tool]]"
  - "[[language-server]]"
  - "[[custom-types]]"
  - "[[pattern-matching]]"
  - "[[use-expressions]]"
  - "[[externals]]"
  - "[[ffi-guide]]"
confidence: high
gleam_version: "1.16"
source_count: 50
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Version History

A timeline of every Gleam release from v0.1 to v1.16. For breaking changes with migration instructions, see [[breaking-changes]]. No breaking changes have occurred since v1.0 (semantic versioning commitment).

## v0.1 — Hello Gleam (~April 2019)

Initial release. Gleam compiles to Erlang and runs on the BEAM VM. Features type inference, generics, algebraic data types (`enum` keyword), pattern matching via `case`, and interop with Erlang/Elixir.

## v0.3 (~October 2019)

Module namespaces via directory structure, module aliasing (`import x as y`), type annotations on functions, `gleam new` command, precompiled binaries.

## v0.4 (~October 2019)

**Breaking.** Maps and tuples removed, replaced with `struct`. Comparison operators restricted to `Int` (new `>.` `<.` etc. for `Float`). Module access changed from `:` to `.`.

## v0.5 (~November 2019)

**Breaking.** `enum`/`case` adopt brace syntax. Labelled arguments, multi-subject `case`, unqualified imports added.

## v0.6 (December 2019)

**Breaking.** `struct` and `enum` unified into `type` keyword. `struct(a, b)` renamed to `tuple(a, b)`.

## v0.7 (~February 2020)

Alternative patterns (`|`), clause guards, named sub-patterns (`as`), type aliases. Windows support.

## v0.8 (~April 2020)

**Breaking.** List cons syntax changed from `[x | xs]` to `[x, ..xs]`. Pipe operator auto-inserts as first argument ("fancy pipes"). Record field accessors, spread in patterns, `assert`, `todo`.

## v0.9 (~June 2020)

`try` keyword for `Result` error handling. Opaque types. `gleam format` code formatter. Standard library gains `Iterator`, `Set`, `Queue`, `Option`.

## v0.10 (~July 2020)

Module constants (`const`). Bit string syntax for binary data. `BitString` and `UtfCodepoint` in prelude.

## v0.11 (~2020)

Record update syntax (`Pokemon(..pokemon, level: new_level)`). Binary/octal/hex literals, underscores in numbers, type holes.

## v0.12 (October 2020)

Arbitrary function ordering (mutual recursion). **Gleam OTP v0.1**: typed actors, channels, supervisors.

## v0.13 (~early 2021)

**Breaking.** Division by zero now returns `0` instead of throwing. Major parser rewrite (1.8x faster). Improved error messages.

## v0.14 (~2021)

Automatic Erlang typespec generation (enables Dialyzer). Erlang escript support. Official Docker images.

## v0.15 (~mid 2021)

**Breaking.** Tuple syntax changed from `tuple(1, 2)` to `#(1, 2)`. Importable prelude module. Assignments are expressions.

## v0.16 (~mid-late 2021)

**JavaScript compilation backend** introduced. Gleam can now compile to human-readable JS. See [[javascript-target]].

## v0.17 (September 2021)

JS codegen redesigned: custom types use JS classes. Cross-platform stdlib. `gleam_erlang` and `gleam_javascript` packages split out. Conditional compilation (`if erlang { }` / `if javascript { }`).

## v0.18 (~December 2021)

**Gleam build tool** built into the `gleam` binary. `gleam run`, `gleam test`, `gleam add`, `gleam.toml`. See [[build-tool]].

## v0.19 (January 2022)

JS target support in build tool. `gleam/dynamic` decoder API redesigned. Erlang package precompilation. `gleam_json` library.

## v0.20 (February 2022)

Basic exhaustiveness checking for custom types. Compiler compiles to WASM (browser playground).

## v0.21 (April 2022)

**Language server** (LSP) introduced: inline errors, formatting, hover types, go-to definition. Boolean negation `!`. See [[language-server]].

## v0.22 (June 2022)

TypeScript declaration file generation. Multi-variant record accessors. `gleam export erlang-shipment` for deployment.

## v0.23 (~2022)

Elixir dependency support. `gleam update` command. Searchable HexDocs. Constants can reference functions.

## v0.24 (October 2022)

In-project Elixir compilation. `<>` string concatenation operator and string prefix pattern matching.

## v0.25 (~November 2022)

**`use` expressions** introduced — syntactic sugar replacing `try` and callback nesting. See [[use-expressions]].

## v0.26 (~2023)

Incremental compilation (130x faster rebuilds). Deno runtime support.

## v0.27 (~2023)

**Breaking.** `assert` → `let assert`, `try` → `use` (deprecated). `panic` keyword introduced. `gleam fix` command.

## v0.28 (~2023)

**Breaking.** Deprecated `assert`/`try` syntax removed. Semicolons become syntax errors. LSP monorepo support, real-time analysis. Unary negation `-x`.

## v0.29 (~2023)

LSP autocompletion. `result.try` function in stdlib.

## v0.30 (~2023)

**Breaking.** FFI syntax redesigned: `external fn` → `@external` attribute. `todo`/`panic` messages use `as` keyword. Local dependencies. See [[externals]].

## v0.31 (~2023)

`@deprecated("message")` attribute. Record access in guards. Transitive import warnings. Wisp web framework announced.

## v0.32 (~2023)

**Breaking.** Type imports require `type` keyword (`import mod.{type MyType}`). `BitString` → `BitArray`. `gleam fix` auto-migrates.

## v0.33 (~2024)

**Breaking.** Reserved keywords added (`auto`, `delegate`, `derive`, `else`, `implement`, `macro`, `test`). Complete exhaustiveness checking. Old deprecated syntax removed. Unicode escapes `\u{...}`.

## v0.34 (~2024)

Multi-target projects (per-expression target tracking). LSP shows HexDocs links. Static linking on Windows.

## v1.0 (March 2024)

**First stable release.** Semantic versioning commitment — no breaking changes going forward (except security/soundness). Covers language, compiler, build tool, package manager, formatter, LSP, and WASM API.

## v1.1 (April 2024)

`@internal` attribute. Bun runtime support. Formatter auto-sorts imports. LSP: autocomplete imports, global goto definition. Dead code elimination improvements.

## v1.2 — Fault Tolerant Gleam (May 2024)

Fault tolerant compilation — compiler continues past errors, returning all at once. LSP import improvements (autocomplete, hover, go-to-definition on imports). Single-line pipe formatting. Improved `use` expression error messages. `let assert` exhaustiveness warnings. Unreachable code detection after `panic`. `gleam hex revert` command. Erlang module collision prevention.

## v1.3 — Auto-imports and Tolerant Expressions (July 2024)

LSP auto-imports from any module in project/dependencies. Expression-level fault tolerance. `gleam add` accepts version specifiers. Arithmetic in case clause guards. `/* @__PURE__ */` annotations for JS bundler dead-code elimination. Deprecation of comma-less list spread `[a..b]` in favour of `[a, ..b]`.

## v1.4 — Supercharged Labels (August 2024)

Label shorthand syntax: `date(year:, month:, day:)` when variable name matches label. LSP signature help. Dot-completion for record fields. `<>` string concatenation in constants. More JS bit array support (endianness, signed/unsigned, floats, utf8). LSP document symbols. Assert-to-case code action.

## v1.5 — Convenient Code Actions (September 2024)

Context-aware exhaustiveness errors with LSP code action to add missing patterns. `--no-print-progress` flag. Gleam version requirement detection in `gleam.toml` (auto-fix via `gleam fix`). Bit array string literals default to `utf8`. JS bit array byte-alignment errors at compile-time. LSP: local variable autocompletion.

## v1.6 — Context Aware Compilation (November 2024)

Context-aware type errors and LSP hover using programmer's import style. Erlang compilation daemon for faster builds. Custom type variant inference (narrower exhaustiveness, variant-specific field access). `gleam update` accepts specific package names. Optimised JS bit arrays (2–40x faster). Unsafe integer warnings on JS. LSP qualify/unqualify code actions.

## v1.7 — Improved Performance and Publishing (January 2025)

Faster record updates via monomorphisation. LSP: generate dynamic decoder. More secure Hex credential handling. Variant deprecation with `@deprecated`. Custom messages for `let assert` via `as`. JS bit array compile-time evaluation. LSP: sugar/desugar `use`, extract variable, expand function capture.

## v1.8 — Gleam Gets "Rename Variable" (February 2025)

LSP rename for local variables and function arguments. Erlang OTP27 `-doc` attribute integration. LSP: generate function from usage, pattern match on variable. `gleam deps tree` command. Result wrapping hints in type mismatch errors.

## v1.9 — Hello Echo! Hello Git! (March 2025)

**`echo` keyword** for debug printing with file path and line number; works in pipelines; build tool prevents publishing code with `echo`. **Git dependencies** in `gleam.toml`. Non-byte-aligned bit arrays on JS. LSP: go-to type definition, convert to/from pipeline, generate JSON encoder, inline variable. See [[externals]].

## v1.10 — Global Rename and Find References (April 2025)

Project-wide call reference graph — "find references" and rename across all modules. Improved exhaustiveness for string patterns. Better operator error messages with LSP quick-fix. JS bit array `unit` option and 16-bit floats. `gleam export package-information` command. Container images include SBoM and SLSA Provenance.

## v1.11 — Gleam JavaScript Gets 30% Faster (June 2025)

~30% faster JS via decision tree pattern matching compilation. **`assert` syntax** for testing with detailed panic info. **`gleam dev` command** and `dev/` source directory. Unused pure function return warning. JS bit array UTF-16/UTF-32 support. Windows ARM64 builds.

## v1.12 — No More Dependency Management Headaches (August 2025)

Improved dependency conflict error messages. Major update notifications. `echo` with custom messages (`echo expr as "label"`). JSDoc in JS output. Redundant comparison warnings. Erlang local function inlining. CommonJS module support (`.cjs`). More flexible list formatting.

## v1.13 — Formalising External APIs (October 2025)

**Formal JavaScript external API** for Gleam data types: `Type$Variant()`, `Type$isVariant()`, `Type$field()` functions. Replaces internal representations. Improved bit array exhaustiveness with interference-based pruning. Unused recursive argument detection. Redundant pattern alias warning (`_ as x` → `x`). See [[ffi-guide]].

## v1.14 — The Happy Holidays 2025 Release (December 2025)

`@external` annotation for external types (Erlang/TypeScript type definitions). Record update syntax in constants. `gleam deps outdated` command. Redundant module warnings. LSP type-directed autocompletion. LSP merge case branches code action.

## v1.15 — Upgrading Hex Security (March 2026)

**Hex OAuth2 authentication** — replaces username/password; MFA for write operations; short-lived tokens. String concatenation `<>` in case guards. LSP support for rename/hover/references in guards. Package quality publish checks (README required). Config key normalisation (`dev-dependencies` → `dev_dependencies`).

## v1.16 — JavaScript Source Maps (April 2026)

**JavaScript source maps** via `javascript.source_maps = true` in `gleam.toml`. Package-level fault tolerance (compilation continues past failed modules). Faster string pattern matching on JS (~30% for single-char prefixes). Constant list prepending. Confusable unicode character detection. Support for `.mts`, `.cts`, `.jsx`, `.tsx` extensions.

## Syntax Evolution Summary

| Era | Types | Module access | List cons | Pipe | Error handling |
|-----|-------|--------------|-----------|------|----------------|
| v0.1–v0.3 | `enum` | `:` | — | — | — |
| v0.4–v0.5 | `struct`+`enum` | `.` | `[x \| xs]` | basic | — |
| v0.6–v0.7 | `type` | `.` | `[x \| xs]` | basic | — |
| v0.8 | `type` | `.` | `[x, ..xs]` | fancy | `assert` |
| v0.9–v0.14 | `type` | `.` | `[x, ..xs]` | fancy | `try` |
| v0.15 | `type` | `.` | `[x, ..xs]` | fancy | `try`, `#()` tuples |
| v0.16–v0.24 | `type` | `.` | `[x, ..xs]` | fancy | `try` |
| v0.25–v0.26 | `type` | `.` | `[x, ..xs]` | fancy | `use` + `try` (both valid) |
| v0.27–v0.29 | `type` | `.` | `[x, ..xs]` | fancy | `use`, `let assert`, `panic` (try deprecated in v0.27, removed in v0.28) |
| v0.30+ | `type` | `.` | `[x, ..xs]` | fancy | `use`, `let assert`, `panic`, `@external` |
| v1.0+ | stable | stable | stable | stable | stable |
