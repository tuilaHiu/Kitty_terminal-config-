# Plugins — Registry

Live inventory of active plugins. **Update this file in the same change as any plugin add/remove/disable/re-spec.**

> LazyVim ships a large set of defaults (telescope, treesitter, mason, which-key, noice, etc.). Those are managed upstream — see https://github.com/LazyVim/LazyVim. This file documents **custom/local** plugins plus any local overrides that matter.

## Git & diff

### gitsigns.nvim
- **Spec**: `lua/plugins/git.lua`
- **Purpose**: inline git diff signs + per-line blame while reading code.
- **Key local opts**: `current_line_blame = true`; custom signs `+` / `~` / `_` / `‾` (add/change/delete/topdelete).

### diffview.nvim
- **Spec**: `lua/plugins/git.lua`
- **Purpose**: full diff view between branches/commits + file history — the main "read diffs" tool.
- **Deps**: plenary.nvim.
- **Keymaps**: `<leader>gd` open, `<leader>gD` close, `<leader>gh` file history.

### lazygit (binary — via LazyVim upstream, no local plugin)
- **Source**: not a local plugin. LazyVim ships the integration through `Snacks.lazygit` (upstream), keymap `<leader>gg`.
- **Binary**: installed at `~/.local/bin/lazygit` (v0.63.1, 2026-07-15). If the binary is missing, `<leader>gg` errors — reinstall to `~/.local/bin` (in PATH).
- **Purpose**: full git TUI — stage specific files + type a commit message (the VS Code **Source Control** replacement), plus branch/worktree, rebase, and history browsing.
- **Keymaps**: `<leader>gg` open lazygit (root dir).

### Git history search (snacks picker)
- **Spec**: `lua/plugins/git-history.lua`
- **Purpose**: search code in git history (`git log -S` equivalent) — answers "when was this code first introduced or last changed".
- **Keymaps**: `<leader>gH` → `Snacks.picker.git_grep()` (search across commit history).

## Code reading & navigation

### Aerial (symbols outline)
- **Spec**: `lua/plugins/callgraph.lua`
- **Source**: LazyVim extra `lazyvim.plugins.extras.editor.aerial`.
- **Purpose**: sidebar showing tree of functions/classes/structs in the current file — the VS Code Outline panel replacement.
- **Keymaps**: `<leader>cs` toggle aerial sidebar (overrides Trouble symbols). `<leader>ss` LSP symbols picker.

### LSP call hierarchy
- **Source**: built into Snacks picker (upstream LazyVim), no local config needed.
- **Purpose**: trace who calls this function (`ga` + `i` = incoming) and what this function calls (`ga` + `o` = outgoing).
- **Requires**: LSP server with `callHierarchy` support (tsserver ✓, pyright: limited).

### Treesitter context (sticky scroll)
- **Spec**: `lua/plugins/reading.lua`
- **Source**: LazyVim extra `lazyvim.plugins.extras.ui.treesitter-context`.
- **Purpose**: always shows the current function/class name at the top of the screen while scrolling — never lose context.
- **Keymaps**: `<leader>ut` toggle on/off.

### Snacks dim (focus scope)
- **Spec**: `lua/plugins/reading.lua`
- **Purpose**: dim inactive code blocks, highlighting only the scope you're currently reading.
- **Keymaps**: `<leader>uD` toggle dim.

### Snacks scroll (smooth scrolling)
- **Spec**: `lua/plugins/reading.lua`
- **Purpose**: smooth animated scrolling with `<C-d>`/`<C-u>` instead of jarring jumps.

## Reading & media

### Snacks Explorer (file tree) + file finder hidden files
- **Spec**: `lua/plugins/explorer.lua`
- **Source**: LazyVim extra `lazyvim.plugins.extras.editor.snacks_explorer` (built on `folke/snacks.nvim` — already core).
- **Purpose**: file tree sidebar for browsing/reading code — the VS Code Explorer replacement.
- **Key local opts**: under `opts.picker.sources` (the correct place — `opts.explorer.hidden` is NOT read by snacks):
  - `explorer.hidden = true`, `explorer.ignored = true` — tree always shows dotfiles + git-ignored files.
  - `files.hidden = true` — `<leader>ff` find-files picker also lists dotfiles (ignored stays false to avoid node_modules noise).
- **Keymaps**: `<leader>e` open (root dir), `<leader>E` open (cwd). Inside the tree: `?` shows all keymaps; `j/k` navigate, `l/h` expand/collapse, `a/d/r/m/y/p/c` CRUD, `<C-v>`/`<C-s>` open in split, `<S-CR>` pick window, `<C-t>` new tab.

### 3rd/image.nvim
- **Spec**: `lua/plugins/image.lua`
- **Purpose**: render images inline (kitty backend, magick_cli processor).
- **Hijacks**: `*.png`, `*.jpg`, `*.jpeg`, `*.gif`, `*.webp`.

### markdown-preview.nvim
- **Spec**: `lua/plugins/markdown.lua`
- **Purpose**: live Markdown preview (theme `dark`).
- **Keymaps**: `<leader>mp` toggle, `<leader>ms` stop.

### csvview.nvim
- **Spec**: `lua/plugins/csv.lua`
- **Purpose**: aligned table view for CSV/TSV — column borders, sticky header, Excel-like cell navigation. Reading data files.
- **Key local opts**: `view.display_mode = "border"` (vertical `│` between columns), `view.spacing = 2`. Delimiter auto-detected.
- **Auto-enabled**: on `FileType` csv/tsv via `CsvViewEnable`. Manual toggle: `:CsvViewToggle`.
- **Navigation**: `<Tab>`/`<S-Tab>` move between fields (columns), `<Enter>`/`<S-Enter>` move between rows; text objects `if`/`af` select a field. Underlying buffer content is never modified (extmark overlay).
- **XLSX**: intentionally NOT handled (user chose CSV-only for now). No converter installed.

## Inactive / reference

### example.lua spec file
- **Status**: fully disabled (`if true then return {} end`) — reference patterns only. Its contents (gruvbox, trouble, cmp-emoji, telescope opts, pyright/tsserver, treesitter parsers, mason tools) are **NOT active**.
