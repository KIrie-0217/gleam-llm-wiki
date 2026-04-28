---
title: Bit Arrays
type: concept
sources:
  - raw/language-tour/src/content/chapter3_data_types/lesson09_bit_arrays/en.html
related:
  - "[[primitive-types]]"
  - "[[externals]]"
confidence: high
gleam_version: "1.12"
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

## JavaScript Limitations

Bit array support is limited when compiling to JavaScript. Full support is planned for future versions.
