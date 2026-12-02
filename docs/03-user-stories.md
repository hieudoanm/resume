# 03 — User Stories

- **As a job seeker**, I want `resume init` + `resume pdf` to produce a
  PDF from YAML. *Acceptance:* `resume.yaml` → `resume.pdf` via
  wkhtmltopdf.
- **As a user**, I want to catch schema errors early. *Acceptance:*
  `resume validate` fails fast on bad `resume.yaml`.
- **As a browser user**, I want a no-install editor. *Acceptance:*
  `/editor` edits YAML/JSON matching the `ResumeData` schema.
- **As a developer**, I want to automate rendering. *Acceptance:*
  `resume serve` exposes `POST /api/v1/pdf`; `resume mcp` for agents.
- **As a maintainer**, I want templates reproducible. *Acceptance:*
  `convert_templates.py` regenerates byte-identical templates.
