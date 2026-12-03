---
name: nvim-remote
description: Load only when the user explicitly asks to interact with their running Neovim (open, rearrange, or inspect files in it) via the listener socket /tmp/nvim.sock. Never drive Neovim proactively.
---

# Driving the user's Neovim

The user runs a Neovim instance with a listener socket. Use this skill only
when the user explicitly asks to open, rearrange, or inspect files in their
editor — drive it through the socket instead of telling them to do it
manually.

- Socket: `/tmp/nvim.sock` (started with `nvim --listen /tmp/nvim.sock`)
- Check it is alive: `nvim --server /tmp/nvim.sock --remote-expr 'v:servername'`

## Portable remote flags (work across Neovim versions/machines)

- `nvim --server /tmp/nvim.sock --remote-expr 'expr'` — evaluate a Vimscript
  expression, prints the result (use for inspection/verification)
- `nvim --server /tmp/nvim.sock --remote-send 'keys'` — send keystrokes,
  e.g. `':tabnew file<CR>'` (use `<CR>` for Enter)
- `nvim --server /tmp/nvim.sock --remote-tab file` — open file in a new tab
- Do NOT use `--remote-ex` — it does not exist in Neovim (use `--remote-expr`)

## Conventions

- Open requested files in a **new tab** (`tabnew`). Do not open in a new
  window in the current tab unless specifically asked.
- When several files are requested, put them as splits in that one new tab.
- Preferred multi-file layout: never use more than two columns. Put one file
  full-height in the left column and stack the remaining files vertically in
  the right column (e.g. readme.md left; tmux.conf above tmux.md on the
  right).
- If the editor is narrower than 160 columns (`&columns < 160`), use a single
  column only: stack all files vertically with `split`, no side-by-side
  vsplits.
- After rearranging windows, verify with
  `--remote-expr 'string(winlayout())'` rather than assuming.
