# 10 — Implementation Plan

Delivered phases:

1. **Core** — `ResumeData` types, YAML/JSON load, validation, Markdown,
   minijinja templates, description formatting.
2. **WASM** — `wasm32` exports + `@resume/core` pnpm package.
3. **CLI** — `init`/`md`/`pdf`/`validate`/`serve`/`mcp`.
4. **Templates** — `convert_templates.py` port from Go (64 templates,
   byte-identical).
5. **Site** — landing `/`, `/editor`, `/downloads`, `/docs` → Pages.

Future candidates: more templates, richer validation rules, additional
export formats.
