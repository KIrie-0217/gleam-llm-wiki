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
related:
  - "[[breaking-changes]]"
  - "[[javascript-target]]"
  - "[[build-tool]]"
  - "[[language-server]]"
  - "[[custom-types]]"
  - "[[pattern-matching]]"
  - "[[use-expressions]]"
  - "[[externals]]"
confidence: high
gleam_version: "1.1"
source_count: 35
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Version History

A timeline of every Gleam release from v0.1 to v1.1. For breaking changes with migration instructions, see [[breaking-changes]].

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
| v0.25–v0.26 | `type` | `.` | `[x, ..xs]` | fancy | `use` (try deprecated) |
| v0.27–v0.29 | `type` | `.` | `[x, ..xs]` | fancy | `use`, `let assert`, `panic` |
| v0.30+ | `type` | `.` | `[x, ..xs]` | fancy | `use`, `let assert`, `panic`, `@external` |
| v1.0+ | stable | stable | stable | stable | stable |
