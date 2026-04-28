---
title: Naming Conventions
type: convention
sources:
  - raw/website/documentation/conventions-patterns-anti-patterns.djot
related:
  - "[[coding-patterns]]"
  - "[[anti-patterns]]"
  - "[[modules-and-imports]]"
confidence: high
gleam_version: "1.12"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Naming Conventions

## Case Rules

| Item | Case | Example |
|------|------|---------|
| Variables, functions, constants | `snake_case` | `add_one`, `my_value` |
| Types, constructors | `PascalCase` | `Person`, `Ok` |
| Modules | `snake_case` | `gleam/string` |

## Module Names

Always **singular**: `app/user` not `app/users`. This applies to all path segments.

## Acronyms

Treat acronyms as single words:

```gleam
let json: Json = build_json()       // Good
let j_s_o_n: JSON = build_j_s_o_n() // Bad — ugly snake_case on BEAM
```

## Conversion Functions

Use the `x_to_y` pattern:

```gleam
pub fn json_to_string(data: Json) -> String  // Good
pub fn json_into_string(data: Json) -> String // Bad
```

If the module name matches the type, omit the type prefix:

```gleam
// In src/my_app/identifier.gleam
pub fn to_string(id: Identifier) -> String  // Good
pub fn identifier_to_string(id: Identifier) -> String  // Bad
```

Use specific format names when available: `date_to_rfc3339` not `date_to_string`. Use descriptive names over mechanical ones: `round` not `float_to_int`.

## Fallible Functions

Name for the domain operation:

```gleam
pub fn parse_json(input: String) -> Result(Json, ParseError)  // Good
pub fn try_map(list: List(a), f: fn(a) -> Result(b, e)) -> Result(List(b), e)  // Good — try_ prefix for result-handling variants
pub fn monadic_bind(...)  // Bad — abstract name
```

## No Abbreviations

Always write names in full:

```gleam
let capacity = 5          // Good
let cap = 5               // Bad
let continuation = next()  // Good
let cnt = next()           // Bad
```
