---
title: Opaque Types
type: concept
sources:
  - raw/language-tour/src/content/chapter5_advanced_features/lesson00_opaque_types/en.html
related:
  - "[[custom-types]]"
  - "[[modules-and-imports]]"
confidence: high
gleam_version: "1.16"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Opaque Types

Opaque types are [[custom-types]] where the type is public but its constructors are **private**. Other modules cannot construct or pattern match on them.

## Smart Constructors

Use opaque types to enforce invariants:

```gleam
pub opaque type PositiveInt {
  PositiveInt(inner: Int)
}

pub fn new(i: Int) -> PositiveInt {
  case i >= 0 {
    True -> PositiveInt(i)
    False -> PositiveInt(0)
  }
}

pub fn to_int(i: PositiveInt) -> Int {
  i.inner
}

pub fn main() {
  echo to_int(new(1))   // 1
  echo to_int(new(-1))  // 0
}
```

Within the defining module, the type works like any other custom type. Outside the module, values can only be created through the exported functions, guaranteeing the invariant holds.

See also the builder pattern in [[coding-patterns]].
