---
title: Type System
type: concept
sources:
  - raw/language-tour/src/content/chapter0_basics/lesson04_type_checking/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson13_type_annotations/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson14_type_imports/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson15_type_aliases/en.html
related:
  - "[[modules-and-imports]]"
  - "[[variables-and-constants]]"
  - "[[functions]]"
  - "[[custom-types]]"
confidence: high
gleam_version: "1.16"
source_count: 4
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Type System

Gleam has a robust **static type system** with full type inference. Key guarantees:

- No `null` — values are never nullable (see [[nil]])
- No implicit conversions — Int and Float have separate operators
- No exceptions — fallible functions return [[results]]
- If it compiles, types are consistent

## Type Annotations

Optional on `let` bindings and function arguments. Useful for documentation but don't change inference:

```gleam
pub fn main() {
  let _name: String = "Gleam"
}
```

Public functions should always have type annotations per convention — see [[coding-patterns]].

## Type Imports

Types can be referred to **qualified** or imported **unqualified** with the `type` keyword:

```gleam
import gleam/bytes_tree
import gleam/string_tree.{type StringTree}

pub fn main() {
  let _bytes: bytes_tree.BytesTree = bytes_tree.new()
  let _text: StringTree = string_tree.new()
}
```

Unlike functions, types are commonly imported unqualified in Gleam.

## Type Aliases

Created with `type`. Does **not** create a new type — it's another name for the same underlying type:

```gleam
pub type Number = Int

pub fn main() {
  let one: Number = 1
  let two: Int = 2
  echo one == two  // True
}
```

Type aliases should be used rarely. For type safety, use [[custom-types]] instead.
