# AGENTS.md

## Requirements in this project

Requirements are managed with **StrictDoc** (a dev dependency in
`pyproject.toml`, run via `make strictdoc`). On a fresh clone, run
`make setup` first to create `.venv/` and install the dev dependencies —
`.venv/` is gitignored and must never be committed. Requirement documents
live in `docs/` as Markdown files
using StrictDoc's Markdown syntax — **not** `.sdoc` files.

Critical rule (easy to get silently wrong): in Markdown documents a
requirement is a *heading plus `**Field**:` label lines*. `SECTION`/`[REQUIREMENT]`
blocks from classic SDoc syntax are parsed as plain text — they look fine but
produce no requirements. Full syntax, conventions and commands: read
`docs/AGENTS.md` before creating or editing anything in `docs/`.

## Workflow

- Drafting requirements from unstructured notes: use the `draft-requirements`
  skill (creates requirements with `STATUS: Draft`).
- Designing a feature and decomposing a requirement into sub-requirements: use
  the `design-requirement` skill (creates a design doc in `docs/designs/` plus
  linked child requirements).

## Validation

After any change to requirement documents, run:

```bash
make strictdoc
```

and fix any reported parse errors.
