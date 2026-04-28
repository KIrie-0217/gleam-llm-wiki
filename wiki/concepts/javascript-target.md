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
related:
  - "[[externals]]"
  - "[[build-tool]]"
  - "[[gleam-toml]]"
  - "[[bit-arrays]]"
  - "[[custom-types]]"
  - "[[version-history]]"
confidence: high
gleam_version: "1.1"
source_count: 7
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
runtime = "nodejs"  # or "deno" or "bun"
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

Since v0.17, custom types compile to proper JavaScript classes:

```gleam
pub type Cat {
  Cat(name: String, age: Int)
}
```

Generates a `Cat` class that can be imported and constructed from JavaScript:

```javascript
import { Cat } from "./my_module.mjs"
let cat = new Cat("Nubi", 3)
```

### Prelude exports

The generated `gleam.mjs` prelude exports core types and utilities:

```javascript
import { Ok, Error, List, inspect } from "./gleam.mjs"
new Ok(1)
List.fromArray([1, 2, 3])
inspect(someValue)  // Gleam syntax string representation
```

## TypeScript Declarations

Since v0.22, Gleam can generate `.d.ts` files for all compiled modules, enabling type-safe interop from TypeScript:

```toml
[javascript]
typescript_declarations = true
```

## Runtime Support

| Runtime | Since | Config |
|---------|-------|--------|
| Node.js | v0.16 | `runtime = "nodejs"` (default) |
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
| Bit arrays | Full support | Full support (since v0.21+) |
| Erlang interop | Direct FFI | Not available |
| JS interop | Not available | Direct FFI |
| Hot code reload | Supported | Not supported |
| Deployment | `gleam export erlang-shipment` | Standard JS bundling |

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
