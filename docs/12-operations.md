# 12 — Operations

See [`04-architecture.md`](04-architecture.md) and per-crate `AGENTS.md`.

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

---

## Build & test

```bash
cargo build && cargo test --workspace
cargo fmt --all -- --check && cargo clippy --workspace --all-targets -- -D warnings
cargo build -p resume-core --target wasm32-unknown-unknown
make -C crates/resume-core build-wasm        # → pkg/ (gitignored)
pnpm --filter @resume/core run build:wasm    # same via pnpm
pnpm install && pnpm lint && pnpm typecheck && pnpm build   # packages/landing
```

## Install

```bash
./scripts/install.sh          # prebuilt release → ~/.local/bin
./scripts/install-local.sh    # build from this checkout → ~/.local/bin
cargo install --path crates/resume-cli
```

PDF output needs `wkhtmltopdf` on `PATH`.

## Regenerate templates

```bash
python3 scripts/convert_templates.py   # from Go sources → templates/
```

## Debugging

- Schema errors: `resume validate` pinpoints them; TS types mirror
  `types.rs`.
- PDF issues: verify `wkhtmltopdf` on PATH; check template name via
  `resume_list_templates()`.
- WASM issues: ensure `await init()` ran; rebuild `pkg/` after core
  changes.
