---
title: Lists
type: concept
sources:
  - raw/language-tour/src/content/chapter0_basics/lesson17_lists/en.html
related:
  - "[[primitive-types]]"
  - "[[type-system]]"
  - "[[pattern-matching]]"
  - "[[recursion]]"
  - "[[standard-library]]"
confidence: high
gleam_version: "1.16"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Lists

Lists are ordered, homogeneous collections. `List` is a generic type: `List(Int)`, `List(String)`.

## Key Properties

- **Immutable** single-linked lists
- Very efficient to add/remove from the **front**
- Counting length or accessing by index is **expensive** (O(n))
- All elements must be the same type

## Syntax

```gleam
pub fn main() {
  let ints = [1, 2, 3]
  echo ints

  // Prepend with spread operator
  echo [-1, 0, ..ints]

  // Original is unchanged (immutable)
  echo ints
}
```

The `..` spread operator prepends elements to an existing list. Attempting to prepend a value of the wrong type is a compile error.

## Working with Lists

The `gleam/list` module provides functions for common operations — see [[standard-library]]. For manual iteration, use [[recursion]] with list patterns:

```gleam
fn sum_list(list: List(Int), total: Int) -> Int {
  case list {
    [first, ..rest] -> sum_list(rest, total + first)
    [] -> total
  }
}
```

See also [[pattern-matching]] for list pattern syntax.
