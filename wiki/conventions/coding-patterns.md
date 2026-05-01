---
title: Coding Patterns
type: convention
sources:
  - raw/website/documentation/conventions-patterns-anti-patterns.djot
related:
  - "[[naming-conventions]]"
  - "[[anti-patterns]]"
  - "[[results]]"
  - "[[custom-types]]"
  - "[[opaque-types]]"
  - "[[modules-and-imports]]"
confidence: high
gleam_version: "1.16"
source_count: 1
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# Coding Patterns

Recommended patterns from the official Gleam conventions guide.

## Qualified Imports

Always use qualified imports for functions and constants. Types and constructors may be unqualified:

```gleam
import gleam/list
import gleam/string

pub fn reverse(input: String) -> String {
  input |> string.to_graphemes |> list.reverse |> string.concat
}
```

## Type Annotations

Annotate all public function arguments and return types:

```gleam
pub fn calculate_total(amounts: List(Int), service_charge: Int) -> Int {
  int.sum(amounts) * service_charge
}
```

## Use Result for Fallible Functions

Never use `Option` or `panic` for operations that can fail. Use `Error(Nil)` when no extra error info is needed:

```gleam
pub fn first(list: List(a)) -> Result(a, Nil) {
  case list {
    [item, ..] -> Ok(item)
    _ -> Error(Nil)
  }
}
```

## Descriptive Error Types

Design errors around the business domain with contextual fields:

```gleam
pub type NoteBookError {
  NoteAlreadyExists(path: String)
  NoteCouldNotBeCreated(path: String, reason: simplifile.FileError)
  NoteCouldNotBeRead(path: String, reason: simplifile.FileError)
}
```

## Make Invalid States Impossible

Use precise [[custom-types]] instead of optional fields:

```gleam
// Good
pub type Visitor {
  LoggedInUser(id: Int, email: String)
  Guest
}

// Bad — what does Visitor(None, None) mean?
// pub type Visitor { Visitor(id: Option(Int), email: Option(String)) }
```

## Replace Bools with Custom Types

Avoid ambiguity from boolean parameters:

```gleam
pub type Role {
  Student
  Teacher
}

pub type SchoolPerson {
  SchoolPerson(name: String, role: Role)
}
```

## The Sans-IO Pattern

API clients return request/response pairs instead of performing HTTP directly. The caller controls sending:

```gleam
import gleam/http/request.{type Request}
import gleam/json

pub fn create_user_request(name: String) -> Request(String) {
  request.new()
  |> request.set_method(Post)
  |> request.set_host("example.com")
  |> request.set_body(json.to_string(json.object([#("name", name)])))
}
```

This works across both Erlang and JavaScript targets.

## The Builder Pattern

`new()` takes required fields with defaults, then pipeline modifier functions. Can be [[opaque-types]] for validation:

```gleam
pub type Button {
  Button(text: String, colour: String)
}

pub fn new(text text: String) -> Button {
  Button(text:, colour: "pink")
}

pub fn colour(button: Button, value: String) -> Button {
  Button(..button, colour: value)
}
```

## Use Core Libraries

Use `gleam_stdlib`, `gleam_time`, `gleam_http`, `gleam_erlang`, `gleam_otp`, `gleam_javascript` — don't replicate their functionality.

## Comment Liberally

Explain both _what_ and _why_ in comments.

## Tool Config

Keep dev tool config in `gleam.toml` under `[tools.$TOOL_NAME]` — no dedicated config files. See [[gleam-toml]].

## Source Directories

- `src/` — library/app code (can only import from `dependencies` and `src/`)
- `test/` — tests (can import anything)
- `dev/` — dev helpers (can import anything)
