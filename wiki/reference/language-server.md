---
title: Language Server
type: reference
sources:
  - raw/website/documentation/language-server.djot
related:
  - "[[gleam-toml]]"
  - "[[coding-patterns]]"
  - "[[version-history]]"
  - "[[build-tool]]"
confidence: high
gleam_version: "1.12"
source_count: 8
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Language Server

The Gleam language server is included in the `gleam` binary. It provides IDE features via the Language Server Protocol (LSP).

## Editor Setup

| Editor | Setup |
|--------|-------|
| **Gram** | Out of the box |
| **Helix** | Out of the box |
| **Neovim** (0.11+) | `vim.lsp.enable('gleam')` |
| **Neovim** (≤0.10) | `require('lspconfig').gleam.setup({})` via nvim-lspconfig |
| **VS Code** | Install [Gleam plugin](https://marketplace.visualstudio.com/items?itemName=Gleam.gleam) |
| **Zed** | Auto-suggests plugin |
| **Other** | Run `gleam lsp` from workspace root |

For Neovim, install tree-sitter support with `:TSInstall gleam`.

## Features

- Error/warning diagnostics
- Code formatting
- Hover information (constants, imports, functions, patterns, record fields, type annotations)
- Go-to definition (constants, functions, imports, type annotations, variables)
- Go-to type definition
- Find references (functions, arguments, constants, types, variants, variables)
- Code completion with auto-import
- Rename (functions, arguments, constants, types, variants, variables)
- Document symbols
- Signature help
- Code folding

## Code Actions (28+)

Key code actions include:

- **Add annotations** — add type annotations to functions
- **Add missing patterns** — fill in unhandled case patterns
- **Convert to/from pipe** — refactor between pipe and nested call syntax
- **Convert to/from use** — refactor between `use` and callback syntax
- **Extract variable/constant** — extract expressions into named bindings
- **Generate decoder** — generate a decoder for a custom type
- **Generate to-JSON function** — generate JSON serialization
- **Inline variable** — replace variable with its value
- **Remove unused imports** — clean up unused imports
- **Use label shorthand** — convert `field: field` to `field:`

## Security

The language server does not execute code or compile Erlang/Elixir. Opening files is safe.

## Limitations

Cannot build code outside Gleam projects — only formatting is available for standalone files.

## History

The language server has been a primary focus of Gleam development since its introduction:

- **v0.21**: LSP introduced — inline errors, formatting, hover types, go-to definition
- **v0.23**: Rudimentary autocompletion for importable modules
- **v0.28**: Monorepo support (multiple projects in one editor session), real-time analysis on every keystroke, documentation on hover
- **v0.29**: Full autocompletion for module functions, types, and constants
- **v0.31**: Record access in clause guards
- **v0.32**: Code action to remove unused imports
- **v0.34**: HexDocs links appended to hover documentation
- **v1.0**: Identified as immature; primary focus for post-v1 development
- **v1.1**: Autocomplete imports, global goto definition (into dependencies), compilation batching for performance
