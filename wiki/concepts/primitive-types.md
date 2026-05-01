---
title: Primitive Types
type: concept
sources:
  - raw/language-tour/src/content/chapter0_basics/lesson05_ints/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson06_floats/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson07_number_formats/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson08_equality/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson09_strings/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson10_bools/en.html
related:
  - "[[variables-and-constants]]"
  - "[[type-system]]"
  - "[[lists]]"
confidence: high
gleam_version: "1.16"
source_count: 6
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Primitive Types

Gleam has distinct primitive types with no implicit conversions between them.

## Int

Whole numbers with dedicated arithmetic operators `+`, `-`, `*`, `/`, `%` and comparison operators `>`, `<`, `>=`, `<=`.

- On Erlang (BEAM): arbitrary precision (no max/min size)
- On JavaScript: represented as 64-bit floating point numbers

```gleam
import gleam/int

pub fn main() {
  echo 1 + 1    // 2
  echo 5 / 2    // 2 (integer division)
  echo 5 % 2    // 1
  echo int.max(42, 77)  // 77
}
```

## Float

Non-integer numbers with **separate operators**: `+.`, `-.`, `*.`, `/.` and `>.`, `<.`, `>=.`, `<=.`.

- Represented as 64-bit floating point on both targets
- Division by zero returns `0.0` (not an error)
- JavaScript: overflow → `Infinity`/`-Infinity`; dividing infinities → `NaN`
- Erlang: overflow raises an error; no `NaN` or `Infinity`

```gleam
import gleam/float

pub fn main() {
  echo 1.0 +. 1.5       // 2.5
  echo 3.14 /. 0.0      // 0.0
  echo float.ceiling(5.4) // 6.0
}
```

## Number Formats

```gleam
pub fn main() {
  echo 1_000_000    // underscores for clarity
  echo 0b00001111   // binary: 15
  echo 0o17         // octal: 15
  echo 0xF          // hex: 15
  echo 7.0e7        // scientific: 70000000.0
  echo 3.0e-4       // scientific: 0.0003
}
```

## Equality

`==` and `!=` check **structural equality**. Both sides must be the same type:

```gleam
pub fn main() {
  echo 100 == 50 + 50     // True
  echo 1.5 != 0.1 *. 10.0 // True — 0.1 *. 10.0 is 1.0, not 1.5
}
```

## String

Double-quoted, UTF-8, can span multiple lines. Concatenation with `<>`:

```gleam
import gleam/io
import gleam/string

pub fn main() {
  io.println("👩‍💻 こんにちは Gleam 🏳️‍🌈")
  io.println("One " <> "Two")
  io.println(string.reverse("1 2 3 4 5"))
}
```

Escape sequences: `\"`, `\\`, `\f`, `\n`, `\r`, `\t`, `\u{xxxxxx}`.

## Bool

`True` or `False`. Operators `&&` (and), `||` (or), `!` (not) are short-circuiting:

```gleam
import gleam/bool

pub fn main() {
  echo True && False       // False
  echo False || True       // True
  echo bool.to_string(True) // "True"
}
```
