# 07 — UI/UX Design

- **`/editor`** — form-based editor (`ResumeEditor` shell, per-section
  forms, live `ResumePreview`); state in `localStorage`; produces
  YAML/JSON matching the `ResumeData` schema.
- **Landing** — shared `hieudoanm/*` molecules; light-only `resume`
  DaisyUI theme (teal accent); hero/features/templates/quickstart/CTA.
- **PDF themes** — 64 minijinja templates (generated); default = first
  of `list_templates()`.
- **CLI** — terse; runtime errors → `resume: <err>` on stderr, exit 1;
  clap owns usage errors (exit 2).
