---
title: Variables and Constants
type: concept
sources:
  - raw/language-tour/src/content/chapter0_basics/lesson11_assignments/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson12_discard_patterns/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson13_type_annotations/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson18_constants/en.html
related:
  - "[[type-system]]"
  - "[[blocks]]"
  - "[[primitive-types]]"
  - "[[pattern-matching]]"
confidence: high
gleam_version: "1.12"
source_count: 4
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Variables and Constants

## Let Bindings

Values are assigned with `let`. All values are **immutable** — rebinding a name does not mutate the original value:

```gleam
import gleam/io

pub fn main() {
  let x = "Original"
  io.println(x)

  let y = x
  let x = "New"
  io.println(x)  // "New"
  io.println(y)  // "Original" — unchanged
}
```

Variable names use `snake_case`.

## Discard Patterns

Unused variables emit a compiler warning. Prefix with `_` to silence it:

```gleam
pub fn main() {
  let _score = 1000
}
```

## Type Annotations

`let` bindings can have optional type annotations for documentation:

```gleam
pub fn main() {
  let _name: String = "Gleam"
  let _is_cool: Bool = True
  let _version: Int = 1
}
```

Annotations don't change type inference — they only verify correctness. Idiomatic Gleam typically omits them on local bindings.

## Constants

Top-level values defined with `const`. Must be **literal values** only (no function calls):

```gleam
const ints: List(Int) = [1, 2, 3]
const floats = [1.1, 2.2, 3.3]

pub fn main() {
  echo ints
  echo floats == [1.1, 2.2, 3.3]  // True
}
```

Constants may be more efficient than recreating the same value in multiple functions, depending on the runtime.
