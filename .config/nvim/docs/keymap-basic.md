# LazyVim Basic Keymaps — Quick Reference

A cheat sheet for someone coming from **VS Code** who uses this machine's LazyVim config
(`/home/laminevitex/.config/nvim`) mainly for **reading code** and **git/diff** workflows.

- The `<leader>` key is **Space**. Press it and wait ~300ms for **which-key** to pop up with
  every available continuation (this replaces VS Code's command palette muscle-memory).
- Leader mappings below were **verified against the installed LazyVim source** (see the
  "Verified from" notes). Non-leader keys are standard Neovim/Vim.
- This is the essentials sheet; see `docs/keymaps.md` for this repo's custom (local) keymaps
  and run `:which-key` inside nvim for the full live map.

---

## 1. Core Motion

| Key | Mode | Action |
|---|---|---|
| `h` `j` `k` `l` | n,x | Left / Down / Up / Right (LazyVim maps `j`/`k` to wrapped-line `gj`/`gk` so long lines move visually) |
| `w` `b` `e` | n,x | Next word start / prev word start / word end |
| `W` `B` `E` | n,x | Same, by whitespace-separated word |
| `gg` | n | Jump to first line of file |
| `G` | n | Jump to last line of file |
| `{` `}` | n | Jump to previous / next blank-line paragraph |
| `<C-d>` | n | Page down (half screen) |
| `<C-u>` | n | Page up (half screen) |
| `f{char}` `F{char}` | n,x | Jump forward / backward to next `{char}` on the line |
| `t{char}` `T{char}` | n,x | Jump forward / backward to *before* `{char}` |
| `;` `,` | n,x | Repeat last `f/F/t/T` forward / backward |
| `%` | n | Jump between matching `() {} []` |
| `0` | n | Jump to first column (column 1) |
| `^` | n | Jump to first non-blank character |
| `$` | n | Jump to end of line |

---

## 2. Editing Basics

(You read more than you write, but these are the unavoidable ones.)

| Key | Mode | Action |
|---|---|---|
| `x` | n | Delete char under cursor |
| `dd` | n | Delete (cut) the line |
| `yy` | n | Yank (copy) the line |
| `p` `P` | n | Paste after / before cursor (or below / above line) |
| `u` | n | Undo |
| `<C-r>` | n | Redo |
| `r{char}` | n | Replace the char under cursor with `{char}` |
| `ciw` | n | Change inner word (delete word, enter insert) |
| `ci(` / `ci"` / `ci[` | n | Change inside `( )` / `" "` / `[ ]` (also `diw`, `yiw`, `da(`…) |
| `.` | n | Repeat last change |
| `i` / `I` | n | Insert before cursor / at line start |
| `a` / `A` | n | Insert after cursor / at line end |
| `o` / `O` | n | New line below / above and insert |
| `dd` + `p` | n | The classic "move a line" (cut then paste) |

LazyVim additions that are handy even while reading:

| Key | Mode | Action |
|---|---|---|
| `<C-s>` | n,i,x,s | Save file (`:w`) |
| `<A-j>` / `<A-k>` | n,i,x | Move line/selection down / up |
| `<C-a>` | n | Increment number under cursor |

---

## 3. Visual Mode

| Key | Mode | Action |
|---|---|---|
| `v` | — | Character-wise visual (start selection) |
| `V` | — | Line-wise visual |
| `<C-v>` | — | Block-wise visual (column selection) |
| `h j k l`, `w`, `$`, `0`… | x | Extend selection with any motion |
| `o` | x | Toggle the active end of the selection (jump to other end) |
| `y` | x | Yank (copy) selection |
| `d` / `x` | x | Delete (cut) selection |
| `c` | x | Change selection (delete + insert) |
| `>` / `<` | x | Indent / outdent selection (LazyVim keeps it selected: `>gv`/`<gv`) |
| `u` / `U` | x | Lowercase / UPPERCASE selection |

---

## 4. Search

| Key | Mode | Action |
|---|---|---|
| `/` | n | Search forward; type pattern, `<Enter>` |
| `?` | n | Search backward |
| `n` `N` | n | Next / previous match (LazyVim keeps the match centered via `zv`) |
| `*` | n | Search forward for word under cursor |
| `#` | n | Search backward for word under cursor |
| `:noh` | n | Clear search highlighting (LazyVim also does this on `<Esc>`) |
| `<Esc>` | n,i | LazyVim: clears search highlight + redraw |
| `<leader>ur` | n | Redraw / clear hlsearch / update diff |

---

## 5. Windows / Splits

VS Code panels, the Neovim way. Default `Ctrl-w` prefix:

| Key | Mode | Action |
|---|---|---|
| `<C-w> s` | n | Split window horizontally (below) |
| `<C-w> v` | n | Split window vertically (right) |
| `<C-w> h` / `j` / `k` / `l` | n | Jump to left / lower / upper / right window |
| `<C-w> =` | n | Make all windows equal size |
| `<C-w> q` / `c` | n | Close window |
| `<C-w> o` | n | Close all other windows (keep only this one) |
| `<C-w> w` | n | Cycle to next window |

LazyVim conveniences (verified):

| Key | Mode | Action |
|---|---|---|
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | n | Jump to left / lower / upper / right window |
| `<C-Up>` / `<C-Down>` | n | Increase / decrease window height |
| `<C-Left>` / `<C-Right>` | n | Decrease / increase window width |
| `<leader>-` | n | Split window below |
| `<leader>\|` | n | Split window right |
| `<leader>wd` | n | Delete (close) window |
| `<leader>w` | n | **Windows group** — proxies `<C-w>`, so `<leader>wh`, `<leader>wv`, `<leader>ws`, `<leader>w=`, … all work |
| `<leader>wm` | n | Toggle maximize (zoom) window |
| `<leader>uz` | n | Toggle zen mode (distraction-free) |

---

## 6. Buffers / Tabs

A "buffer" ≈ a file open in memory (like VS Code editor tabs). Ex-commands still work: `:bn`, `:bp`, `:bd`, `:ls`.

| Key | Mode | Action |
|---|---|---|
| `<S-h>` / `<S-l>` | n | Previous / next buffer (LazyVim) |
| `[b` / `]b` | n | Previous / next buffer |
| `<leader>bb` (or `<leader>\``) | n | Switch to other (last) buffer |
| `<leader>bd` | n | Delete buffer (closes it) |
| `<leader>bD` | n | Delete buffer **and** window |
| `<leader>bo` | n | Delete all other buffers |
| `<leader>bi` | n | Delete invisible (background) buffers |
| `<leader>b` | n | **Buffer group** (which-key shows live entries) |
| `<leader>bj` | n | Pick a buffer from a list |
| `<leader>bp` | n | Toggle pin buffer |
| `<leader>br` / `<leader>bl` | n | Close buffers to the right / left |
| `<leader>bP` | n | Close all non-pinned buffers |

Tabs (rarely needed; use buffers instead):

| Key | Mode | Action |
|---|---|---|
| `<leader><tab><tab>` | n | New tab |
| `<leader><tab>]` / `<leader><tab>[` | n | Next / previous tab |
| `<leader><tab>d` | n | Close tab |
| `<leader><tab>f` / `<leader><tab>l` | n | First / last tab |
| `<leader><tab>o` | n | Close other tabs |

---

## 7. LazyVim Essentials (leader groups)

The **Space** leader opens which-key groups. The main ones (all verified in the installed source):

| Keys | Action |
|---|---|
| `<leader>` | Show which-key menu |
| `<leader>sk` | Search for any keymap |
| `<leader>ff` | **Find Files** (root dir) — your "Ctrl+P" |
| `<leader>fF` | Find Files (cwd) |
| `<leader>fg` | Find Files (git-tracked) |
| `<leader>fr` / `<leader>fR` | Recent files / recent (cwd) |
| `<leader>fp` | Projects |
| `<leader>fb` / `<leader>fB` | Buffers / all buffers |
| `<leader>fc` | Find config file |
| `<leader>fn` | New empty file |
| `<leader>e` | **File explorer** (Snacks, root dir) — your file tree (see §7a) |
| `<leader>E` | File explorer (cwd) |
| `<leader>fT` / `<leader>ft` | Terminal (cwd / root dir) |
| `<leader>qq` | Quit all |
| `<leader>l` | **Lazy plugin manager** (NOT an LSP menu — see below) |

### Find group `<leader>f` (file/find)

`ff` find files · `fF` (cwd) · `fg` git files · `fr` recent · `fR` (cwd) · `fp` projects · `fb` buffers · `fB` all · `fc` config · `fn` new · `fT`/`ft` terminal. (`<leader>e` is the explorer.)

### Git group `<leader>g`

| Keys | Action |
|---|---|
| `<leader>gg` | **Lazygit** TUI (root dir) — the closest thing to VS Code's Source Control panel |
| `<leader>gG` | Lazygit (cwd) |
| `<leader>gs` / `<leader>gS` | Git status / stash picker |
| `<leader>gl` / `<leader>gL` | Git log / log (cwd) |
| `<leader>gf` | Git history for current file |
| `<leader>gb` | Git blame current line |
| `<leader>gB` / `<leader>gY` | Open / copy GitHub link for selection |
| `<leader>gd` | **Diffview: open diff** (repo override — see §8) |
| `<leader>gD` | Diffview: close diff (repo override) |
| `<leader>gh` | **Diffview: file history** (repo override) |
| `<leader>ghs` … | Git hunks actions: `s` stage hunk, `r` reset hunk, `p` preview, `b` blame line, `d` diff hunk |

### Code / LSP group `<leader>c`

> Note: the old LazyVim `<leader>l` LSP menu **does not exist** in this version — `<leader>l` opens the plugin manager. LSP/code actions live under `<leader>c`.

| Keys | Mode | Action |
|---|---|---|
| `<leader>ca` | n,x | Code action (like a mini quick-fix menu) |
| `<leader>cr` | n | Rename symbol |
| `<leader>cl` | n | LSP info (attached servers) |
| `<leader>cs` | n | Symbols outline (Trouble) — file outline |
| `<leader>cS` | n | LSP references/definitions list (Trouble) |
| `<leader>cf` | n,x | Format file |
| `<leader>cd` | n | Show line diagnostics (floating) |
| `]d` / `[d` | n | Next / previous diagnostic |
| `]e` / `[e` | n | Next / previous **error** |
| `]w` / `[w` | n | Next / previous warning |

---

### 7a. File Explorer — Inside the Tree

When `<leader>e` opens the **Snacks Explorer**, these keys work inside it:

| Key | Action |
|---|---|
| `j` / `k` | Move down / up |
| `l` / `Enter` | Open file or expand folder |
| `h` | Collapse folder / go to parent |
| `a` | Create new file |
| `d` | Delete file or folder |
| `r` | Rename |
| `m` | Move (cut) |
| `p` | Paste (after cut/copy) |
| `y` | Yank (copy) path |
| `Y` | Yank (copy) relative path |
| `c` | Copy file |
| `<C-v>` | Open file in **vertical split** (right) |
| `<C-s>` | Open file in **horizontal split** (below) — note: `<C-s>` may be scroll-lock in some terminals |
| `<S-CR>` | Pick which window to open the file in |
| `<C-t>` | Open file in a new tab |
| `<Tab>` | Toggle preview (peek at file) |
| `q` / `<Esc>` | Close explorer |
| `?` | Show all keymaps |
| `i` | Focus the search/filter box at the bottom (type to filter files live) |
| `/` | Toggle focus between search box and file list |
| `.` | Toggle hidden files (dotfiles — effectively always on here: `hidden=true`) |

> Dotfiles are **always shown** in this config: both the explorer (`hidden=true, ignored=true`) and `<leader>ff` find-files (`files.hidden=true`) list `.` files/folders.

---

## 8. Reading-Focused Shortcuts

Your core workflow (verified in the installed LSP source + repo plugins).

### Goto / references (LSP)

| Key | Mode | Action |
|---|---|---|
| `gd` | n | **Goto definition** |
| `gD` | n | Goto declaration |
| `gI` | n | Goto implementation |
| `gy` | n | Goto type definition |
| `gr` | n | Find **references** |
| `K` | n | Hover documentation |
| `gK` | n | Signature help |
| `]]` / `[[` | n | Jump to next / previous reference of word (highlighted) |

### Symbols / outline

| Key | Mode | Action |
|---|---|---|
| `<leader>cs` | n | Symbols outline (Trouble sidebar, right) — a file outline like VS Code's breadcrumb/outline |
| `<leader>ss` | n | LSP symbols picker (jump to any symbol by name) |
| `<leader>sS` | n | LSP workspace symbols |

### Git / diff (this repo's config)

| Key | Mode | Action |
|---|---|---|
| `<leader>gg` | n | **Lazygit** — full git UI (status, stage, commit, log, branches) |
| `<leader>gd` | n | `DiffviewOpen` — diff of working tree |
| `<leader>gh` | n | `DiffviewFileHistory` — history for current file |
| `<leader>gD` | n | `DiffviewClose` |
| `<leader>gb` | n | Gitsigns blame current line (inline blame is also always on) |
| `<leader>ghp` | n | Preview current hunk inline |
| `<leader>gH` | n | **Git Grep** — search code in git history (find when a string was added/changed) |

### Call hierarchy / code navigation (reading-focused)

| Key | Mode | Action |
|---|---|---|
| `<leader>cs` | n | Toggle **Aerial** symbols outline sidebar (functions/classes tree) |
| `<leader>ss` | n | LSP symbols picker (jump to any symbol in file) |
| `ga` `i` | n | **Incoming calls** — who calls this function (LSP) |
| `ga` `o` | n | **Outgoing calls** — what this function calls (LSP) |
| `<leader>ut` | n | Toggle treesitter context (sticky function name at top) |
| `<leader>uD` | n | Toggle dim (focus current scope, dim the rest) |

### Markdown (this repo)

| Key | Mode | Action |
|---|---|---|
| `<leader>mp` | n | Toggle Markdown preview (browser) |
| `<leader>ms` | n | Stop Markdown preview |

### CSV / TSV (csvview.nvim — this repo)

When viewing a `.csv`/`.tsv` file, the table view is auto-enabled:

| Key | Action |
|---|---|
| `<Tab>` / `<S-Tab>` | Move to next / previous **field (column)** |
| `<Enter>` / `<S-Enter>` | Move to next / previous **row** |
| `if` / `af` | Select the field under the cursor (text object) |
| `:CsvViewToggle` | Toggle table view on/off |

Columns are aligned with vertical borders; the header row sticks to the top. The file on disk is never modified.

---

### Verified from (sources)

- `/home/laminevitex/.local/share/nvim/lazy/LazyVim/lua/lazyvim/config/keymaps.lua`
- `/home/laminevitex/.local/share/nvim/lazy/LazyVim/lua/lazyvim/plugins/editor.lua` (which-key groups, windows, gitsigns hunks, trouble)
- `/home/laminevitex/.local/share/nvim/lazy/LazyVim/lua/lazyvim/plugins/lsp/init.lua` (goto/reference/code keys)
- `/home/laminevitex/.local/share/nvim/lazy/LazyVim/lua/lazyvim/plugins/extras/editor/snacks_picker.lua` (default picker: `ff`, `fg`, git, search, symbols)
- `/home/laminevitex/.local/share/nvim/lazy/LazyVim/lua/lazyvim/plugins/extras/editor/snacks_explorer.lua` (default explorer: `<leader>e`)
- `/home/laminevitex/.config/nvim/lua/plugins/git.lua` (diffview overrides `<leader>gd/gD/gh`)
- `/home/laminevitex/.config/nvim/lua/plugins/markdown.lua` (`<leader>mp/ms`)
