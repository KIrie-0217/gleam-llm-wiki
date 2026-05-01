---
title: JavaScript Target
type: concept
sources:
  - raw/website/posts/v0.16-gleam-compiles-to-javascript.djot
  - raw/website/posts/gleam-v0.17-released.djot
  - raw/website/posts/gleam-v0.19-released.djot
  - raw/website/posts/gleam-v0.22-released.djot
  - raw/website/posts/v0.26-incremental-compilation-and-deno.djot
  - raw/website/posts/v0.34-multi-target-projects.djot
  - raw/website/posts/gleam-v1.1.djot
  - raw/website/posts/supercharged-labels.djot
  - raw/website/posts/context-aware-compilation.djot
  - raw/website/posts/gleam-javascript-gets-30-percent-faster.djot
  - raw/website/posts/no-more-dependency-management-headaches.djot
  - raw/website/posts/formalising-external-apis.djot
  - raw/website/posts/javascript-source-maps.djot
related:
  - "[[externals]]"
  - "[[build-tool]]"
  - "[[gleam-toml]]"
  - "[[bit-arrays]]"
  - "[[custom-types]]"
  - "[[version-history]]"
  - "[[ffi-guide]]"
confidence: high
gleam_version: "1.16"
source_count: 13
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# JavaScript Target

Gleam compiles to both Erlang (BEAM) and JavaScript. The JS target enables browser frontends, serverless functions, CLI tools, and any environment where Node.js, Deno, or Bun runs.

## Configuration

Set the target in `gleam.toml` or use CLI flags:

```toml
# gleam.toml
name = "my_app"
target = "javascript"

[javascript]
runtime = "node"  # or "deno" or "bun"
typescript_declarations = true  # generate .d.ts files
```

```sh
# CLI flags (override gleam.toml)
gleam run --target javascript
gleam test --target javascript --runtime deno
```

## Code Generation

Gleam generates human-readable, pretty-printed JavaScript with no additional runtime. The output is standard ES modules (`.mjs` files) callable from JS/TS like any normal module.

### Custom types → JS classes

Since v0.17, custom types compile to proper JavaScript classes. Since v1.13, a formal external API is provided with `Type$Variant()` constructor functions, `Type$isVariant()` checks, and `Type$field()` accessors. See [[ffi-guide]] for the full API.

```gleam
pub type Cat {
  Cat(name: String, age: Int)
}
```

```javascript
// Pre-v1.13 (internal, may change)
import { Cat } from "./my_module.mjs"
let cat = new Cat("Nubi", 3)

// v1.13+ (stable API)
import { Cat$Cat, Cat$Cat$name } from "./my_module.mjs"
let cat = Cat$Cat("Nubi", 3)
Cat$Cat$name(cat)  // "Nubi"
```

### Prelude exports

The generated `gleam.mjs` prelude exports core types and utilities:

```javascript
import { Result$Ok, Result$Error, List$Empty, List$NonEmpty } from "./gleam.mjs"
Result$Ok(1)
List$NonEmpty(1, List$Empty())
```

## TypeScript Declarations

Since v0.22, Gleam can generate `.d.ts` files for all compiled modules, enabling type-safe interop from TypeScript:

```toml
[javascript]
typescript_declarations = true
```

## Source Maps (v1.16+)

Enable JavaScript source maps to debug Gleam code directly in browser DevTools or Node.js:

```toml
[javascript]
source_maps = true
```

Maps exceptions, breakpoints, and debugger stepping to original `.gleam` source files.

## JSDoc Output (v1.12+)

Gleam documentation comments (`///`) are included in generated JavaScript as JSDoc comments, providing inline documentation in JS/TS editors.

## Module Formats

Gleam generates ES modules (`.mjs`) by default. Since v1.12, CommonJS modules (`.cjs`) are also supported. Since v1.16, `.mts`, `.cts`, `.jsx`, and `.tsx` source file extensions are supported for external files.

## Runtime Support

| Runtime | Since | Config |
|---------|-------|--------|
| Node.js | v0.16 | `runtime = "node"` (default) |
| Deno | v0.26 | `runtime = "deno"` |
| Bun | v1.1 | `runtime = "bun"` |

## Cross-Platform Code

Gleam code is cross-platform by default. When you need target-specific implementations, use the `@external` attribute:

```gleam
// Works on both targets — no external needed
pub fn greet(name: String) -> String {
  "Hello, " <> name <> "!"
}

// Target-specific implementations via @external
@external(erlang, "erlang", "system_time")
@external(javascript, "./time_ffi.mjs", "system_time")
pub fn system_time() -> Int
```

See [[externals]] for full FFI details.

## Multi-Target Projects (v0.34+)

Since v0.34, the compiler tracks target support at the expression level. A package with target-specific dependencies can compile for either target, as long as the code paths actually used support that target. This means libraries can offer features on both targets without forcing consumers to install dependencies for the unused target.

## Differences from Erlang Target

| Feature | Erlang | JavaScript |
|---------|--------|------------|
| Concurrency | BEAM processes, OTP actors | Promises, async/await |
| Bit arrays | Full support | Extensive support — endianness, signed/unsigned, floats, utf8/16/32, `unit` option (some advanced options still Erlang-only) |
| Erlang interop | Direct FFI | Not available |
| JS interop | Not available | Direct FFI |
| Hot code reload | Supported | Not supported |
| Deployment | `gleam export erlang-shipment` | Standard JS bundling |
| Source maps | N/A | Supported (v1.16+) |

## Incremental Compilation

Since v0.26, the JS target benefits from per-module incremental compilation — only changed modules are recompiled (13x faster rebuilds for unchanged code).

## History

- **v0.16**: JavaScript backend introduced (compile-only, no build tool integration)
- **v0.17**: Custom types use JS classes; cross-platform stdlib; conditional compilation
- **v0.19**: JS target integrated into `gleam run` / `gleam test` via build tool
- **v0.21**: Bit string construction on JS target
- **v0.22**: TypeScript declaration generation
- **v0.26**: Deno runtime support, incremental compilation
- **v0.32**: Bit array constants on JS target
- **v0.34**: Multi-target projects with per-expression tracking
- **v1.1**: Bun runtime support, dead code elimination improvements
- **v1.3**: `/* @__PURE__ */` annotations for bundler tree-shaking
- **v1.4**: Bit array endianness, signed/unsigned, floats, utf8 on JS
- **v1.5**: Bit array byte-alignment errors at compile-time
- **v1.6**: Bit array creation 2–40x faster; unsafe integer warnings
- **v1.9**: Non-byte-aligned bit arrays; faster list pattern matching (2x)
- **v1.10**: Bit array `unit` option, 16-bit floats; IIFE removal
- **v1.11**: ~30% faster JS via decision tree pattern matching; UTF-16/UTF-32 bit arrays
- **v1.12**: JSDoc output; CommonJS module support (`.cjs`)
- **v1.13**: Formal external API (`Type$Variant()` functions)
- **v1.16**: JavaScript source maps; faster string pattern matching; `.mts`/`.cts`/`.jsx`/`.tsx` support
