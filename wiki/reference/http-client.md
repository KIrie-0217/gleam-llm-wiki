---
title: HTTP Client
type: reference
sources:
  - https://hexdocs.pm/gleam_httpc/
  - https://hexdocs.pm/gleam_http/
related:
  - "[[build-tool]]"
  - "[[results]]"
  - "[[use-expressions]]"
  - "[[pipelines]]"
  - "[[gleam-toml]]"
confidence: high
gleam_version: "1.16"
source_count: 2
created: 2026-04-28
updated: 2026-04-28
last_verified: 2026-04-28
---

# HTTP Client

Gleam splits HTTP into two packages: `gleam_http` (types and request/response builders) and `gleam_httpc` (Erlang-target HTTP client using OTP's built-in `httpc`).

## Setup

Always start with `gleam new`, then add dependencies:

```sh
gleam new my_app
cd my_app
gleam add gleam_http gleam_httpc
```

> **Do not write `gleam.toml` by hand.** `gleam new` generates the correct `gleam_stdlib` version range. Hand-crafting version constraints can cause dependency resolution failures — for example, `gleam_http` v4 requires `gleam_stdlib` v1.0+ features that are incompatible with manually pinned older ranges. See [[build-tool]] for details.

## Minimal GET Request

```gleam
import gleam/http/request
import gleam/httpc
import gleam/int
import gleam/io
import gleam/result

pub fn main() {
  case fetch("https://httpbin.org/get") {
    Ok(body) -> io.println(body)
    Error(error) -> io.println("Error: " <> error)
  }
}

fn fetch(url: String) -> Result(String, String) {
  use req <- result.try(
    request.to(url)
    |> result.map_error(fn(_) { "Invalid URL" }),
  )

  use resp <- result.try(
    httpc.send(req)
    |> result.map_error(fn(_) { "Request failed" }),
  )

  case resp.status {
    200 -> Ok(resp.body)
    status -> Error("Unexpected status: " <> int.to_string(status))
  }
}
```

Key patterns used:
- **[[use-expressions]]** — `use` with `result.try` chains multiple fallible steps without nesting
- **[[pipelines]]** — `|>` for readable request construction
- **[[results]]** — all errors are `Result` values, no exceptions

## Adding Headers

```gleam
let req =
  base_request
  |> request.prepend_header("accept", "application/json")
  |> request.prepend_header("authorization", "Bearer " <> token)
```

## POST with Body

```gleam
import gleam/http

let req =
  base_request
  |> request.set_method(http.Post)
  |> request.set_body("{\"key\": \"value\"}")
  |> request.prepend_header("content-type", "application/json")
```

## Error Types

`httpc.send` returns `Result(Response(String), HttpError)` where `HttpError` is:

| Variant | Meaning |
|---------|---------|
| `InvalidUtf8Response` | Response body is not valid UTF-8 |
| `FailedToConnect(ip4, ip6)` | Connection failed (includes POSIX/TLS details) |
| `ResponseTimeout` | No response within timeout |

For binary responses, use `httpc.send_bits` instead of `httpc.send`.

## Package Architecture

| Package | Role | Target |
|---------|------|--------|
| `gleam_http` | Types (`Request`, `Response`, `Method`), builders, header helpers | All targets |
| `gleam_httpc` | Sends requests using Erlang's `httpc` | Erlang only |
| `gleam_fetch` | Sends requests using JS `fetch` API | JavaScript only |

`gleam_http` is a transitive dependency of `gleam_httpc`, but **add both as direct dependencies** to avoid the "Transitive dependency imported" warning.

## Erlang Configuration

`gleam_httpc` uses Erlang's `inets` and `ssl` applications. If you need to configure them (e.g., for older OTP versions), add to [[gleam-toml]]:

```toml
[erlang]
extra_applications = ["inets", "ssl"]
```

OTP 26+ verifies TLS by default. Older versions may not — consider upgrading or using an alternative client like `hackney`.
