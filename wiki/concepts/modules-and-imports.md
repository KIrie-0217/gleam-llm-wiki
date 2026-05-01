---
title: Modules and Imports
type: concept
sources:
  - raw/language-tour/src/content/chapter0_basics/lesson01_hello_world/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson02_modules/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson03_unqualified_imports/en.html
  - raw/language-tour/src/content/chapter0_basics/lesson04_type_checking/en.html
related:
  - "[[type-system]]"
  - "[[functions]]"
  - "[[primitive-types]]"
  - "[[naming-conventions]]"
confidence: high
gleam_version: "1.16"
source_count: 4
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Modules and Imports

Gleam code is organized into **modules**. A module is a collection of definitions (types, functions, constants) that belong together. The module name is derived from the file path: a file at `src/gleam/io.gleam` defines the module `gleam/io`.

## Importing Modules

Use the `import` keyword to bring a module into scope. The last segment of the module path becomes the local name:

```gleam
import gleam/io

pub fn main() {
  io.println("Hello, Joe!")
}
```

Rename imports with `as`:

```gleam
import gleam/string as text

pub fn main() {
  echo text.reverse("Hello!")
}
```

## Qualified vs Unqualified Imports

**Qualified imports** (preferred for functions) make it clear where a function comes from:

```gleam
import gleam/io

pub fn main() {
  io.println("Hello!")
}
```

**Unqualified imports** bring specific items into scope directly:

```gleam
import gleam/io.{println}

pub fn main() {
  println("This is unqualified")
}
```

The Gleam convention is to use qualified imports for functions and constants. Types and constructors may be imported unqualified — see [[type-system]] for type imports.

## Comments

Comments start with `//` and are placed on the line before the item they describe. See also [[documentation-comments]] for `///` and `////`.

## The `echo` Keyword

`echo` debug-prints a value of any type. Unlike `io.println`, which only accepts strings, `echo` works with all types:

```gleam
import gleam/io

pub fn main() {
  io.println("My lucky number is:")
  echo 4
}
```

## Running a Program

A Gleam program is run with `gleam run`. The entry point is the `main` function in the root module.
