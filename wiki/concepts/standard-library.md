---
title: Standard Library
type: concept
sources:
  - raw/language-tour/src/content/chapter4_standard_library/lesson00_standard_library_package/en.html
  - raw/language-tour/src/content/chapter4_standard_library/lesson01_list_module/en.html
  - raw/language-tour/src/content/chapter4_standard_library/lesson03_dict_module/en.html
  - raw/language-tour/src/content/chapter4_standard_library/lesson04_option_module/en.html
related:
  - "[[lists]]"
  - "[[results]]"
  - "[[pipelines]]"
  - "[[functions]]"
  - "[[custom-types]]"
confidence: high
gleam_version: "1.16"
source_count: 4
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Standard Library

The Gleam standard library (`gleam_stdlib`) is a regular package published on [Hex](https://hex.pm). Almost all Gleam projects depend on it. Full docs: [hexdocs.pm/gleam_stdlib](https://hexdocs.pm/gleam_stdlib/).

## List Module

`gleam/list` provides functions that serve as different types of loops:

```gleam
import gleam/list

pub fn main() {
  let ints = [0, 1, 2, 3, 4, 5]

  // map: transform each element
  echo list.map(ints, fn(x) { x * 2 })  // [0, 2, 4, 6, 8, 10]

  // filter: keep elements matching a predicate
  echo list.filter(ints, fn(x) { x % 2 == 0 })  // [0, 2, 4]

  // fold: reduce to a single value
  echo list.fold(ints, 0, fn(count, e) { count + e })  // 15

  // find: first element matching a predicate
  echo list.find(ints, fn(x) { x > 3 })  // Ok(4)
}
```

## Dict Module

`gleam/dict` provides a hashmap (unordered key-value collection):

```gleam
import gleam/dict

pub fn main() {
  let scores = dict.from_list([#("Lucy", 13), #("Drew", 15)])

  let scores =
    scores
    |> dict.insert("Bushra", 16)
    |> dict.insert("Darius", 14)
    |> dict.delete("Drew")

  echo dict.to_list(scores)
}
```

Dicts are **unordered** — any apparent ordering is incidental.

## Option Module

`gleam/option` defines `Option(a)` with `Some(a)` and `None` for present-or-absent values:

```gleam
import gleam/option.{type Option, None, Some}

pub type Person {
  Person(name: String, pet: Option(String))
}

pub fn main() {
  let person_with_pet = Person("Al", Some("Nubi"))
  let person_without_pet = Person("Maria", None)
  echo person_with_pet
  echo person_without_pet
}
```

Gleam convention: always use [[results]] (`Result`) for fallible functions, not `Option`. This keeps all fallible functions consistent and avoids boilerplate from mixing the two types.
