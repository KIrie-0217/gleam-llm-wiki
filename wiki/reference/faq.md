---
title: Frequently Asked Questions
type: reference
sources:
  - raw/website/documentation/frequently-asked-questions.djot
related:
  - "[[coding-patterns]]"
  - "[[ffi-guide]]"
  - "[[gleam-toml]]"
confidence: high
gleam_version: "1.12"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Frequently Asked Questions

## General

**Why "Gleam"?** It rhymes with and is a synonym of "beam" (the Erlang VM name).

**What are Gleam programmers called?** Gleamlins.

**Is Gleam production ready?** Yes — both Gleam and its runtimes (Erlang VM, JavaScript) are mature and battle-tested.

**What does Gleam compile to?** Erlang (BEAM bytecode) or JavaScript.

**Why is the compiler written in Rust?** Switched from an Erlang prototype for static types, refactoring safety, and performance.

## Language Design

**Why no type classes?** They cause confusing errors, hurt cross-language interop, and have high compile/runtime cost without monomorphisation.

**Why no exceptions?** Gleam uses [[results]] for error handling. All errors are values, visible in function signatures.

**Why does division by zero return 0?** No exceptions in Gleam, and no infinity on BEAM. The stdlib provides `Result`-returning division for cases where you need to handle it.

**Is Gleam purely functional?** No — it's impure functional (like OCaml/Erlang) with limited internal effects tracking.

**Is all data immutable?** Yes. All data structures are immutable with structural sharing. Use databases or Erlang ETS for mutable storage.

## Features NOT Planned

Exceptions, extensible variants, function/operator overloading, implicit arguments, nullable values, linear/affine/relevant types, Lisp macros, manual memory management, mutation, OOP, optional arguments, type classes/traits, untagged unions.

## Metaprogramming

Open to proposals that don't hurt readability or compile speed. See [How to add metaprogramming to Gleam](https://lpil.uk/blog/how-to-add-metaprogramming-to-gleam/).

## Interop

**Message passing**: Type-safe message passing is in libraries (`gleam_erlang`, `gleam_otp`), not the core language. This enables both Erlang and JavaScript interop.

**Hot code reloading**: Works but no type checking of upgrades. OTP libraries are optimized for type safety over upgrades.

**Elixir interop**: The build tool supports Elixir compilation. Elixir macros can't be called directly — wrap them in an Elixir module. See [[ffi-guide]].

## Comparisons

| Language | Key Differences |
|----------|----------------|
| **Alpaca** | ML-like, auto-curried, less active |
| **Caramel** | OCaml-based, HKTs |
| **Elixir** | Dynamic/gradual types, macros, larger ecosystem, better BEAM integration |
| **Purerl** | PureScript backend, HKTs/type classes, harder BEAM interop |
| **Rust** | Low-level, native, mutable, much larger language |
