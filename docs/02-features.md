# 02 — Features

| Feature          | Surface        | Description                              |
| ---------------- | -------------- | ---------------------------------------- |
| init             | CLI            | Scaffold `resume.yaml`                   |
| md               | CLI            | YAML → Markdown                          |
| pdf              | CLI            | YAML → HTML → wkhtmltopdf PDF            |
| validate         | CLI            | Schema validation                        |
| serve            | CLI            | axum HTTP API + OpenAPI/Swagger          |
| mcp              | CLI            | stdio JSON-RPC server                    |
| templates        | core           | 64 minijinja templates (generated)       |
| WASM             | core/@resume/core | Browser editor engine                |
| Editor           | landing/editor | Form-based resume editor (localStorage)  |
| Landing/docs     | landing        | `/`, `/downloads`, `/docs`               |
