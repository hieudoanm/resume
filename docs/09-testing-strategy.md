# 09 — Testing Strategy

- **Rust tests** — `cargo test --workspace`; `resume-core` unit tests
  for parse/validate/render/markdown/wasm exports.
- **Template parity** — templates verified byte-identical to the Go
  implementation (the regression contract).
- **WASM** — `pnpm --filter @resume/core run build:wasm` verifies the
  browser build.
- **Landing** — `pnpm lint`/`typecheck`/`build` (static export → `out/`).
- **Gates** — `cargo fmt --all -- --check`, `cargo clippy --workspace
  --all-targets -- -D warnings`.
- **Acceptance:** `cargo test --workspace` green; `resume pdf` produces
  a PDF from `resume.yaml`.
