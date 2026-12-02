# 06 — API Specification

## CLI (`resume`)

- `resume init` — scaffold `resume.yaml`.
- `resume md [-i in.yaml] [-o out.md]`
- `resume pdf [-i in.yaml] [-o out.pdf] [-t template]`
- `resume validate [file]`
- `resume serve [PORT]` (default 8080):
  - `POST /api/v1/pdf` — JSON `ResumeData` → PDF bytes (`?template=`)
  - `GET /api/v1/health`
  - `GET /api/v1/openapi.json`, `GET /api/v1/docs` (Swagger UI)
- `resume mcp serve` — stdio JSON-RPC 2.0 (`initialize`, `tools/list`,
  `tools/call`).

## WASM exports (`resume_*`)

`resume_default`, `resume_empty`, `resume_parse`, `resume_parse_yaml`,
`resume_serialize_yaml`, `resume_serialize_json`, `resume_to_markdown`,
`resume_render_html`, `resume_validate`, `resume_list_templates`,
`resume_format_description` — string-in/string-out; JS callers must
`await init()` once first.

## Site routes

`/` landing, `/editor`, `/downloads`, `/docs` → `/resume` basePath.
