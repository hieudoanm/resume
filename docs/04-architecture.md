# 04 — Architecture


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

---

## Crates

| Crate          | Role                                              |
| -------------- | ------------------------------------------------- |
| `resume-core`  | Pure resume logic; rlib + cdylib (wasm32-clean)   |
| `resume-cli`   | Thin `resume` binary (clap + axum + mcp)          |

## `resume-core` modules

- `types.rs` — `ResumeData` + sections (serde camelCase).
- `load.rs` — YAML/JSON parse, `DEFAULT_RESUME_YAML`.
- `markdown.rs` — `to_markdown`.
- `templates.rs` + `templates/` + `build.rs` — 64 embedded minijinja
  templates; `list_templates()`/`render_html()`.
- `validate.rs` — fail-fast schema validation.
- `description.rs` — `{{description}}` helper (escaped, `<br>`, `•`).
- `wasm.rs` — `#[wasm_bindgen]` string-in/string-out exports.

## Surfaces

- CLI: `init`/`md`/`pdf`/`validate`/`serve`/`mcp`.
- HTTP: axum `POST /api/v1/pdf` + OpenAPI/Swagger.
- MCP: stdio JSON-RPC.
- WASM: `@resume/core` powers `packages/landing/src/app/editor`.

## Key decisions

- **Pure core:** no I/O in `resume-core` → single source of truth shared
  by CLI, HTTP, MCP and the browser editor.
- **Generated templates:** Go sources → `convert_templates.py` →
  byte-identical minijinja templates; never hand-edit.
- **wkhtmltopdf at the edge:** core renders HTML; the CLI/`serve` shells
  out for PDF — keeps core wasm-clean.
