---
title: Breaking Changes
type: reference
sources:
  - raw/website/posts/gleam-v0.4-released.djot
  - raw/website/posts/gleam-v0.5-released.djot
  - raw/website/posts/gleam-v0.6-released.djot
  - raw/website/posts/gleam-v0.8-released.djot
  - raw/website/posts/gleam-v0.13-released.djot
  - raw/website/posts/gleam-v0.15-released.djot
  - raw/website/posts/gleam-v0.19-released.djot
  - raw/website/posts/v0.25-introducing-use-expressions.djot
  - raw/website/posts/v0.27-hello-panic-goodbye-try.djot
  - raw/website/posts/v0.28-monorepos-fast-maps-and-more.djot
  - raw/website/posts/v0.30-local-dependencies-and-enhanced-externals.djot
  - raw/website/posts/v0.32-polishing-syntax-for-stability.djot
  - raw/website/posts/v0.33-exhaustive-gleam.djot
related:
  - "[[version-history]]"
  - "[[custom-types]]"
  - "[[pattern-matching]]"
  - "[[use-expressions]]"
  - "[[externals]]"
  - "[[bit-arrays]]"
  - "[[pipelines]]"
  - "[[tuples]]"
confidence: high
gleam_version: "1.16"
source_count: 13
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Breaking Changes

A reverse-chronological list of every breaking change in Gleam. Use this page to diagnose why old code no longer compiles, or why online examples use unfamiliar syntax.

Since v1.0 (March 2024), Gleam follows semantic versioning — no further breaking changes except for security or soundness fixes.

> **Tip**: Many breaking changes can be auto-fixed. Look for the **Auto-fix** line in each entry.

---

## v0.33 — Reserved keywords, exhaustiveness, syntax removal

### New reserved keywords

The words `auto`, `delegate`, `derive`, `else`, `implement`, `macro`, and `test` are now reserved and cannot be used as identifiers.

```gleam
// Error: `test` is a reserved keyword
let test = "hello"

// Fix: rename the variable
let test_value = "hello"
```

### Complete exhaustiveness checking

Pattern matching is now fully exhaustive. Code that previously compiled with missing patterns will now produce errors.

```gleam
// Error if Direction has North, South, East, West but only two are matched:
case direction {
  North -> "up"
  South -> "down"
}
// Fix: add missing patterns or use a catch-all
```

### Deprecated syntax removed

Old `bit_string` pattern option, ambiguous type imports (without `type` keyword), and JS prelude `inspect` were removed. You must have migrated these in v0.32 before upgrading.

---

## v0.32 — Type imports require `type` keyword, BitString → BitArray

### Type imports

Importing types now requires the `type` keyword to disambiguate from value imports.

```gleam
// Old (error in v0.32+):
import gleam/option.{Option, Some, None}

// New:
import gleam/option.{type Option, Some, None}
```

**Auto-fix**: `gleam fix`

### BitString renamed to BitArray

The `BitString` type is now `BitArray`. The `bit_string` pattern option is now `bits`, and `binary` is now `bytes`.

```gleam
// Old:
let x: BitString = <<1, 2, 3>>
<<first, rest:bit_string>> = data

// New:
let x: BitArray = <<1, 2, 3>>
<<first, rest:bits>> = data
```

The `gleam/bit_string` stdlib module is replaced by `gleam/bit_array`.

**Auto-fix**: `gleam fix`

---

## v0.30 — `external fn` → `@external`, `todo`/`panic` message syntax

### External function syntax

The old `external fn` with conditional compilation blocks is replaced by the `@external` attribute.

```gleam
// Old (error in v0.30+):
if erlang {
  external fn native_halt(Int) -> Nil = "erlang" "halt"
}

// New:
@external(erlang, "erlang", "halt")
@external(javascript, "./my_module.mjs", "halt")
pub fn halt(code: Int) -> Nil
```

See [[externals]] for full details.

### `todo` and `panic` message syntax

Custom messages changed from function-call style to `as` keyword.

```gleam
// Old (error in v0.30+):
todo("finish this")
panic("unreachable")

// New:
todo as "finish this"
panic as "unreachable"
```

---

## v0.28 — Deprecated syntax removed, semicolons banned

### `assert` and `try` syntax removed

The old `assert` (without `let`) and `try` keywords were removed. They were deprecated in v0.27.

```gleam
// Error in v0.28+:
assert Ok(x) = get_value()
try y = compute()

// Fix (should have been done in v0.27):
let assert Ok(x) = get_value()
use y <- result.try(compute())
```

**Auto-fix**: Run `gleam fix` on v0.27 *before* upgrading to v0.28.

### Semicolons are syntax errors

Semicolons were previously treated as whitespace. They are now syntax errors.

### `let` restricted to functions and blocks

Nested `let` as sub-expressions is no longer allowed.

```gleam
// Error:
let x = let y = 1

// Fix:
let y = 1
let x = y
```

---

## v0.27 — `assert` → `let assert`, `try` → `use`

### `assert` deprecated

The bare `assert` keyword is replaced by `let assert` for clarity.

```gleam
// Deprecated (removed in v0.28):
assert Ok(value) = this_should_work()

// New:
let assert Ok(value) = this_should_work()
```

**Auto-fix**: `gleam format`

### `try` deprecated

`try` expressions are replaced by `use` expressions with `result.try` (or `result.then`).

```gleam
// Deprecated (removed in v0.28):
try user = authenticate(credentials)
try profile = fetch_profile(user)
render_welcome(user, profile)

// New:
use user <- result.try(authenticate(credentials))
use profile <- result.try(fetch_profile(user))
render_welcome(user, profile)
```

**Auto-fix**: `gleam fix`

See [[use-expressions]] for the full `use` syntax.

---

## v0.19 — Dynamic decoder API redesigned

### `gleam/dynamic` API

The old manual `try`-chain decoder style was replaced by composable `dynamic.decodeN` functions. `typed_list` was renamed to `list`. Errors now return all problems (not just the first) with a `path` field.

```gleam
// Old (v0.18):
fn book_decoder() -> Decoder(Book) {
  fn(data: Dynamic) {
    try title = field(data, "title")
    try title = string(title)
    try authors = field(data, "authors")
    try authors = typed_list(authors, string)
    Ok(Book(title, authors))
  }
}

// New (v0.19+):
fn book_decoder() -> Decoder(Book) {
  dynamic.decode2(
    Book,
    field("title", string),
    field("authors", list(of: string)),
  )
}
```

---

## v0.15 — Tuple syntax `tuple()` → `#()`

Tuple construction and type syntax changed.

```gleam
// Old (deprecated, later removed):
let pair = tuple(1, "hello")
fn swap(t: tuple(a, b)) -> tuple(b, a) { ... }

// New:
let pair = #(1, "hello")
fn swap(t: #(a, b)) -> #(b, a) { ... }
```

**Auto-fix**: `gleam format`

---

## v0.13 — Division by zero returns zero

Integer and float division by zero now returns `0` instead of throwing an Erlang exception. This follows the Pony/Lean/Coq approach and aligns with Gleam's no-exceptions philosophy.

```gleam
1337 / 0   // => 0
1.5 /. 0.0 // => 0.0
```

Code that relied on division-by-zero exceptions for control flow will silently get `0` instead.

---

## v0.8 — List cons syntax, fancy pipes

### List cons syntax

The list prepend/match syntax changed from `|` to `..`.

```gleam
// Old (auto-fixed by formatter):
[x | xs]
[1, 2 | rest]

// New:
[x, ..xs]
[1, 2, ..rest]
```

**Auto-fix**: `gleam format`

### Pipe operator behavior

The pipe `|>` now auto-inserts the left-hand value as the first argument. Previously required explicit `_` capture.

```gleam
// Old:
list |> list.map(_, double)

// New (v0.8+):
list |> list.map(double)
```

---

## v0.6 — `struct`/`enum` → `type`

The `struct` and `enum` keywords were unified into a single `type` keyword. Anonymous structs became `tuple()`.

```gleam
// Old:
struct Cat { name: String age: Int }
enum Pet { Cat(String) Dog(String) }
struct(1, "two")

// New:
type Cat { Cat(name: String, age: Int) }
type Pet { Cat(String) Dog(String) }
tuple(1, "two")
```

---

## v0.5 — Brace syntax for `enum`/`case`

`enum` and `case` adopted C-style brace syntax, removing the `|` variant separator.

```gleam
// Old:
pub enum Cardinal = | North | East | South | West
case x { | 1 -> "one" | 2 -> "two" }

// New:
pub enum Cardinal { North East South West }
case x { 1 -> "one" 2 -> "two" }
```

---

## v0.4 — Maps/tuples removed, module access `.`

### Maps and tuples removed

Row-typed maps and built-in tuples were removed. Named record types via `struct` replaced them.

### Module access operator

Module access changed from `:` to `.`.

```gleam
// Old:
list:reverse(my_list)

// New:
list.reverse(my_list)
```

### Comparison operators restricted

`>`, `>=`, `<`, `<=` now only work on `Int`. Use `>.`, `>=.`, `<.`, `<=.` for `Float`.

---

## Quick Reference

| Version | What changed | Old syntax | New syntax | Auto-fix |
|---------|-------------|-----------|-----------|----------|
| v0.4 | Module access | `mod:fn()` | `mod.fn()` | — |
| v0.5 | enum/case braces | `= \| A \| B` | `{ A B }` | — |
| v0.6 | Unified type keyword | `struct`/`enum` | `type` | — |
| v0.8 | List cons | `[x \| xs]` | `[x, ..xs]` | `gleam format` |
| v0.8 | Fancy pipes | `\|> f(_, x)` | `\|> f(x)` | — |
| v0.13 | Division by zero | throws | returns `0` | — |
| v0.15 | Tuple syntax | `tuple(a, b)` | `#(a, b)` | `gleam format` |
| v0.19 | Dynamic decoders | `try` chains | `dynamic.decodeN` | — |
| v0.27 | assert | `assert P = x` | `let assert P = x` | `gleam format` |
| v0.27 | try → use | `try x = f()` | `use x <- result.try(f())` | `gleam fix` |
| v0.28 | Semicolons | whitespace | syntax error | — |
| v0.30 | External functions | `external fn` | `@external(...)` | — |
| v0.30 | todo/panic message | `todo("msg")` | `todo as "msg"` | — |
| v0.32 | Type imports | `{MyType}` | `{type MyType}` | `gleam fix` |
| v0.32 | BitString | `BitString` | `BitArray` | `gleam fix` |
| v0.33 | Reserved keywords | usable as names | syntax error | — |
