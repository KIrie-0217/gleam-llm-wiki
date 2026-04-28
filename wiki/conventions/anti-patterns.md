---
title: Anti-Patterns
type: convention
sources:
  - raw/website/documentation/conventions-patterns-anti-patterns.djot
related:
  - "[[naming-conventions]]"
  - "[[coding-patterns]]"
  - "[[ffi-guide]]"
  - "[[results]]"
  - "[[pattern-matching]]"
confidence: high
gleam_version: "1.12"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Anti-Patterns

Things to avoid in Gleam code, from the official conventions guide.

## No Abbreviations

Never abbreviate names — they're ambiguous and hinder readability across cultures:

```gleam
let capacity = 5       // Good
let cap = 5            // Bad
```

## No Premature Module Splitting

Large modules are fine. Don't fragment into many small modules — it causes import cycles, boilerplate, and overlapping functionality:

```gleam
// Bad — fragmented
import my_library/client
import my_library/config
import my_library/decode

// Good — single well-designed module
import my_library
```

## No Panicking in Libraries

Libraries must **never** use `panic` or `let assert`. Always return [[results]]:

```gleam
// Bad
pub fn first(list: List(a)) -> a {
  let assert [item, ..] = list
  item
}

// Good
pub fn first(list: List(a)) -> Result(a, Nil) {
  case list {
    [item, ..] -> Ok(item)
    _ -> Error(Nil)
  }
}
```

## No Namespace Pollution

Place modules under a uniquely named directory matching the package name:

```
src/my_package/parser.gleam    // Good
src/parser.gleam               // Bad — pollutes global namespace
```

## No Namespace Trespassing

Don't place modules in another package's namespace directory.

## No Grouping by Design Pattern

Group by **business domain**, not by abstract pattern:

```gleam
// Bad
import app/controllers/user_controller
import app/services/user_service

// Good
import app/stock
import app/billing
```

## No Check-Then-Assert

Never check a condition then `let assert`. Use pattern matching or combinators:

```gleam
// Bad
case result.is_ok(data) {
  True -> {
    let assert Ok(value) = data
    process(value)
  }
  False -> data
}

// Good
case data {
  Ok(value) -> process(value)
  Error(e) -> Error(e)
}

// Also good
data |> result.try(process)
```

## No `Dynamic` for FFI

Create specific external types instead of using `gleam/dynamic.Dynamic`:

```gleam
// Bad
import gleam/dynamic.{type Dynamic}
pub fn byte_size(data: Dynamic) -> Int

// Good
pub type Buffer
pub fn byte_size(data: Buffer) -> Int
```

See [[ffi-guide]] for proper FFI patterns.

## Match All Variants Explicitly

Avoid catch-all `_` patterns — match each variant to preserve exhaustiveness checking:

```gleam
// Bad — adding a new Role variant won't trigger a compile error
case role {
  Student -> handle_student()
  _ -> handle_teacher()
}

// Good — compiler catches missing variants
case role {
  Student -> handle_student()
  Teacher -> handle_teacher()
}
```

## No Category Theory Overuse

Avoid complex abstractions (monoids, catamorphisms). Gleam lacks ergonomics for them. Solve specific problems concretely:

```gleam
// Bad
pub fn sum(data: a, monoid: Monoid(a), catamorphism: Catamorphism(a, b)) -> b

// Good
pub fn total_cost(costs: List(Int)) -> Int {
  int.sum(costs)
}
```
