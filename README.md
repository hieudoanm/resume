# OpenCV

[![CI](https://github.com/hieudoanm/open.cv/actions/workflows/ci.yaml/badge.svg?branch=master)](https://github.com/hieudoanm/open.cv/actions/workflows/ci.yaml?branch=master) [![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Topics: `rust`, `resume`, `cv`, `open-cv`, `cli`, `pdf`, `yaml`, `mcp`, `wasm`, `nextjs`

OpenCV is a Rust CLI/core that renders YAML resumes to Markdown/HTML/PDF,
plus a static Next.js site — landing page at `/`, browser resume editor at
`/editor`, and docs at `/docs`.

![OpenCV — YAML to PDF resume tooling](assets/branding/png/og.png)

**Live demo:** <https://hieudoanm.github.io/open.cv/>

## Screenshots

|                                                                                                  |                                                                            |
| ------------------------------------------------------------------------------------------------ | -------------------------------------------------------------------------- |
| ![Browser resume editor — YAML in, live preview out](packages/landing/screenshots/01-editor.png) | ![Terminal demo — YAML to Markdown/HTML/PDF](assets/demo/png/terminal.png) |
| ![Landing](packages/landing/screenshots/00-home.png)                                             |                                                                            |

## Table of Contents

- [Features](#features)
- [Screenshots](#screenshots)
- [Get Started](#get-started)
- [CLI reference](#cli-reference)
- [Repository layout](#repository-layout)
- [Development](#development)
- [Contributing](#contributing)
- [License](#license)

## Features

- **YAML → PDF** — `resume.pdf` renders your `resume.yaml` through themed
  minijinja HTML templates and `wkhtmltopdf` (A4, zero margins).
- **YAML → Markdown** — `resume.md` for version-controlled, diff-friendly
  resumes.
- **Schema validation** — `open-cv validate` checks `resume.yaml` against the
  camelCase schema before you render.
- **HTTP API** — `open-cv serve` exposes `POST /api/v1/pdf`, health, and
  OpenAPI/Swagger endpoints (axum).
- **MCP server** — `open-cv mcp serve` speaks stdio JSON-RPC for LLM clients.
- **WASM core** — `open-cv-core` compiles to `wasm32-unknown-unknown` and powers
  the landing page's browser editor via the `@open-cv/core` pnpm package.
- **Template pipeline** — templates are generated from the Go implementation's
  sources via `scripts/convert_templates.py` and verified byte-identical.

## Get Started

### Install the CLI

```bash
./scripts/install.sh            # prebuilt release binary → ~/.local/bin
./scripts/install-local.sh      # build from this checkout → ~/.local/bin
```

Or from source:

```bash
cargo build --release -p open-cv-cli
cargo install --path crates/open-cv-cli
```

Requirements for PDF output: [`wkhtmltopdf`](https://wkhtmltopdf.org/) on
`PATH`.

### Try it

```bash
open-cv init                        # writes resume.yaml
$EDITOR resume.yaml
open-cv validate
open-cv md                           # → resume.md
open-cv pdf                          # → resume.pdf (default template)
```

## CLI reference

| Command             | Description                                                            |
| ------------------- | ---------------------------------------------------------------------- |
| `open-cv init`      | Write `resume.yaml` with the default structure (fails if it exists)    |
| `open-cv md`        | Convert `resume.yaml` → `resume.md` (`-i`, `-o`)                       |
| `open-cv pdf`       | Convert `resume.yaml` → `resume.pdf` via a template (`-i`, `-o`, `-t`) |
| `open-cv validate`  | Validate `resume.yaml` against the schema                              |
| `open-cv serve`     | HTTP server on `PORT` (default 8080): `POST /api/v1/pdf`, health, docs |
| `open-cv mcp serve` | MCP server over stdio JSON-RPC                                         |

## Repository layout

```text
crates/
  open-cv-core/     # pure resume logic, wasm32-unknown-unknown compatible
                   # types, YAML/JSON loading, markdown, minijinja templates,
                   # validation, description formatting, WASM exports
  open-cv-cli/      # `open-cv` binary (clap); thin I/O over open-cv-core
packages/
  landing/         # Next.js static site: landing, /editor, /docs
scripts/
  install.sh       # prebuilt release → ~/.local/bin
  install-local.sh # local release build → ~/.local/bin
  convert_templates.py # Go template → minijinja converter
```

- `crates/open-cv-core` — schema (`src/types.rs`, camelCase YAML/JSON), loading
  (`load.rs`), markdown rendering (`markdown.rs`), validation (`validate.rs`),
  minijinja templates (`templates/`, embedded via `build.rs`), WASM exports
  (`wasm.rs`). `packages/landing` consumes it compiled to WASM.
- `crates/open-cv-cli` — clap binary. Commands: `init`, `md`, `pdf`, `validate`,
  `serve` (axum), `mcp` (stdio JSON-RPC).

## Development

Rust workspace:

```bash
cargo build                 # debug build
cargo test --workspace      # unit tests
cargo fmt --all && cargo clippy --workspace --all-targets -- -D warnings
cargo build -p open-cv-core --target wasm32-unknown-unknown
make -C crates/open-cv-core build-wasm   # release wasm -> crates/open-cv-core/pkg
./scripts/install-local.sh              # release build of `open-cv`
```

JS workspace (pnpm — `packages/landing`):

```bash
pnpm install     # also installs husky hooks via the prepare script
pnpm dev         # landing dev server via turbo
pnpm lint && pnpm typecheck && pnpm build   # static export → packages/landing/out
```

Git hooks: `.husky/pre-commit` runs lint-staged (Prettier for web files,
`rustfmt --edition 2021` for `.rs`); `.husky/commit-msg` enforces Conventional
Commits. CI (`.github/workflows/ci.yaml`) runs the Rust quality gate, release
binaries on master, and the landing build + GitHub Pages deploy.

## Contributing

Template rendering is verified byte-identical to the Go implementation —
**do not edit `templates/` by hand**; edit the Go sources and re-run
`scripts/convert_templates.py`. Please read [`AGENTS.md`](AGENTS.md) first.

## License

[MIT](LICENSE)
