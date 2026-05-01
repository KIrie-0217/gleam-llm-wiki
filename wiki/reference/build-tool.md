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
  - raw/website/posts/convenient-code-actions.djot
  - raw/website/posts/context-aware-compilation.djot
  - raw/website/posts/hello-echo-hello-git.djot
  - raw/website/posts/gleam-javascript-gets-30-percent-faster.djot
  - raw/website/posts/upgrading-hex-security.djot
  - raw/website/posts/javascript-source-maps.djot
related:
  - "[[gleam-toml]]"
  - "[[javascript-target]]"
  - "[[version-history]]"
  - "[[externals]]"
  - "[[standard-library]]"
  - "[[http-client]]"
confidence: high
gleam_version: "1.16"
source_count: 15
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
| `gleam new my_app --template javascript` | Create a JS-targeted project (v1.6+) |
| `gleam build` | Compile the project |
| `gleam run` | Compile and run the `main` function |
| `gleam run --module my/module` | Run a specific module's `main` function |
| `gleam test` | Compile and run tests (default: gleeunit) |
| `gleam check` | Type-check without generating code |
| `gleam dev` | Run development-only code from `dev/` directory (v1.11+) |
| `gleam format` | Format source code |
| `gleam fix` | Auto-migrate deprecated syntax; auto-update `gleam` version constraint (v1.5+) |
| `gleam docs build` | Generate HTML documentation |
| `gleam docs publish` | Publish documentation to HexDocs |
| `gleam export erlang-shipment` | Create self-contained Erlang deployment |
| `gleam export package-information` | Export package metadata as JSON (v1.10+) |

## Why `gleam new` Matters

Always use `gleam new` to create projects — do not write `gleam.toml` by hand. The generated file includes a `gleam_stdlib` version range (e.g., `>= 0.44.0 and < 2.0.0`) that spans both the v0.x and v1.x stdlib series. This wide range lets the dependency solver pick the correct stdlib version for your other dependencies.

**Common pitfall**: manually restricting `gleam_stdlib` to `< 1.0.0` or pinning `gleam_http` to v3 causes compilation failures. `gleam_http` v4+ requires `gleam_stdlib` v1.0+ (where `DecodeError` moved from `gleam/dynamic` to a new location). The solver cannot satisfy both constraints, resulting in cryptic "Unknown module type" errors in dependency code.

The fix is always the same: `gleam new` → `gleam add` → write code. See [[http-client]] for a worked example.

## Dependency Management

```sh
gleam add gleam_json gleam_http   # Add one or more packages
gleam add lustre@1.2.3            # Add with version specifier (v1.3+)
gleam add --dev gleeunit          # Add dev-only dependency
gleam remove gleam_json           # Remove a dependency
gleam update                      # Resolve latest compatible versions
gleam update gleam_json           # Update a specific package (v1.6+)
gleam deps tree                   # Show dependency tree (v1.8+)
gleam deps tree --package lustre  # Show tree for a specific package
gleam deps tree --invert          # Show reverse dependencies
gleam deps outdated               # Show available updates (v1.14+)
```

Dependencies are declared in `gleam.toml` and resolved using the PubGrub algorithm (from Dart's pub). Packages come from the [Hex](https://hex.pm/) package manager. Since v1.12, dependency conflict error messages show clear resolution chains.

```toml
[dependencies]
gleam_json = ">= 1.0.0 and < 2.0.0"
gleam_http = ">= 3.0.0 and < 4.0.0"

[dev_dependencies]
gleeunit = ">= 1.0.0 and < 2.0.0"
```

### Local dependencies

Since v0.30, you can depend on local packages:

```toml
[dependencies]
my_lib = { path = "../my_lib" }
```

### Git dependencies (v1.9+)

```toml
[dependencies]
my_library = { git = "https://github.com/my-project/my-library", ref = "a8b3c5d82" }
```

Always prefer a commit SHA over a branch or tag reference.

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
- **Erlang compilation daemon**: Single persistent VM instance for BEAM bytecode compilation, significantly faster clean builds and CI (since v1.6)
- **Fault tolerant**: Compiler continues past errors, returning all at once (since v1.2); package-level fault tolerance compiles remaining modules even when some fail (since v1.16)
- **Dependency sandboxing**: Each project has isolated dependencies (no virtual environments needed)
- **Erlang precompilation**: Published Hex packages include compiled Erlang, so other BEAM languages can use Gleam packages without the Gleam compiler (since v0.19)

## Publishing

```sh
gleam publish            # Publish to Hex
gleam publish --replace  # Replace a recently published version
gleam hex revert         # Revert a recently published version (v1.2+)
gleam hex owner add      # Add a package owner (v1.16+)
```

Since v1.15, Hex uses **OAuth2 authentication** with MFA for write operations and short-lived tokens. Legacy username/password tokens are auto-revoked.

Since v1.5, `gleam publish` checks that the `gleam` version constraint in `gleam.toml` is correct for features used. Since v1.15, publishing requires a non-default README.

Automatable via `HEXPM_USER`/`HEXPM_PASS` environment variables and `--yes` flag.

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

Since v1.5, the compiler detects when your code uses features requiring a newer version and warns if the constraint is too low. `gleam fix` auto-updates the constraint.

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
- **v1.2**: Fault tolerant compilation; `gleam hex revert`
- **v1.3**: `gleam add` accepts version specifiers
- **v1.5**: `--no-print-progress` flag; version requirement auto-detection
- **v1.6**: Erlang compilation daemon; `gleam update` per-package; `--template javascript`
- **v1.7**: Secure Hex credential handling
- **v1.8**: `gleam deps tree` command
- **v1.9**: `echo` keyword (blocked from publishing); git dependencies
- **v1.10**: `gleam export package-information`
- **v1.11**: `gleam dev` command and `dev/` source directory
- **v1.12**: Improved dependency conflict messages; major update notifications
- **v1.14**: `gleam deps outdated` command
- **v1.15**: Hex OAuth2 authentication; README required for publishing
- **v1.16**: `gleam hex owner add`; package-level fault tolerance
