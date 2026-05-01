---
title: Deprecations
type: concept
sources:
  - raw/language-tour/src/content/chapter1_functions/lesson10_deprecations/en.html
related:
  - "[[functions]]"
  - "[[documentation-comments]]"
confidence: high
gleam_version: "1.16"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Deprecations

Functions and definitions can be marked deprecated with the `@deprecated` attribute. Referencing a deprecated item emits a **compiler warning**.

```gleam
pub fn main() {
  echo old_function()  // compiler warning
  echo new_function()
}

@deprecated("Use new_function instead")
fn old_function() {
  Nil
}

fn new_function() {
  Nil
}
```

The message should explain the replacement function or link to upgrade documentation.
