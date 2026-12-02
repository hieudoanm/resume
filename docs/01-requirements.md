# 01 — Requirements

## Functional requirements

- **FR-1** `resume init` — write `DEFAULT_RESUME_YAML` scaffold (fails if
  `resume.yaml` exists).
- **FR-2** `resume md` — YAML → Markdown (`-i`/`-o` flags).
- **FR-3** `resume pdf` — render HTML in core → `wkhtmltopdf`
  (`--page-size A4`, zero margins); `-t/--template` selects a template.
- **FR-4** `resume validate` — schema validation of `resume.yaml`.
- **FR-5** `resume serve` — axum HTTP: `POST /api/v1/pdf`, health,
  OpenAPI/Swagger endpoints.
- **FR-6** `resume mcp serve` — stdio JSON-RPC for LLM clients.
- **FR-7** `resume-core` → `wasm32-unknown-unknown`; `@resume/core`
  pnpm package powers the landing `/editor`.
- **FR-8** Template pipeline: 64 minijinja templates generated from Go
  sources via `scripts/convert_templates.py`, verified byte-identical.
- **FR-9** Landing site: `/` landing, `/editor` browser editor,
  `/downloads`, `/docs` → GitHub Pages.

## Non-functional requirements

- **NFR-1** `resume-core` stays pure — no clap, file I/O, or processes;
  wasm32-clean. CLI-only deps (axum, tokio) must not leak into core.
- **NFR-2** Templates are generated — never hand-edit `templates/`; edit
  Go sources + re-run `convert_templates.py`.
- **NFR-3** `cargo fmt`/`clippy -D warnings`/`test --workspace` clean;
  landing `pnpm lint`/`typecheck`/`build` clean.
- **NFR-4** `wkhtmltopdf` required for `pdf`/`serve` PDF output.
- **NFR-5** TS `ResumeData` types mirror `types.rs` (serde `camelCase`).
