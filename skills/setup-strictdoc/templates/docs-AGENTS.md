# AGENTS.md — StrictDoc conventions in docs/

Requirements use StrictDoc's **Markdown syntax** (`.md` files, not `.sdoc`).
Everything below has been verified against the installed StrictDoc version;
do not use classic SDoc grammar (`[DOCUMENT]`, `[SECTION]`, `[REQUIREMENT]`
blocks) — in Markdown files it is silently parsed as plain text.

## File layout

- `docs/requirements.md` — functional requirements (split into more
  `requirements*.md` files when it grows).
- `docs/designs/DES-<UID>.md` — design documents, one per requirement.
  Excluded from the StrictDoc scan via `exclude_doc_paths` in
  `docs/strictdoc_config.py`; they are free-form Markdown and must NOT
  contain requirement headings.
- `docs/output/` — generated exports (gitignored, never edit).

## Markdown syntax

A document starts with optional YAML front matter (document metadata),
then an H1 heading (the document title):

```markdown
---
UID: SYS-DOC
Version: 0.1
---
# System Requirements

## <Requirement title>

**UID**: SYS-001
**Status**: Draft
**Statement**: The system SHALL validate all input fields.
```

Front matter keys: `UID`, `Version`, `Date`, `Classification`, `Prefix`,
`Grammar`. In Markdown, document metadata goes in front matter only — a
`[DOCUMENT]` block in the body is `.sdoc` syntax and is silently parsed as
plain text.

Rules:

- A heading becomes a **requirement** when its body contains a `**UID**:`
  and a `**Statement**:` line and only known fields. Otherwise it is a
  section. Give every requirement its own heading.
- The allowed fields are exactly: `**UID**:`, `**Status**:`,
  `**Statement**:`, `**Rationale**:`, `**Comment**:`, `**Tags**:`, and
  `**Relations**:` — nothing else (see Gotchas). All are single-line;
  multi-line values are not supported in Markdown.
- Regular prose between requirements is fine (it becomes free text).
- Headings above the requirement derive the `TITLE` automatically.

### Relations (traceability)

Link child requirements to their parent (parent-child relations are what
make StrictDoc's traceability views work):

```markdown
**UID**: SYS-001-A
**Status**: Draft
**Relations**:
- **Type**: Parent
  **ID**: SYS-001
**Statement**: The login page SHALL ...
```

Allowed keys per relation: `Type`, `ID`, and optional `Role`. `Type` is
`Parent` or `Child` (declare the link on ONE side only — convention here:
on the child).

## Conventions

- **Status vocabulary** (fixed set): `Draft` → `Active` → `Implemented` →
  `Verified`. Never invent other values.
- **Status transitions are human decisions.** Skills create requirements
  as `Draft` only; changing a status to `Active`/`Implemented`/`Verified`
  requires explicit user approval.
- **Status consistency**: a parent requirement is not `Implemented`/`Verified`
  unless all its child requirements are. Children may be `Draft` while the
  parent is `Active`.
- **UID scheme**: top-level requirements `SYS-NNN` (next free number); child
  requirements append a letter: `SYS-001-A`, `SYS-001-B`. Children of children
  continue: `SYS-001-A-1`.
- Requirement statements use **shall** (normative). One requirement = one
  testable statement; avoid "and/or" compound statements. EARS style
  (`When/While ... the system SHALL ...`) is welcome for behavioral
  requirements.
- A requirement states *what* and *why* (use `**Rationale**:`), never *how*
  — implementation detail belongs in the design document.

## Commands

Validate (must pass after every edit; it also reformats tables):

```bash
.venv/bin/strictdoc format docs/
```

Export HTML (traceability views included) or JSON:

```bash
.venv/bin/strictdoc export --formats html --config docs/strictdoc_config.py docs/ --output-dir docs/output
.venv/bin/strictdoc export --formats json --config docs/strictdoc_config.py docs/ --output-dir docs/output
```

## Gotchas

- `[DOCUMENT]` blocks, `[REQUIREMENT]` blocks, `STATEMENT: >>>` multiline
  syntax, and `TITLE:` fields are `.sdoc`-only. They don't error in `.md`
  files — they become invisible plain text. If `strictdoc format` passes
  but a requirement is missing from the export, this is why.
- The document title comes from the H1 heading (front matter has no Title
  key); document metadata (`UID`, `Version`, ...) comes from YAML front
  matter, never from a `[DOCUMENT]` block.
- **Custom fields and grammars are forbidden in this project.** Use only
  the built-in fields (`UID`, `Status`, `Statement`, `Rationale`,
  `Comment`, `Tags`, `Relations`). Do not define a custom grammar in
  `docs/strictdoc_config.py`, do not add a `Grammar:` key to front
  matter, and do not invent fields inline (unknown fields silently
  disqualify a heading from being a requirement). Extra information goes
  in `**Comment**:` or the design document.
