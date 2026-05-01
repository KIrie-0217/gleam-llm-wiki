---
title: gleam.toml
type: reference
sources:
  - raw/website/documentation/gleam-toml.djot
related:
  - "[[coding-patterns]]"
  - "[[ffi-guide]]"
confidence: high
gleam_version: "1.16"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# gleam.toml

Every Gleam package requires a `gleam.toml` configuration file. Format: [toml.io](https://toml.io/).

## Project Metadata

```toml
name = "my_package"
version = "1.0.0"
description = "A Gleam package"   # required for Hex
licences = ["Apache-2.0"]         # SPDX format, required for Hex
```

## Dependencies

```toml
[dependencies]
gleam_stdlib = ">= 0.44.0 and < 2.0.0"

[dev_dependencies]
gleeunit = ">= 1.0.0 and < 2.0.0"
```

Path dependencies (local):

```toml
[dependencies]
my_other_project = { path = "../my_other_project" }
```

Git dependencies (prefer commit SHA):

```toml
[dependencies]
my_library = { git = "https://github.com/my-project/my-library", ref = "a8b3c5d82" }
```

## Compilation

```toml
gleam = ">= 1.0.0"                # minimum compiler version — set to your project's actual requirement
target = "erlang"                  # default target: "erlang" or "javascript"
internal_modules = ["my_app/internal", "my_app/internal/*"]  # glob patterns
```

The `gleam` key specifies the minimum compiler version required. An error is raised if the compiler version does not satisfy this requirement. Use `gleam fix` (v1.5+) to auto-detect and update this value based on features your code uses. See [[build-tool]] for details.

## Erlang Configuration

```toml
[erlang]
application_start_module = "my_application"
extra_applications = ["inets", "ssl"]
```

## JavaScript Configuration

```toml
[javascript]
typescript_declarations = true
runtime = "node"                   # "node", "deno", or "bun"

[javascript.deno]
allow_hrtime = true
allow_net = ["example.com:443"]
allow_read = ["./database.sqlite"]
```

## Repository

```toml
[repository]
type = "github"                    # github, gitlab, bitbucket, codeberg, etc.
user = "torvalds"
repo = "linux"
```

## Documentation Pages

```toml
[[documentation.pages]]
title = "My Page"
path = "my-page.html"
source = "./path/to/my-page.md"
```

## Tool Config Convention

Keep dev tool config under `[tools.$TOOL_NAME]` instead of separate config files:

```toml
[tools.lustre.dev]
host = "0.0.0.0"

[tools.lustre.build]
minify = true
outdir = "../server/priv/static"
```
