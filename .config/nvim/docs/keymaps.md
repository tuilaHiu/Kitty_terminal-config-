# Keymaps — Registry

Locally-defined keymaps. **Update this file in the same change as any keymap add/change/remove.**

> LazyVim's upstream keymaps (leader-based: `<leader>f` find, `<leader>g` git, `<leader>l` LSP, etc.) are extensive and defined upstream — see https://github.com/LazyVim/LazyVim. This file documents **local/custom** keymaps only. Run `:which-key` in nvim to see the full live map.

## Git / diff

| Key | Mode | Action |
|---|---|---|
| `<leader>gd` | n | `DiffviewOpen` — open git diff view |
| `<leader>gD` | n | `DiffviewClose` — close git diff view |
| `<leader>gh` | n | `DiffviewFileHistory` — git file history |
| `<leader>gg` | n | `Snacks.lazygit` — open lazygit TUI (root dir) — **upstream LazyVim default**, requires `~/.local/bin/lazygit` |
| `<leader>gH` | n | `Snacks.picker.git_grep()` — search code in git history |

## Code reading

| Key | Mode | Action |
|---|---|---|
| `<leader>cs` | n | Toggle Aerial symbols outline sidebar |
| `<leader>uD` | n | Toggle dim (focus current scope) |
| `ga` `i` | n | Incoming calls — who calls this function (LSP, upstream) |
| `ga` `o` | n | Outgoing calls — what this function calls (LSP, upstream) |

## Markdown

| Key | Mode | Action |
|---|---|---|
| `<leader>mp` | n | `MarkdownPreviewToggle` — toggle markdown preview |
| `<leader>ms` | n | `MarkdownPreviewStop` — stop markdown preview |
