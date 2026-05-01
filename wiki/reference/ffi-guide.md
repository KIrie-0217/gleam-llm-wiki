---
title: FFI Guide
type: reference
sources:
  - raw/website/documentation/externals-guide.djot
related:
  - "[[externals]]"
  - "[[coding-patterns]]"
  - "[[anti-patterns]]"
  - "[[gleam-toml]]"
  - "[[javascript-target]]"
confidence: high
gleam_version: "1.16"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# FFI Guide

Comprehensive guide to Foreign Function Interface in Gleam. For basic syntax, see [[externals]].

## When to Use Externals

Use sparingly — externals bypass type checking, reduce LSP support, and may break cross-target compatibility. No performance cost for calling external functions vs Gleam functions.

## External Functions

```gleam
@external(erlang, "lists", "reverse")
pub fn reverse_list(list: List(element)) -> List(element)
```

## Multi-Target Externals

```gleam
@external(erlang, "lists", "reverse")
@external(javascript, "./project_ffi.mjs", "reverse_list")
pub fn reverse_list(list: List(element)) -> List(element)
```

## External Types

Custom types with no variants — only constructable via external functions:

```gleam
pub type ErlangReference

@external(erlang, "erlang", "make_ref")
pub fn make_reference() -> ErlangReference
```

## API Design

Don't mimic the external language's API. Design for Gleam's type system. Use specific external types instead of generic ones like `Pid` — see [[anti-patterns]].

## Gleam Data in Erlang

| Gleam | Erlang |
|-------|--------|
| `Bool` | atoms `true`/`false` |
| `Int` | integers |
| `Float` | floats |
| `String` | UTF-8 binaries (not charlists) |
| `Nil` | atom `nil` |
| `BitArray` | bitstrings |
| `List` | proper lists |
| `#(a, b)` | tuples `{A, B}` |
| `Result` | `{ok, V}` / `{error, V}` |
| Custom types | tagged tuples or atoms (PascalCase → snake_case) |
| `Dict` | maps |

## Elixir Externals

Use `Elixir.` prefix for module name. Target is still `erlang`:

```gleam
@external(erlang, "Elixir.Pokemon", "badge_count")
pub fn pokemon_badge_count() -> Int
```

Elixir macros cannot be called directly — wrap them in an Elixir module first.

## JavaScript Externals

Module is a relative path to `.mjs` file:

```gleam
@external(javascript, "./my_app/pokemon.mjs", "badge_count")
pub fn pokemon_badge_count() -> Int
```

## Gleam Data in JavaScript

Since v1.13, Gleam code compiled to JavaScript exposes a stable API for constructing Gleam data types from JS. See [[version-history]] for details.

| Gleam | JavaScript |
|-------|-----------|
| `Bool` | booleans |
| `Int` | whole numbers |
| `Float` | numbers (avoid infinity/NaN) |
| `String` | strings |
| `Nil` | `undefined` |
| `BitArray` | `BitArray$BitArray(Uint8Array)` |
| `List` | `List$Empty()` / `List$NonEmpty(elem, rest)` |
| `#(a, b)` | arrays (treat as immutable!) |
| `Result` | `Result$Ok(v)` / `Result$Error(v)` |
| Custom types | generated constructor functions |

Import Gleam prelude from `../gleam.mjs`; custom type functions from `./module.mjs`.
