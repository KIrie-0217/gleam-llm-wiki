---
title: Labelled Arguments
type: concept
sources:
  - raw/language-tour/src/content/chapter1_functions/lesson07_labelled_arguments/en.html
  - raw/language-tour/src/content/chapter1_functions/lesson08_label_shorthand_syntax/en.html
related:
  - "[[functions]]"
  - "[[pipelines]]"
  - "[[custom-types]]"
confidence: high
gleam_version: "1.16"
source_count: 2
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Labelled Arguments

Function arguments can have an **external label** (used at call site) and an **internal name** (used in the function body).

## Defining Labels

Labels are written before the argument name:

```gleam
fn calculate(value: Int, add addend: Int, multiply multiplier: Int) {
  value * multiplier + addend
}

pub fn main() {
  echo calculate(1, add: 2, multiply: 3)
  echo calculate(1, multiply: 3, add: 2)  // order doesn't matter
}
```

Rules:
- All **unlabelled** arguments must come before labelled ones
- Labels are optional when calling — the programmer decides what's clearest
- **No performance cost** — no dictionary or runtime overhead

## Label Shorthand Syntax

When a local variable has the same name as a label, the value can be omitted:

```gleam
pub fn main() {
  let quantity = 5.0
  let unit_price = 10.0
  let discount = 0.2

  // Full syntax
  echo calculate_total_cost(quantity: quantity, unit_price: unit_price, discount: discount)

  // Shorthand
  echo calculate_total_cost(quantity:, unit_price:, discount:)
}
```

This shorthand also works for record constructor arguments — see [[custom-types]].
