#!/usr/bin/env bash
#
# resume.sh — regenerate resume.md and resume.pdf from resume.yaml.
#
# Usage:
#   ./resume.sh                     # all variants (any dir with resume.yaml)
#   ./resume.sh academic            # one variant
#   ./resume.sh industry/data-science --pdf   # nested variant, PDF only
#   ./resume.sh -t <name>           # override template (default: custom/mit)
#
set -euo pipefail

RESUME_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$RESUME_DIR/.." && pwd)"
DO_MD=1
DO_PDF=1
TEMPLATE="custom/mit"
VARIANTS=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --pdf) DO_MD=0 ;;
    --md) DO_PDF=0 ;;
    -t|--template) TEMPLATE="$2"; shift ;;
    all) VARIANTS=(all) ;;
    -*) echo "unknown arg: $1" >&2; exit 1 ;;
    *) VARIANTS+=("$1") ;;
  esac
  shift
done

all_variants() {
  find "$RESUME_DIR" -name resume.yaml -not -path "*/jobs/*" \
    | sed "s|$RESUME_DIR/||; s|/resume.yaml$||" | sort
}

if [[ ${#VARIANTS[@]} -eq 0 || " ${VARIANTS[*]} " == *" all "* ]]; then
  VARIANTS=($(all_variants))
fi

# Prefer an installed `resume` binary; fall back to cargo run from the repo.
if command -v resume >/dev/null 2>&1; then
  run_resume() { resume "$@"; }
else
  run_resume() { cargo run -q -p resume-cli --manifest-path "$REPO_ROOT/Cargo.toml" -- "$@"; }
fi

for variant in "${VARIANTS[@]}"; do
  dir="$RESUME_DIR/$variant"
  [[ -f "$dir/resume.yaml" ]] || { echo "skip $variant: no resume.yaml"; continue; }
  tpl="$TEMPLATE"

  cd "$dir"
  run_resume validate resume.yaml
  [[ $DO_MD -eq 1 ]] && run_resume md -i resume.yaml -o resume.md
  [[ $DO_PDF -eq 1 ]] && run_resume pdf -i resume.yaml -o resume.pdf -t "$tpl"
  echo "done → $variant/resume.md / $variant/resume.pdf ($tpl)"
done
