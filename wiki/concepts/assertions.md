---
title: Assertions
type: concept
sources:
  - raw/language-tour/src/content/chapter5_advanced_features/lesson04_let_assert/en.html
  - raw/language-tour/src/content/chapter5_advanced_features/lesson05_bool_assert/en.html
related:
  - "[[pattern-matching]]"
  - "[[todo-and-panic]]"
  - "[[results]]"
confidence: high
gleam_version: "1.12"
source_count: 2
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Assertions

## `let assert`

Partial pattern matching that crashes if the pattern doesn't match. Unlike `let`, the pattern does not need to cover every possible value:

```gleam
pub fn unsafely_get_first_element(items: List(a)) -> a {
  let assert [first, ..] = items as "List should not be empty"
  first
}
```

- Crashes with a panic if the pattern fails to match
- Supports `as "message"` for custom panic messages
- Should be used sparingly — likely not at all in libraries

## Bool `assert`

Asserts that a boolean expression evaluates to `True`. Crashes with "Assertion failed" if `False`:

```gleam
pub fn main() {
  assert add(1, 2) == 3
  assert add(1, 2) < add(1, 3)
  assert add(6, 2) == add(2, 6) as "Addition should be commutative"
}

fn add(a: Int, b: Int) -> Int {
  a + b
}
```

- Designed for **test code**
- Should almost never be used in applications or libraries
- Supports `as "message"` for custom assertion messages

For production code, prefer [[pattern-matching]] and [[results]] over assertions.
