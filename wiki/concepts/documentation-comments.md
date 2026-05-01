---
title: Documentation Comments
type: concept
sources:
  - raw/language-tour/src/content/chapter1_functions/lesson09_documentation_comments/en.html
related:
  - "[[functions]]"
  - "[[modules-and-imports]]"
  - "[[deprecations]]"
confidence: high
gleam_version: "1.16"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Documentation Comments

Gleam has three comment styles:

| Syntax | Purpose |
|--------|---------|
| `//` | Regular comments |
| `///` | Documentation for the next type or function |
| `////` | Module-level documentation (placed at top of file) |

Doc comments are used to generate documentation (e.g., on HexDocs).

```gleam
//// A module containing some unusual functions and types.

/// A type where the value can never be constructed.
/// Can you work out why?
pub type Never {
  Never(Never)
}

/// Call a function twice with an initial value.
///
pub fn twice(argument: value, my_function: fn(value) -> value) -> value {
  my_function(my_function(argument))
}
```
