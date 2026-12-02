# 00 — Overview

Product vision and scope for `resume`.

- **What it is:** YAML→Markdown/HTML/PDF resume tooling — a Rust
  CLI/core (`resume`) plus a static Next.js site with a browser resume
  editor. Rust port of the Go implementation.
- **Why it exists:** keep a resume in version-controlled YAML, render it
  to any format, edit it in the browser, automate it via CLI/HTTP/MCP.
- **Surfaces:** `crates/resume-core` (pure, wasm32-compatible),
  `crates/resume-cli` (`resume` binary), `packages/landing`
  (`/`, `/editor`, `/downloads`, `/docs`), `scripts/`.
- **Scope boundary:** `resume-core` is pure (no clap, no I/O, no
  processes) so it compiles to `wasm32-unknown-unknown`; PDF shells out
  to `wkhtmltopdf`.
