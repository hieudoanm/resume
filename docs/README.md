# resume — Product Specification

Product strategy · Functional requirements · Architecture · Data model ·
Delivery roadmap

> This document is the product-strategy source. The normative implementation set
> is [`00`–`12`](#normative-documents). Where this document and the numbered
> documents disagree on implementation detail, the numbered documents govern.

## Normative documents

| #   | Document                                                 | Governs                                                      |
| --- | -------------------------------------------------------- | ------------------------------------------------------------ |
| 00  | [`00-overview.md`](00-overview.md)                       | Product vision and scope                                     |
| 01  | [`01-requirements.md`](01-requirements.md)               | Functional/non-functional requirements                       |
| 02  | [`02-features.md`](02-features.md)                       | User-visible behaviour                                       |
| 03  | [`03-user-stories.md`](03-user-stories.md)               | User goals and acceptance scenarios                          |
| 04  | [`04-architecture.md`](04-architecture.md)               | Crate boundaries, WASM/CLI/HTTP/MCP surfaces                 |
| 05  | [`05-data-model.md`](05-data-model.md)                   | `ResumeData` schema, templates, YAML/JSON/MD/PDF outputs     |
| 06  | [`06-api-specification.md`](06-api-specification.md)     | CLI commands, HTTP API, MCP tools, WASM exports              |
| 07  | [`07-ui-ux-design.md`](07-ui-ux-design.md)               | Editor UX, landing site, PDF themes                          |
| 08  | [`08-tech-stack.md`](08-tech-stack.md)                   | Allowed technologies and dependency policy                   |
| 09  | [`09-testing-strategy.md`](09-testing-strategy.md)       | Test layers, fixtures, acceptance criteria                   |
| 10  | [`10-implementation-plan.md`](10-implementation-plan.md) | Phased delivery plan                                         |
| 11  | [`11-deployment.md`](11-deployment.md)                   | CI, releases, GitHub Pages                                   |
| 12  | [`12-operations.md`](12-operations.md)                   | Operations: monitoring, security, rollback                   |

---

## 1. Product vision

Resume tooling: a Rust CLI/core that renders YAML resumes to
Markdown/HTML/PDF, plus a static Next.js site — landing page, browser
resume editor (`/editor`), and docs (`/docs`). The resume itself renders
at `hieudoanm.github.io`. Rust port of the Go implementation.

## 2. Target users

| Persona        | Primary need                        | Desired outcome                  |
| -------------- | ----------------------------------- | -------------------------------- |
| Job seeker     | Maintain a versioned resume         | Edit YAML → render PDF/MD        |
| Developer      | Automate resume generation          | CLI, HTTP API, MCP, WASM         |

## 3. Scope and priorities

- **P0** — `resume` CLI (init/md/pdf/validate/serve/mcp), `resume-core`
  (WASM-compatible), template pipeline, landing + editor site.
- **P1** — additional templates, richer validation.

## 4. Functional requirements

See [`01-requirements.md`](01-requirements.md).

## 5. User journeys

### Journey A — Author a resume

1. `resume init` → edit `resume.yaml` → `resume validate` →
   `resume pdf`/`resume md`.

### Journey B — Edit in the browser

1. `/editor` → form-based editor → YAML/JSON matching the `ResumeData`
   schema → download/print.

## 6. Application surface

| Surface            | Purpose                                   |
| ------------------ | ----------------------------------------- |
| `crates/resume-core` | Pure resume logic, wasm32-compatible     |
| `crates/resume-cli`  | `resume` binary (clap)                  |
| `packages/landing`   | Next.js site: `/`, `/editor`, `/downloads`, `/docs` |
| `scripts/`           | install.sh, install-local.sh, convert_templates.py |
| `@resume/core`       | pnpm package wrapping the WASM build      |

## 7. Technical architecture

See [`04-architecture.md`](04-architecture.md) and [`architecture.md`](architecture.md).

## 8. Current implementation status

Core + CLI + landing/editor implemented; `serve` (axum) and `mcp`
surfaces present; 64 generated minijinja templates verified
byte-identical to the Go originals; WASM powers the browser editor.

## 9. Non-functional requirements

See [`01-requirements.md`](01-requirements.md).

## 10. Design and UX

See [`07-ui-ux-design.md`](07-ui-ux-design.md).

## 11. Testing strategy

See [`09-testing-strategy.md`](09-testing-strategy.md).

## 12. Deployment

See [`11-deployment.md`](11-deployment.md) and [`12-operations.md`](12-operations.md).

## 13. Contributing

See [`CONTRIBUTING.md`](../CONTRIBUTING.md) and [`AGENTS.md`](../AGENTS.md).

## 14. License

See [LICENSE](../LICENSE) (MIT).
