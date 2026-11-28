---
name: design-requirement
description: >
  Load when the user asks to design a requirement or feature, create a design
  document, decompose a requirement into sub-requirements, or plan the
  implementation of a requirement. Produces a design doc in docs/designs/ plus
  child requirements linked via Parent relations.
---

# Design a requirement and decompose it

Take an approved (`Active`) requirement and produce: a design document
stating *how* to implement it, and child requirements breaking it into
implementable, traceable pieces. Requirements state what/why; the design
document states how.

## Before you start

Read `docs/AGENTS.md` (syntax reference and conventions) if not already in
context.

## Procedure

1. **Load the requirement.** Find it by UID by searching
   `docs/requirements*.md` for the UID. Read the full entry (statement,
   rationale, relations).

2. **Gate on status.** The requirement should be `Active`. If it is `Draft`,
   tell the user that design normally happens after review and confirm
   they want to proceed. If it already has child requirements, ask whether
   to extend the existing design or rework it; do not silently duplicate
   children.

3. **Write the design document** to `docs/designs/DES-<UID>.md`
   (e.g. `DES-SYS-001.md`). Free-form Markdown, must start with an H1.
   `docs/designs/` is excluded from the StrictDoc scan, so quote requirement
   text freely. Cover, as applicable:

   - **Overview** — the requirement restated, plus context.
   - **Chosen approach** — the design decision, concretely.
   - **Alternatives considered** — and why they were rejected.
   - **Interfaces / data** — API surfaces, data structures, storage changes.
   - **Risks / open questions** — flagged for the user.
   - **Decomposition** — the list of child requirements with a one-line
     rationale each.

4. **Create the child requirements** in `docs/requirements*.md`, each an
   atomic, testable statement, with `STATUS: Draft` and a Parent relation:

   ```markdown
   ## <Child requirement title>

   **UID**: SYS-001-A
   **Status**: Draft
   **Relations**:
   - **Type**: Parent
     **ID**: SYS-001
   **Statement**: The system SHALL ...
   ```

   Rules: child UIDs are `<parent-UID>-X` in order (`-A`, `-B`, ...);
   sub-children continue (`SYS-001-A-1`). Declare the relation on the child
   only. Aim for the smallest set of children that covers the parent —
   typically 2–6; do not pad.

5. **Validate** (replace `<UID>` with the parent requirement's UID):

   ```bash
   .venv/bin/strictdoc format docs/
   .venv/bin/strictdoc export --formats json --config docs/strictdoc_config.py docs/ --output-dir docs/output
   grep -o "<UID>-[A-Z]" docs/output/json/index.json
   ```

   All new child UIDs must appear in the export. Then verify the
   traceability link landed in the graph (the DEEP-TRACE export lists each
   parent with its children):

   ```bash
   .venv/bin/strictdoc export --formats html --config docs/strictdoc_config.py docs/ --output-dir docs/output
   grep -l "<UID>" docs/output/html/docs/*DEEP-TRACE.html
   ```

6. **Report.** Summarize: design decision and key alternatives, the child
   requirements created (UID, title), open questions, and which parts of
   the design are assumptions the user should confirm. Children are
   `Draft` — say explicitly that promoting them (or the parent) to
   `Active` is the user's review decision.

## Hard rules

- Children always `**Status**: Draft`; never modify the parent's status or
  statement.
- Requirements describe what/why; implementation detail stays in the
  design doc — do not copy design prose into `**Statement**:` lines.
- Never write design documents inside `docs/requirements*.md`, and never
  put requirement headings in `docs/designs/` files.
- Never invent fields or statuses beyond `docs/AGENTS.md`.
