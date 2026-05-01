---
title: Use Expressions
type: concept
sources:
  - raw/language-tour/src/content/chapter5_advanced_features/lesson01_use/en.html
related:
  - "[[functions]]"
  - "[[results]]"
  - "[[pattern-matching]]"
  - "[[pipelines]]"
  - "[[breaking-changes]]"
  - "[[version-history]]"
confidence: high
gleam_version: "1.16"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Use Expressions

`use` is syntactic sugar for calling functions that take a **callback as their final argument**, without increasing indentation. All code below the `use` becomes an anonymous function passed as the last argument.

## Desugaring

```gleam
use a, b <- my_function(x)
// remaining code using a and b
```

becomes:

```gleam
my_function(x, fn(a, b) {
  // remaining code using a and b
})
```

## Example with Results

```gleam
import gleam/result

pub fn with_use() -> Result(String, Nil) {
  use username <- result.try(get_username())
  use password <- result.try(get_password())
  use greeting <- result.map(log_in(username, password))
  greeting <> ", " <> username
}

// Equivalent without use:
pub fn without_use() -> Result(String, Nil) {
  result.try(get_username(), fn(username) {
    result.try(get_password(), fn(password) {
      result.map(log_in(username, password), fn(greeting) {
        greeting <> ", " <> username
      })
    })
  })
}
```

## Guidelines

- The right-hand side of `<-` should be a regular function call for readability
- Excessive use of `use` may result in unclear code — regular function call syntax is often more approachable
- `use` helps manage callback-heavy code in a language without exceptions, macros, type classes, or early returns

## History

`use` replaced the earlier `try` keyword through a multi-version transition:

- **v0.9**: `try` keyword introduced for `Result` error handling
- **v0.25**: `use` expressions introduced as a generalization of `try` — works with any callback pattern, not just `Result`
- **v0.27**: `try` deprecated in favor of `use` with `result.try`. `gleam fix` auto-migrates. Patterns now supported in `use` bindings (`use #(a, b) <- ...`)
- **v0.28**: `try` keyword removed entirely. Code must use `use` instead.
- **v0.29**: `result.try` function added to stdlib (the name `try` was freed by removing the keyword)

See [[breaking-changes]] for migration details.
