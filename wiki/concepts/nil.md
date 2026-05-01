---
title: Nil
type: concept
sources:
  - raw/language-tour/src/content/chapter3_data_types/lesson07_nil/en.html
related:
  - "[[results]]"
  - "[[custom-types]]"
  - "[[type-system]]"
confidence: high
gleam_version: "1.16"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Nil

`Nil` is Gleam's **unit type** — returned by functions that have nothing meaningful to return. All functions must return something, so side-effecting functions return `Nil`.

## Key Properties

- `Nil` is **not** a valid value of any other type — values in Gleam are not nullable
- If a value's type is `Nil`, it is the value `Nil`
- If a value's type is something else (e.g., `String`), it is never `Nil`

```gleam
import gleam/io

pub fn main() {
  let x = Nil
  echo x  // Nil

  // let y: List(String) = Nil  // compile error

  let result = io.println("Hello!")
  echo result == Nil  // True
}
```

For representing the absence of a value, use [[results]] (`Result` with `Error(Nil)`) or `Option` from [[standard-library]].

> **Convention**: Gleam strongly prefers `Result` over `Option` for fallible functions. `Option` exists in the standard library but using `Result` consistently avoids boilerplate from mixing the two types. See [[coding-patterns]] for details.
