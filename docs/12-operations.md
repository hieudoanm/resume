# 12 — Operations

See [`architecture.md`](architecture.md) and per-crate `AGENTS.md`.

- **Template discipline:** `templates/` are generated — edit Go sources,
  run `scripts/convert_templates.py`, verify byte-identical output.
- **Core purity:** keep `resume-core` free of clap/I/O/processes so it
  stays `wasm32-unknown-unknown` clean; CLI-only deps (axum, tokio) must
  not leak in.
- **Schema sync:** TS `ResumeData` (`src/lib/resume.ts`) must mirror
  `types.rs` (serde `camelCase`).
- **wkhtmltopdf:** required for PDF — document the dependency; `serve`
  PDF endpoint inherits it.
- **WASM init:** JS callers must `await init()` before `resume_*` calls.
- **Rollback:** release binaries immutable; template regeneration is
  deterministic.
