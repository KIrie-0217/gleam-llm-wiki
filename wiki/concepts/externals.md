---
title: Externals
type: concept
sources:
  - raw/language-tour/src/content/chapter5_advanced_features/lesson06_externals/en.html
  - raw/language-tour/src/content/chapter5_advanced_features/lesson07_multi_target_externals/en.html
  - raw/language-tour/src/content/chapter5_advanced_features/lesson08_external_gleam_fallbacks/en.html
related:
  - "[[custom-types]]"
  - "[[functions]]"
  - "[[ffi-guide]]"
  - "[[javascript-target]]"
  - "[[breaking-changes]]"
  - "[[version-history]]"
confidence: high
gleam_version: "1.12"
source_count: 6
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Externals

Externals let Gleam use code written in other languages (Erlang, JavaScript).

## External Functions

Use `@external` to point to a foreign function:

```gleam
pub type DateTime

@external(javascript, "./my_package_ffi.mjs", "now")
pub fn now() -> DateTime
```

Type annotations are required but **not verified** by the compiler — inaccurate types can cause runtime crashes. Use externals sparingly.

## Multi-Target Externals

Stack multiple `@external` attributes for both targets:

```gleam
pub type DateTime

@external(erlang, "calendar", "local_time")
@external(javascript, "./my_package_ffi.mjs", "now")
pub fn now() -> DateTime
```

If no implementation exists for the current target, the compiler returns an error.

## External Types

Custom types with no variants — Gleam only knows they exist, not their shape:

```gleam
pub type DateTime
```

They can only be constructed and manipulated via external functions.

## Gleam Fallbacks

A function can have both a Gleam body and `@external` attributes. The external is used when available; otherwise the Gleam fallback runs:

```gleam
@external(erlang, "lists", "reverse")
pub fn reverse_list(items: List(e)) -> List(e) {
  tail_recursive_reverse(items, [])
}

fn tail_recursive_reverse(items: List(e), reversed: List(e)) -> List(e) {
  case items {
    [] -> reversed
    [first, ..rest] -> tail_recursive_reverse(rest, [first, ..reversed])
  }
}
```

This is useful for platform-specific optimizations (e.g., Erlang's native `lists:reverse`).

For a comprehensive guide to FFI including data type mappings, see [[ffi-guide]].

## History

The external function syntax has evolved significantly:

- **v0.16**: `external fn` syntax introduced for JavaScript target (`external fn query_selector(String) -> Element = "" "document.querySelector"`)
- **v0.17**: Conditional compilation blocks (`if erlang { external fn ... }` / `if javascript { external fn ... }`) for cross-platform externals
- **v0.30**: **Breaking change** — `external fn` and conditional compilation replaced by `@external` attribute syntax. See [[breaking-changes]] for migration details.

The current `@external` attribute syntax supports Gleam fallback bodies and multi-target stacking, making it more flexible than the old approach.
