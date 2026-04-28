---
title: Functions
type: concept
sources:
  - raw/language-tour/src/content/chapter1_functions/lesson01_functions/en.html
  - raw/language-tour/src/content/chapter1_functions/lesson02_higher_order_functions/en.html
  - raw/language-tour/src/content/chapter1_functions/lesson03_anonymous_functions/en.html
  - raw/language-tour/src/content/chapter1_functions/lesson04_function_captures/en.html
  - raw/language-tour/src/content/chapter1_functions/lesson05_generic_functions/en.html
related:
  - "[[pipelines]]"
  - "[[labelled-arguments]]"
  - "[[type-system]]"
  - "[[modules-and-imports]]"
  - "[[pattern-matching]]"
confidence: high
gleam_version: "1.12"
source_count: 5
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Functions

## Named Functions

Defined with `fn`. Expression-based — the last expression is the return value (no `return` keyword). Without `pub`, functions are private to the module:

```gleam
pub fn main() {
  echo double(10)  // 20
}

fn double(a: Int) -> Int {
  multiply(a, 2)
}

fn multiply(a: Int, b: Int) -> Int {
  a * b
}
```

Type annotations on arguments and return values are optional but considered good practice for public functions.

## Higher-Order Functions

Functions are values — they can be assigned to variables and passed as arguments:

```gleam
pub fn main() {
  echo twice(1, add_one)  // 3

  let my_function = add_one
  echo my_function(100)   // 101
}

fn twice(argument: Int, passed_function: fn(Int) -> Int) -> Int {
  passed_function(passed_function(argument))
}

fn add_one(argument: Int) -> Int {
  argument + 1
}
```

## Anonymous Functions

Written with `fn() { ... }`. They can close over variables from the enclosing scope (closures):

```gleam
pub fn main() {
  let add_one = fn(a) { a + 1 }
  echo twice(1, add_one)  // 3

  let secret_number = 42
  let secret = fn() { secret_number }
  echo secret()  // 42
}
```

## Function Captures

Shorthand for creating anonymous functions. Use `_` as a placeholder:

```gleam
pub fn main() {
  // These are equivalent:
  let add_one_v1 = fn(x) { add(1, x) }
  let add_one_v2 = add(1, _)

  echo add_one_v1(10)  // 11
  echo add_one_v2(10)  // 11
}

fn add(a: Int, b: Int) -> Int {
  a + b
}
```

## Generic Functions

Use type variables (lowercase names) for polymorphism. The same type variable must be consistent within a call:

```gleam
pub fn main() {
  let add_one = fn(x) { x + 1 }
  let exclaim = fn(x) { x <> "!" }

  echo twice(10, add_one)       // 12
  echo twice("Hello", exclaim)  // "Hello!!"
}

fn twice(argument: value, my_function: fn(value) -> value) -> value {
  my_function(my_function(argument))
}
```

Type variables are not like `any` — `twice(10, exclaim)` would be a compile error because `Int` and `String` don't unify.
