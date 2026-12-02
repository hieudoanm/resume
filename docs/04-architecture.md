# 04 — Architecture

See [`architecture.md`](architecture.md) for details.

- **`crates/resume-core`** — pure library: `types.rs` (`ResumeData` +
  sections, serde camelCase), `load.rs` (YAML/JSON parse +
  `DEFAULT_RESUME_YAML`), `markdown.rs`, `templates.rs` + `templates/`
  (64 minijinja templates embedded via `build.rs`), `validate.rs`,
  `description.rs`, `wasm.rs` (`#[wasm_bindgen]` exports).
- **`crates/resume-cli`** — thin clap binary: `init`, `md`, `pdf`,
  `validate`, `serve` (axum), `mcp` (stdio JSON-RPC). PDF renders HTML
  in core then shells to `wkhtmltopdf` (`pdf.rs`).
- **`packages/landing`** — Next.js static export; `/editor` uses
  `@resume/core` (WASM) for live preview + YAML/JSON (de)serialisation.
- **`scripts/convert_templates.py`** — regenerates `templates/` from the
  Go sources.

## Data flow

```
resume.yaml ──► resume-core (parse/validate/render)
                    │ md / html / pdf(wkhtmltopdf)
                    ▼
        CLI / HTTP API / MCP / WASM (@resume/core)
                    │
                    ▼
        landing /editor (browser, localStorage 'resume-data')
```
