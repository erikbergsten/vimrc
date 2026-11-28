---
name: setup-strictdoc
description: >
  Load when the user wants to set up StrictDoc requirements management
  (Markdown syntax, docs/ layout) in a new or existing repository. Creates
  the .venv with strictdoc, docs/ tree with config, starter requirements
  file, and AGENTS.md conventions from the templates in this skill's
  templates/ directory.
---

# Set up StrictDoc in a repository

Scaffold the standard StrictDoc layout in the current repo so the
`draft-requirements` and `design-requirement` skills work there. All file
contents come from `templates/` next to this SKILL.md — copy them, don't
retype them.

## Procedure

1. **Confirm the target.** Use the current working directory as the repo
   root. If `docs/requirements.md` (or any `docs/requirements*.md`) already
   exists, stop and ask the user before touching anything. Ask for the
   project title (default: the repo directory name).

2. **Create the environment:**

   ```bash
   uv venv && uv pip install strictdoc --python .venv/bin/python
   ```

   If `uv` is not installed, fall back to
   `python3 -m venv .venv && .venv/bin/pip install strictdoc`.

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
   .venv/bin/strictdoc format docs/
   .venv/bin/strictdoc export --formats json --config docs/strictdoc_config.py docs/ --output-dir docs/output
   grep -o '"UID": "SYS-[0-9-]*"' docs/output/json/index.json
   ```

   Both commands must succeed; the grep must show the two starter
   requirements (`SYS-001`, `SYS-002`). Fix before reporting.

5. **Report.** List what was created, the commands to validate/export/list,
   and remind the user that `draft-requirements` / `design-requirement` are
   available as soon as `skill_paths` includes the shared skills directory.

## Hard rules

- Never overwrite existing `docs/requirements*.md` or `AGENTS.md` without
  explicit user confirmation.
- Do not modify the templates in place; adapt copies only.
- Keep the layout exactly as templated (`.venv/`, `docs/`,
  `docs/strictdoc_config.py`) — the other skills depend on it.
