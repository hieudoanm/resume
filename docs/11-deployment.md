# 11 — Deployment

- **CLI:** release binaries via CI on `master` → GitHub Releases;
  `scripts/install.sh` (prebuilt → cargo fallback) and
  `install-local.sh` (build from checkout → `~/.local/bin`).
- **Landing:** `packages/landing` static export → GitHub Pages at
  `/resume` (`basePath`/`assetPrefix`).
- **PDF dep:** `wkhtmltopdf` must be on `PATH` for `pdf`/`serve`.
- **WASM:** `pkg/` is generated (gitignored); CI builds it before the
  landing build.
