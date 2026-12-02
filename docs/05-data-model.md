# 05 — Data Model

- **`ResumeData`** — root type in `types.rs`; all section structs use
  serde `camelCase`, matching both the YAML/JSON schema and template
  field names. TS mirror: `packages/landing/src/lib/resume.ts`.
- **Templates** — 64 minijinja templates embedded at compile time;
  `list_templates()`/`render_html(data, name)`; generated — do not edit.
- **Outputs** — `resume.md` (Markdown), `resume.pdf` (via wkhtmltopdf),
  HTML (template render), JSON/YAML serialisations.
- **Editor state** — `localStorage['resume-data']` as YAML.
- **API types** — `POST /api/v1/pdf` takes a JSON `ResumeData` body.
