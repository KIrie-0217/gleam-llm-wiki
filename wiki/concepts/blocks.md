---
title: Blocks
type: concept
sources:
  - raw/language-tour/src/content/chapter0_basics/lesson16_blocks/en.html
related:
  - "[[variables-and-constants]]"
  - "[[functions]]"
confidence: high
gleam_version: "1.12"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Blocks

Blocks group one or more expressions with curly braces `{ }`. Each expression is evaluated in order; the value of the **last expression** is the block's value.

Variables assigned inside a block are **scoped to that block**:

```gleam
pub fn main() {
  let fahrenheit = {
    let degrees = 64
    degrees
  }
  // `degrees` is not accessible here

  let celsius = { fahrenheit - 32 } * 5 / 9
  echo celsius
}
```

Blocks can change order of evaluation for binary operators, similar to parentheses in other languages:

- `1 + 2 * 3` evaluates to `7`
- `{ 1 + 2 } * 3` evaluates to `9`
