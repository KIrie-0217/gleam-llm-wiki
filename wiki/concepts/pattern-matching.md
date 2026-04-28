---
title: Pattern Matching
type: concept
sources:
  - raw/language-tour/src/content/chapter2_flow_control/lesson01_case_expressions/en.html
  - raw/language-tour/src/content/chapter2_flow_control/lesson02_variable_patterns/en.html
  - raw/language-tour/src/content/chapter2_flow_control/lesson03_string_patterns/en.html
  - raw/language-tour/src/content/chapter2_flow_control/lesson04_list_patterns/en.html
related:
  - "[[custom-types]]"
  - "[[advanced-patterns]]"
  - "[[recursion]]"
  - "[[lists]]"
  - "[[variables-and-constants]]"
  - "[[breaking-changes]]"
  - "[[version-history]]"
confidence: high
gleam_version: "1.12"
source_count: 6
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Pattern Matching

The `case` expression is Gleam's primary flow control. It matches a value against patterns and runs the corresponding code. Gleam performs **exhaustiveness checking** — all possible values must be covered.

## Case Expressions

```gleam
import gleam/int

pub fn main() {
  let x = int.random(5)
  let result = case x {
    0 -> "Zero"
    1 -> "One"
    _ -> "Other"
  }
  echo result
}
```

## Variable Patterns

A name in a pattern binds the matched value to that variable:

```gleam
import gleam/int

pub fn main() {
  let result = case int.random(5) {
    0 -> "Zero"
    1 -> "One"
    other -> "It is " <> int.to_string(other)
  }
  echo result
}
```

## String Patterns

The `<>` operator matches string prefixes:

```gleam
fn get_name(x: String) -> String {
  case x {
    "Hello, " <> name -> name
    _ -> "Unknown"
  }
}
```

## List Patterns

Match on list structure and length:

```gleam
import gleam/int
import gleam/list

pub fn main() {
  let x = list.repeat(int.random(5), times: int.random(3))
  let result = case x {
    [] -> "Empty list"
    [1] -> "List of just 1"
    [4, ..] -> "List starting with 4"
    [_, _] -> "List of 2 elements"
    _ -> "Some other list"
  }
  echo result
}
```

- `[]` matches an empty list
- `[_]` matches exactly one element
- `[_, _, ..]` matches two or more elements
- `[first, ..rest]` binds head and tail — see [[recursion]]

For more advanced patterns (guards, alternatives, aliases, multiple subjects), see [[advanced-patterns]].

## Exhaustiveness Checking

Gleam requires all `case` expressions to cover every possible value. The compiler will error if patterns are missing:

```text
error: Not exhaustive pattern match

This case expression does not match all possibilities.
These values are not matched:
  - Technician
```

### History

Exhaustiveness checking was built incrementally:

- **v0.20**: Basic checking for custom type variants
- **v0.33**: Complete exhaustiveness checking (implements algorithm from "How to compile pattern matching" by Jules Jacobs). Previously accepted code with missing patterns now produces errors.

See [[breaking-changes]] for details on the v0.33 change.
