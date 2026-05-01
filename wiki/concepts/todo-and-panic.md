---
title: Todo and Panic
type: concept
sources:
  - raw/language-tour/src/content/chapter5_advanced_features/lesson02_todo/en.html
  - raw/language-tour/src/content/chapter5_advanced_features/lesson03_panic/en.html
related:
  - "[[pattern-matching]]"
  - "[[custom-types]]"
  - "[[assertions]]"
  - "[[results]]"
confidence: high
gleam_version: "1.16"
source_count: 2
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Todo and Panic

## `todo`

Marks code as not yet implemented. The compiler prints a **warning** to remind you. If reached at runtime, the program crashes:

```gleam
pub fn main() {
  todo as "I haven't written this code yet!"
}

pub fn todo_without_reason() {
  todo
}
```

## `panic`

Crashes the program when it reaches a point that should **never** be reached:

```gleam
import gleam/io

pub fn print_score(score: Int) {
  case score {
    score if score > 1000 -> io.println("High score!")
    score if score > 0 -> io.println("Still working on it")
    _ -> panic as "Scores should never be negative!"
  }
}
```

## Key Differences

| | `todo` | `panic` |
|---|---|---|
| Meaning | Unfinished code | Impossible state |
| Compiler | Warning | No warning |
| Custom message | `as "message"` | `as "message"` |

Both should be used sparingly. With well-designed [[custom-types]], the type system can make invalid states unrepresentable, eliminating the need for `panic`. For fallible operations, use [[results]] instead.
