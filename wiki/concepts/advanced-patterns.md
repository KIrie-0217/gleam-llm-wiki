---
title: Advanced Patterns
type: concept
sources:
  - raw/language-tour/src/content/chapter2_flow_control/lesson08_multiple_subjects/en.html
  - raw/language-tour/src/content/chapter2_flow_control/lesson09_alternative_patterns/en.html
  - raw/language-tour/src/content/chapter2_flow_control/lesson10_pattern_aliases/en.html
  - raw/language-tour/src/content/chapter2_flow_control/lesson11_guards/en.html
related:
  - "[[pattern-matching]]"
  - "[[recursion]]"
  - "[[custom-types]]"
confidence: high
gleam_version: "1.16"
source_count: 4
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Advanced Patterns

Extensions to basic [[pattern-matching]] for more complex flow control.

## Multiple Subjects

Match on multiple values simultaneously. Subjects and patterns are separated by commas:

```gleam
import gleam/int

pub fn main() {
  let x = int.random(2)
  let y = int.random(2)
  let result = case x, y {
    0, 0 -> "Both are zero"
    0, _ -> "First is zero"
    _, 0 -> "Second is zero"
    _, _ -> "Neither are zero"
  }
  echo result
}
```

## Alternative Patterns

The `|` operator matches any of several patterns for one clause:

```gleam
import gleam/int

pub fn main() {
  let number = int.random(10)
  let result = case number {
    2 | 4 | 6 | 8 -> "Even"
    1 | 3 | 5 | 7 -> "Odd"
    _ -> "Not sure"
  }
  echo result
}
```

If a pattern defines a variable, all alternatives must define the same variable with the same type. Nested alternative patterns (e.g., `[1 | 2 | 3]`) are **not** supported.

## Pattern Aliases

The `as` keyword assigns a sub-pattern to a variable while still matching the structure:

```gleam
fn get_first_non_empty(lists: List(List(t))) -> List(t) {
  case lists {
    [[_, ..] as first, ..] -> first
    [_, ..rest] -> get_first_non_empty(rest)
    [] -> []
  }
}
```

## Guards

The `if` keyword adds a boolean condition to a pattern. The pattern only matches if the guard evaluates to `True`:

```gleam
fn get_first_larger(numbers: List(Int), limit: Int) -> Int {
  case numbers {
    [first, ..] if first > limit -> first
    [_, ..rest] -> get_first_larger(rest, limit)
    [] -> 0
  }
}
```

Guard expressions **cannot** contain function calls, case expressions, or blocks.
