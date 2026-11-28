---
name: draft-requirements
description: >
  Load when the user wants to turn unstructured text, meeting notes, feature
  ideas, or markdown notes into StrictDoc requirements. Creates requirement
  entries with STATUS Draft in docs/ using StrictDoc Markdown syntax. Also
  load when asked to "add a requirement", "extract requirements from ...",
  or "draft requirements".
---

# Draft requirements from unstructured text

Turn raw notes into traceable StrictDoc requirements with `STATUS: Draft`.
You propose; the user approves. Never set any status other than `Draft`.

## Before you start

Read `docs/AGENTS.md` (syntax reference and conventions) if it is not
already in context. StrictDoc Markdown requirements are a heading plus
`**Field**:` label lines — classic SDoc `[REQUIREMENT]` blocks silently
become plain text.

## Procedure

1. **Read the source.** The user gives you text inline, a path to notes
   (`.md` or plain text), or a topic description. If a path, read the file
   first. If a topic with no notes, ask the user for the intended
   behavior/context rather than inventing scope.

2. **Extract atomic requirements.** From the source, derive candidate
   requirements. Quality bar for each:
   - One testable statement, phrased "The system SHALL ..." (EARS style
     `When ... the system SHALL ...` for conditional behavior).
   - States *what*, not *how*. If a sentence describes a solution, either
     rephrase to the underlying need, or record it in the design notes and
     flag it to the user.
   - Not compound: split "and"/"or" sentences into separate requirements.
   - Add a `**Rationale**:` when the source text explains *why*.

3. **Assign UIDs.** Check existing UIDs by searching `docs/requirements*.md`
   for `**UID**:` lines. Top-level: next free `SYS-NNN`. If the notes
   decompose an existing requirement, use the child scheme `SYS-NNN-X` and
   add a Parent relation.

4. **Write to `docs/`.** Append to `docs/requirements.md` (or create a new
   `docs/requirements-<area>.md`; a new file starts with YAML front matter
   plus an H1 title):

   ```markdown
   ---
   UID: <AREA>-DOC
   Version: 0.1
   ---
   # <Area> Requirements

   ## <Short requirement title>

   **UID**: SYS-003
   **Status**: Draft
   **Statement**: The system SHALL <single testable statement>.
   **Rationale**: <optional, why this exists>
   ```

5. **Validate:**

   ```bash
   .venv/bin/strictdoc format docs/
   ```

   Fix any parse errors. Then confirm the requirements are real (not plain
   text) by exporting and checking the UIDs appear:

   ```bash
   .venv/bin/strictdoc export --formats json --config docs/strictdoc_config.py docs/ --output-dir docs/output
   grep -o '"UID": "SYS-[0-9-]*"' docs/output/json/index.json
   ```

6. **Report.** Summarize: requirements created (UID, title), any statements
   you rephrased or dropped and why, and anything in the notes that looked
   like design rather than requirements. Remind the user that moving
   `Draft` → `Active` is their review decision.

## Hard rules

- Never set `**Status**:` to anything but `Draft`.
- Never edit existing requirements' statements or statuses; add new ones or
  flag requested changes to the user.
- Never invent requirement fields not in `docs/AGENTS.md`.
- Never put `[REQUIREMENT]` blocks in `.md` files.
