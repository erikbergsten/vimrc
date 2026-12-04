---
name: setup-strictdoc
description: >
  Load when the user wants to set up StrictDoc requirements management
  (Markdown syntax, docs/ layout) in a new or existing repository. Adds
  strictdoc as a dev dependency in pyproject.toml, adds make targets to the
  Makefile, creates the docs/ tree with config, starter requirements file,
  and AGENTS.md conventions from the templates in this skill's templates/
  directory.
---

# Set up StrictDoc in a repository

Scaffold the standard StrictDoc layout in the current repo so the
`draft-requirements` and `design-requirement` skills work there. All file
contents come from `templates/` next to this SKILL.md — copy them, don't
retype them.

The strictdoc binary is never committed to git: it is declared as a dev
dependency in `pyproject.toml` and installed into a local, gitignored
`.venv/` via `make setup` on each machine. Only `pyproject.toml`, the
`Makefile`, and the `docs/` tree are shareable.

## Procedure

1. **Confirm the target.** Use the current working directory as the repo
   root. If `docs/requirements.md` (or any `docs/requirements*.md`) already
   exists, stop and ask the user before touching anything. Ask for the
   project title (default: the repo directory name).

2. **Declare strictdoc as a dev dependency and add make targets:**

   a. If `pyproject.toml` exists, read it and add `"strictdoc>=0.32"` to the
      `dev` list under `[project.optional-dependencies]` (create that table
      if the file has no optional-dependencies yet). Do not disturb existing
      entries. If no `pyproject.toml` exists, create a minimal one:

      ```toml
      [build-system]
      requires = ["setuptools>=68"]
      build-backend = "setuptools.build_meta"

      [project]
      name = "<repo-dir-name>"
      version = "0.1.0"
      requires-python = ">=3.10"

      [project.optional-dependencies]
      dev = [
          "strictdoc>=0.32",
      ]

      [tool.setuptools]
      packages = []
      ```

   b. If a `Makefile` exists, read it and append the targets below unless
      they already exist (check with
      `grep -E '^(setup|strictdoc|strictdoc-export):' Makefile`; add the
      target names to the existing `.PHONY` line if there is one). Otherwise
      create a `Makefile` with them:

      ```make
      .PHONY: setup strictdoc strictdoc-export

      setup: ## Create .venv and install dev dependencies (incl. strictdoc)
      	uv venv && uv pip install -e ".[dev]"

      strictdoc: ## Format/validate StrictDoc requirement docs
      	.venv/bin/strictdoc format docs/

      strictdoc-export: ## Export requirements to docs/output/ (html + json)
      	.venv/bin/strictdoc export --formats html --config docs/strictdoc_config.py docs/ --output-dir docs/output
      	.venv/bin/strictdoc export --formats json --config docs/strictdoc_config.py docs/ --output-dir docs/output
      ```

   c. Ensure `.venv/` is gitignored at the repo root: append `.venv/` to
      `.gitignore` if it is not already listed (create `.gitignore` if
      missing). The `.venv/` must never be committed.

   d. Create the environment on this machine:

      ```bash
      make setup
      ```

      If `uv` is not installed, fall back to
      `python3 -m venv .venv && .venv/bin/pip install -e ".[dev]"`.

3. **Copy the templates** (read each from this skill's `templates/`, write
   to the repo):

   | Template | Destination |
   |---|---|
   | `templates/AGENTS.md` | `AGENTS.md` (repo root) |
   | `templates/docs-AGENTS.md` | `docs/AGENTS.md` |
   | `templates/strictdoc_config.py` | `docs/strictdoc_config.py` |
   | `templates/requirements.md` | `docs/requirements.md` |
   | `templates/gitignore` | `docs/.gitignore` |

   In the copied `docs/strictdoc_config.py`, replace `<PROJECT>` in
   `project_title` with the project title from step 1.

4. **Validate:**

   ```bash
   make strictdoc
   make strictdoc-export
   grep -o '"UID": "SYS-[0-9-]*"' docs/output/json/index.json
   ```

   Both make targets must succeed; the grep must show the two starter
   requirements (`SYS-001`, `SYS-002`). Fix before reporting.

5. **Report.** List what was created/changed (`pyproject.toml`, `Makefile`,
   `.gitignore`, `docs/` tree, `AGENTS.md`), and tell the user that on a
   fresh clone the only setup command is `make setup` (then `make strictdoc`
   / `make strictdoc-export`). Remind them that `draft-requirements` /
   `design-requirement` are available as soon as `skill_paths` includes the
   shared skills directory.

## Hard rules

- Never overwrite existing `docs/requirements*.md`, `AGENTS.md`,
  `pyproject.toml`, or `Makefile` without explicit user confirmation —
  merge into them (add the dependency entry / make targets) instead.
- Do not modify the templates in place; adapt copies only.
- Keep the `docs/` layout exactly as templated (`docs/`,
  `docs/strictdoc_config.py`) — the other skills depend on it. `.venv/` is
  local-only and must stay gitignored.
