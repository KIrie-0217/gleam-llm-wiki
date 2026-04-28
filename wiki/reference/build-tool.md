---
title: Build Tool
type: reference
sources:
  - raw/website/posts/gleam-v0.18-released.djot
  - raw/website/posts/gleam-v0.19-released.djot
  - raw/website/posts/gleam-v0.22-released.djot
  - raw/website/posts/gleam-v0.23-released.djot
  - raw/website/posts/v0.26-incremental-compilation-and-deno.djot
  - raw/website/posts/v0.28-monorepos-fast-maps-and-more.djot
  - raw/website/posts/v0.30-local-dependencies-and-enhanced-externals.djot
  - raw/website/posts/v0.34-multi-target-projects.djot
  - raw/website/posts/gleam-v1.1.djot
related:
  - "[[gleam-toml]]"
  - "[[javascript-target]]"
  - "[[version-history]]"
  - "[[externals]]"
  - "[[standard-library]]"
confidence: high
gleam_version: "1.1"
source_count: 9
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Build Tool

The Gleam build tool is built into the `gleam` binary — no separate installation needed. It handles project creation, compilation, testing, dependency management, and deployment.

## Core Commands

| Command | Description |
|---------|-------------|
| `gleam new my_app` | Create a new project (initializes git, sets version to `1.0.0`) |
| `gleam new my_app --template app` | Create an OTP application project |
| `gleam build` | Compile the project |
| `gleam run` | Compile and run the `main` function |
| `gleam run --module my/module` | Run a specific module's `main` function |
| `gleam test` | Compile and run tests (default: gleeunit) |
| `gleam check` | Type-check without generating code |
| `gleam format` | Format source code |
| `gleam fix` | Auto-migrate deprecated syntax |
| `gleam docs build` | Generate HTML documentation |
| `gleam docs publish` | Publish documentation to HexDocs |

## Dependency Management

```sh
gleam add gleam_json gleam_http   # Add one or more packages
gleam add --dev gleeunit          # Add dev-only dependency
gleam remove gleam_json           # Remove a dependency
gleam update                      # Resolve latest compatible versions
```

Dependencies are declared in `gleam.toml` and resolved using the PubGrub algorithm (from Dart's pub). Packages come from the [Hex](https://hex.pm/) package manager.

```toml
[dependencies]
gleam_json = ">= 1.0.0 and < 2.0.0"
gleam_http = ">= 3.0.0 and < 4.0.0"

[dev-dependencies]
gleeunit = ">= 1.0.0 and < 2.0.0"
```

### Local dependencies

Since v0.30, you can depend on local packages:

```toml
[dependencies]
my_lib = { path = "../my_lib" }
```

### Elixir dependencies

Since v0.23, the build tool can compile Elixir dependencies from Hex. Since v0.24, `.ex` files in `src/` are compiled automatically.

### Erlang dependencies

The build tool compiles rebar3-based Erlang dependencies. Since v1.1, legacy rebar (non-rebar3) packages are also supported.

## Target and Runtime

```sh
gleam run --target javascript --runtime deno
gleam test --target erlang
gleam check --target javascript
```

See [[javascript-target]] for JS-specific configuration and [[gleam-toml]] for `gleam.toml` settings.

## Compilation

- **Incremental**: Only changed modules are recompiled (since v0.26 — 130x faster on Erlang, 13x on JS)
- **Checksum-based caching**: Avoids recompilation when file content hasn't changed, even across git branch switches (since v0.28)
- **Dependency sandboxing**: Each project has isolated dependencies (no virtual environments needed)
- **Erlang precompilation**: Published Hex packages include compiled Erlang, so other BEAM languages can use Gleam packages without the Gleam compiler (since v0.19)

## Publishing

```sh
gleam publish        # Publish to Hex
gleam publish --replace  # Replace a recently published version
```

Automatable via `HEXPM_USER`/`HEXPM_PASS` environment variables and `--yes` flag.

Since v0.33, publishing prompts for confirmation on `0.x.x` versions and `gleam_`-prefixed package names.

## Deployment

```sh
gleam export erlang-shipment
```

Creates a self-contained directory of compiled Erlang bytecode that can run without Gleam installed. For JavaScript deployment, use standard JS bundling tools.

## Monorepo Support

Since v0.28, the language server supports multiple Gleam projects in a single editor session. Since v0.34, commands work from any subdirectory within a project.

## Minimum Gleam Version

Since v0.30, you can specify a minimum Gleam version in `gleam.toml`:

```toml
gleam = ">= 1.0.0"
```

## History

- **v0.18**: Build tool introduced (replaces rebar3/mix for Gleam projects)
- **v0.19**: JavaScript target support in `gleam run`/`gleam test`
- **v0.21**: `gleam add` supports multiple packages
- **v0.22**: `gleam export erlang-shipment`, automated publishing
- **v0.23**: Elixir dependency support, `gleam update`
- **v0.26**: Incremental compilation, Deno runtime
- **v0.27**: `gleam fix` command for syntax migration
- **v0.28**: Monorepo support, `gleam run --module`, checksum caching
- **v0.30**: Local dependencies, `gleam remove`, minimum version constraint
- **v0.34**: Multi-target projects, commands work from subdirectories
- **v1.1**: Bun runtime, legacy rebar support, clearer version constraints
