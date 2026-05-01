---
title: Custom Types
type: concept
sources:
  - raw/language-tour/src/content/chapter3_data_types/lesson01_custom_types/en.html
  - raw/language-tour/src/content/chapter3_data_types/lesson02_records/en.html
  - raw/language-tour/src/content/chapter3_data_types/lesson03_record_accessors/en.html
  - raw/language-tour/src/content/chapter3_data_types/lesson04_record_pattern_matching/en.html
  - raw/language-tour/src/content/chapter3_data_types/lesson05_record_updates/en.html
  - raw/language-tour/src/content/chapter3_data_types/lesson06_generic_custom_types/en.html
related:
  - "[[tuples]]"
  - "[[pattern-matching]]"
  - "[[nil]]"
  - "[[results]]"
  - "[[opaque-types]]"
  - "[[labelled-arguments]]"
  - "[[breaking-changes]]"
  - "[[version-history]]"
confidence: high
gleam_version: "1.16"
source_count: 6
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Custom Types

Custom types define data with one or more **variants**. Both type and constructor names use `PascalCase`.

## Enum-Style Variants

```gleam
pub type Season {
  Spring
  Summer
  Autumn
  Winter
}

fn weather(season: Season) -> String {
  case season {
    Spring -> "Mild"
    Summer -> "Hot"
    Autumn -> "Windy"
    Winter -> "Cold"
  }
}
```

## Records (Variants with Data)

Variants can hold labelled fields. A type with one variant is Gleam's equivalent of a struct:

```gleam
pub type Person {
  Person(name: String, age: Int, needs_glasses: Bool)
}

pub fn main() {
  let amy = Person("Amy", 26, True)
  let jared = Person(name: "Jared", age: 31, needs_glasses: True)
}
```

Labels are optional when calling constructors. When a type has one variant, the variant is often named the same as the type.

## Record Accessors

Access fields with dot syntax. A field accessor works only if the field has the same name, position, and type across **all** variants:

```gleam
pub type SchoolPerson {
  Teacher(name: String, subject: String)
  Student(name: String)
}

pub fn main() {
  let teacher = Teacher("Mr Schofield", "Physics")
  echo teacher.name  // works — `name` exists on all variants
  // echo teacher.subject  // compile error — not on Student
}
```

## Record Pattern Matching

Destructure records in `case` expressions. Use `_` to discard a field, `..` to discard remaining fields:

```gleam
pub type Fish {
  Starfish(name: String, favourite_colour: String)
  Jellyfish(name: String, jiggly: Bool)
}

fn handle_fish(fish: Fish) {
  case fish {
    Starfish(_, favourite_colour) -> echo favourite_colour
    Jellyfish(name, ..) -> echo name
  }
}
```

Single-variant types can be destructured with `let`:

```gleam
pub type IceCream {
  IceCream(flavour: String)
}

pub fn main() {
  let IceCream(flavour) = IceCream("strawberry")
  echo flavour
}
```

## Record Updates

Create a new record from an existing one, changing specific fields. The original is **not mutated**:

```gleam
pub type Teacher {
  Teacher(name: String, subject: String, floor: Int, room: Int)
}

pub fn main() {
  let teacher1 = Teacher(name: "Mr Dodd", subject: "ICT", floor: 2, room: 2)
  let teacher2 = Teacher(..teacher1, subject: "PE", room: 6)
  echo teacher2
}
```

## Generic Custom Types

Custom types can take type parameters:

```gleam
pub type Option(inner) {
  Some(inner)
  None
}

pub const name: Option(String) = Some("Annah")
pub const level: Option(Int) = Some(10)
```

The `gleam/option` module defines this type — see [[standard-library]]. For fallible operations, prefer [[results]] over Option.

## History

Custom types went through major syntax evolution in early Gleam:

- **v0.1**: `enum` keyword with `|` variant separators
- **v0.4**: `struct` keyword added for named record types (alongside `enum`)
- **v0.5**: Brace syntax adopted for `enum`/`case`
- **v0.6**: **`struct` and `enum` unified into `type`** — the current syntax
- **v0.9**: Opaque types (`pub opaque type`) introduced
- **v0.11**: Record update syntax (`MyType(..record, field: new_value)`)
- **v0.17**: Custom types compile to JS classes (not arrays/objects)
- **v0.20**: Basic exhaustiveness checking for custom type patterns
- **v0.22**: Multi-variant record accessors (`.field` works if field exists on all variants)
- **v0.33**: Complete exhaustiveness checking

See [[breaking-changes]] for migration details on the early syntax changes.
