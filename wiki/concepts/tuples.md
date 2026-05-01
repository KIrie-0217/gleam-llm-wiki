---
title: Tuples
type: concept
sources:
  - raw/language-tour/src/content/chapter3_data_types/lesson00_tuples/en.html
related:
  - "[[custom-types]]"
  - "[[pattern-matching]]"
confidence: high
gleam_version: "1.16"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Tuples

Tuples combine multiple values of **different types** (unlike [[lists]] which are homogeneous).

## Syntax

```gleam
pub fn main() {
  let triple = #(1, 2.2, "three")
  echo triple

  // Access by index
  echo triple.1  // 2.2

  // Destructure via pattern matching
  let #(a, _, _) = triple
  echo a  // 1
}
```

- Type: `#(Int, Float, String)`
- Access elements with `.0`, `.1`, `.2`, etc.
- Most commonly used to return 2–3 values from a function

For more complex data, prefer [[custom-types]] over tuples.
