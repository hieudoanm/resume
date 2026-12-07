#!/usr/bin/env bash
#
# resume.sh — regenerate resume.md and resume.pdf from resume.yaml.
#
# Usage:
#   ./resume.sh            # validate + markdown + PDF (custom/mit template)
#   ./resume.sh --pdf      # PDF only
#   ./resume.sh --template <name>   # override template (default: custom/mit)
#
set -euo pipefail

RESUME_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$RESUME_DIR/.." && pwd)"
TEMPLATE="custom/mit"
DO_MD=1
DO_PDF=1

while [[ $# -gt 0 ]]; do
  case "$1" in
    --pdf) DO_MD=0 ;;
    --md) DO_PDF=0 ;;
    -t|--template) TEMPLATE="$2"; shift ;;
    *) echo "unknown arg: $1" >&2; exit 1 ;;
  esac
  shift
done

# Prefer an installed `resume` binary; fall back to cargo run from the repo.
if command -v resume >/dev/null 2>&1; then
  run_resume() { resume "$@"; }
else
  run_resume() { cargo run -q -p resume-cli --manifest-path "$REPO_ROOT/Cargo.toml" -- "$@"; }
fi

cd "$RESUME_DIR"
run_resume validate resume.yaml
[[ $DO_MD -eq 1 ]] && run_resume md -i resume.yaml -o resume.md
[[ $DO_PDF -eq 1 ]] && run_resume pdf -i resume.yaml -o resume.pdf -t "$TEMPLATE"
echo "done → resume.md / resume.pdf ($TEMPLATE)"
