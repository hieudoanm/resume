# 08 — Tech Stack

| Layer        | Technology                                       |
| ------------ | ------------------------------------------------ |
| Core         | Rust — pure lib, `wasm32-unknown-unknown` clean  |
| Rendering    | minijinja templates (64, generated from Go)      |
| CLI          | `resume-cli` — clap, axum (`serve`), tokio       |
| PDF          | `wkhtmltopdf` subprocess (external dep)          |
| MCP          | stdio JSON-RPC 2.0                               |
| WASM         | `wasm-bindgen` → `@resume/core` pnpm package     |
| Landing      | Next.js 16 static export, Tailwind v4 + DaisyUI 5 |
| Monorepo     | Cargo workspace + pnpm workspace                 |
| CI           | GitHub Actions: Rust gate, releases, Pages       |
