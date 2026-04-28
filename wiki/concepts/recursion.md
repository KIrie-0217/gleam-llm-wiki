---
title: Recursion
type: concept
sources:
  - raw/language-tour/src/content/chapter2_flow_control/lesson05_recursion/en.html
  - raw/language-tour/src/content/chapter2_flow_control/lesson06_tail_calls/en.html
  - raw/language-tour/src/content/chapter2_flow_control/lesson07_list_recursion/en.html
related:
  - "[[pattern-matching]]"
  - "[[functions]]"
  - "[[lists]]"
  - "[[standard-library]]"
confidence: high
gleam_version: "1.12"
source_count: 3
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Recursion

Gleam has no loops. Iteration is done through recursion — functions calling themselves with different arguments. The standard library provides functions for common patterns, but manual recursion is sometimes clearest.

## Basic Recursion

Every recursive function needs at least one **base case** and one **recursive case**:

```gleam
pub fn factorial(x: Int) -> Int {
  case x {
    0 -> 1
    1 -> 1
    _ -> x * factorial(x - 1)
  }
}
```

## Tail Call Optimisation

Each function call creates a stack frame. Gleam optimises **tail calls** — when the recursive call is the last thing the function does, the stack frame is reused.

The accumulator pattern converts non-tail-recursive functions into tail-recursive ones. Hide the accumulator behind a public API:

```gleam
pub fn factorial(x: Int) -> Int {
  factorial_loop(x, 1)
}

fn factorial_loop(x: Int, accumulator: Int) -> Int {
  case x {
    0 -> accumulator
    1 -> accumulator
    _ -> factorial_loop(x - 1, accumulator * x)
  }
}
```

## List Recursion

The `[first, ..rest]` pattern combined with `[]` enables iterating over lists:

```gleam
fn sum_list(list: List(Int), total: Int) -> Int {
  case list {
    [first, ..rest] -> sum_list(rest, total + first)
    [] -> total
  }
}

pub fn main() {
  echo sum_list([18, 56, 35, 85, 91], 0)  // 285
}
```

In practice, prefer `gleam/list` module functions (`list.map`, `list.filter`, `list.fold`) for common operations — see [[standard-library]].
