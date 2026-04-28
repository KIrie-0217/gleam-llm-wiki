---
title: Results
type: concept
sources:
  - raw/language-tour/src/content/chapter3_data_types/lesson08_results/en.html
  - raw/language-tour/src/content/chapter4_standard_library/lesson02_result_module/en.html
related:
  - "[[custom-types]]"
  - "[[pattern-matching]]"
  - "[[use-expressions]]"
  - "[[pipelines]]"
  - "[[standard-library]]"
  - "[[faq]]"
  - "[[nil]]"
confidence: high
gleam_version: "1.12"
source_count: 2
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Results

Gleam has no exceptions. Computations that can succeed or fail return `Result(value, error)` with two variants: `Ok` and `Error`.

## Defining Error Types

Define a custom type with a variant for each possible error:

```gleam
import gleam/int

pub type PurchaseError {
  NotEnoughMoney(required: Int)
  NotLuckyEnough
}

fn buy_pastry(money: Int) -> Result(Int, PurchaseError) {
  case money >= 5 {
    True ->
      case int.random(4) == 0 {
        True -> Error(NotLuckyEnough)
        False -> Ok(money - 5)
      }
    False -> Error(NotEnoughMoney(required: 5))
  }
}
```

Advantage over exceptions: you can see what errors a function returns, and the compiler ensures they are handled.

## The Result Module

The `gleam/result` module avoids nested `case` expressions:

```gleam
import gleam/int
import gleam/result

pub fn main() {
  // map: transform the Ok value
  echo result.map(Ok(1), fn(x) { x * 2 })  // Ok(2)
  echo result.map(Error(1), fn(x) { x * 2 })  // Error(1)

  // try: chain result-returning functions (stops at first error)
  echo result.try(Ok("1"), int.parse)   // Ok(1)
  echo result.try(Ok("no"), int.parse)  // Error(Nil)

  // unwrap: extract value or use default
  echo result.unwrap(Ok("hello"), "default")  // "hello"
  echo result.unwrap(Error(Nil), "default")   // "default"
}
```

## Pipelines with Results

Result functions work well with [[pipelines]]:

```gleam
import gleam/int
import gleam/result

pub fn main() {
  int.parse("-1234")
  |> result.map(int.absolute_value)
  |> result.try(int.remainder(_, 42))
  |> echo
}
```

For cleaner chaining of multiple result-returning calls, see [[use-expressions]].
