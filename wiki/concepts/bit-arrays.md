---
title: Bit Arrays
type: concept
sources:
  - raw/language-tour/src/content/chapter3_data_types/lesson09_bit_arrays/en.html
related:
  - "[[primitive-types]]"
  - "[[externals]]"
  - "[[javascript-target]]"
confidence: high
gleam_version: "1.16"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Bit Arrays

Bit arrays represent sequences of bits with convenient syntax for constructing and manipulating binary data.

## Basic Syntax

```gleam
pub fn main() {
  echo <<3>>                    // 8-bit int: 00000011
  echo <<3>> == <<3:size(8)>>   // True
  echo <<6147:size(16)>>        // 16-bit int
  echo <<"Hello, Joe!":utf8>>   // UTF-8 encoded text
}
```

## Segment Options

Each segment can have options separated by dashes:

| Option | Description | Default |
|--------|-------------|---------|
| `size` | Size in `unit`s | varies |
| `unit` | Bits per size unit | 1 |
| `int` | Integer segment | 8 bits |
| `float` | Float segment | 64 bits |
| `bits` | Nested bit array (any size) | — |
| `bytes` | Nested byte-aligned bit array | — |
| `utf8`, `utf16`, `utf32` | Encoded text | — |
| `big`, `little`, `native` | Endianness | big |
| `signed`, `unsigned` | Signedness | unsigned |

Example: `x:unsigned-little-size(2)`

## Concatenation

```gleam
pub fn main() {
  let first = <<4>>
  let second = <<2>>
  echo <<first:bits, second:bits>>
}
```

## JavaScript Target Support

Bit array support on the JavaScript target has improved significantly since v1.4:

| Feature | JS Support | Since |
|---------|-----------|-------|
| Construction / concatenation | ✅ | v0.21 |
| Constants | ✅ | v0.32 |
| `big` / `little` endianness | ✅ | v1.4 |
| `signed` / `unsigned` | ✅ | v1.4 |
| 32/64-bit `float` | ✅ | v1.4 |
| `utf8` | ✅ | v1.4 |
| `utf16` / `utf32` | ✅ | v1.11 |
| `unit` option | ✅ | v1.10 |
| 16-bit `float` | ✅ | v1.10 |
| Non-byte-aligned segments | ✅ | v1.9 |
| Dynamic-sized pattern segments | ✅ | v1.9 |
| Compile-time byte-alignment errors | ✅ | v1.5 |

Performance: bit array creation is 2–40x faster on JS since v1.6. Some advanced Erlang-specific options may still be unavailable. See [[javascript-target]] for details.
