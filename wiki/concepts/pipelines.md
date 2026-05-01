---
title: Pipelines
type: concept
sources:
  - raw/language-tour/src/content/chapter1_functions/lesson06_pipelines/en.html
related:
  - "[[functions]]"
  - "[[modules-and-imports]]"
  - "[[labelled-arguments]]"
confidence: high
gleam_version: "1.16"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Pipelines

The pipe operator `|>` passes the result of the left expression as the **first argument** to the function on the right. This enables top-to-bottom, left-to-right reading instead of inside-out nesting.

## Basic Usage

```gleam
import gleam/io
import gleam/string

pub fn main() {
  // Without pipes (inside-out)
  io.println(string.drop_start(string.drop_end("Hello, Joe!", 1), 7))

  // With pipes (top-to-bottom)
  "Hello, Mike!"
  |> string.drop_end(1)
  |> string.drop_start(7)
  |> io.println
}
```

## How It Works

`a |> b(1, 2)` first tries `b(a, 1, 2)`. If that doesn't type-check, it falls back to `b(1, 2)(a)`.

Gleam convention: the "subject" of a function is its first argument, making functions pipe-friendly.

## Piping to Other Positions

Use function capture to pipe to a non-first argument:

```gleam
import gleam/io
import gleam/string

pub fn main() {
  "1"
  |> string.append("2")
  |> string.append("3", _)
  |> io.println  // "312"
}
```

## Debugging with Pipes

Insert `|> echo` anywhere in a pipeline to inspect intermediate values without breaking the chain.
