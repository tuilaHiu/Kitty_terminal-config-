# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project purpose & direction

This is a **LazyVim** Neovim configuration whose goal is to **fully replace VS Code** for this user. The optimization target is explicit and non-negotiable:

- **Optimized for READING code** — navigation, outline, multi-pane viewing, call-graph traversal.
- **Optimized for advanced git/diff workflows** — per-line diff/blame, branch/worktree management, rebase/history editing, searching git history.
- **Deliberately NOT optimized for writing code** — do not add tools/keymaps that primarily serve authoring (snippets-driven workflows, aggressive completion tuning, etc.) unless asked.

The user's favorite VS Code workflow is the **Source Control panel**: stage specific files and type a commit message instead of running `git commit`. Recreating that UX (a neogit/lazygit-style staging + commit-message UI) is a top priority for this config.

## Documentation rule (MANDATORY)

This repo keeps a living docs set that is the single source of truth for what the config actually does:

- **`docs/plugins.md`** — every active plugin: name, purpose, how it serves the READ/git-diff goal.
- **`docs/keymaps.md`** — every defined keymap: the mapping, mode, and what it does (grouped by plugin/feature).

**Every change to this config MUST update these docs in the same change.** Whenever you add, remove, disable, or re-spec a plugin, or add/change any keymap, update the corresponding doc file. A config change without a docs update is an incomplete change. If a doc file doesn't exist yet, create it. Keep entries current — stale docs are a bug.

## Current state (verified)

- `lua/plugins/git.lua` — `gitsigns.nvim` (`current_line_blame = true`, custom signs `+ ~ _ ‾`) + `sindrets/diffview.nvim` (keymaps: `<leader>gd` open diff, `<leader>gD` close, `<leader>gh` file history).
- `lua/plugins/image.lua` — `3rd/image.nvim` (kitty backend, `magick_cli`).
- `lua/plugins/markdown.lua` — `markdown-preview.nvim` (`<leader>mp`/`<leader>ms`).
- `lua/plugins/example.lua` — **fully disabled** (`if true then return {} end`); reference-only, not active config.
- `lua/config/options.lua`, `keymaps.lua`, `autocmds.lua` — empty; they override/extend upstream LazyVim defaults.
- LSP servers already wired via LazyVim extras: tsserver/typescript, pyright (declared in the disabled example spec — verify before relying on it).

## Gap to the goal (TODO, in priority order)

1. **Staging + commit-message UI** (the VS Code Source Control replacement) — add `Neogit` or `lazygit.nvim`. Not yet configured.
2. **Branch / worktree management** — list/switch/merge branches, create git worktrees, view graph.
3. **Rebase / history editing** — interactive rebase, fixup, reword via a nvim UI.
4. **Search in history** — commit search, grep code across git history, "when was this line/file changed".
5. **Call-graph navigation** — who-calls-what via ctags/treesitter (user explicitly wants this; mirrors the CodeGraph MCP experience in Claude Code).
6. **Multi-view reading** — peek definitions inline, mini.map / context (folds hidden lines), comfortable split layouts.

## Architecture (LazyVim spec model)

LazyVim is a distribution: customization happens as **spec overrides** merged by lazy.nvim, never as full hand-written plugin configs.

- `init.lua` → `require("config.lazy")`.
- `lua/config/lazy.lua` bootstraps lazy.nvim, then `setup()` imports:
  - `{ "LazyVim/LazyVim", import = "lazyvim.plugins" }` — upstream defaults.
  - `{ import = "plugins" }` — **every file in `lua/plugins/` auto-loads**.
- `lazyvim.json` declares active extras (currently `"extras": []`; must match imported extras).

Spec patterns:
- Files return a **list of specs**; lazy.nvim merges them.
- `opts = { ... }` merges with the parent spec; `opts = function(_, opts)` mutates merged defaults.
- `enabled = false` disables a plugin (even upstream LazyVim ones).
- Extras import as specs: `{ import = "lazyvim.plugins.extras.lang.typescript" }`.

## Common commands

- `nvim` — start (bootstraps lazy.nvim on first run).
- `:Lazy` / `:Lazy sync` / `:Lazy update` / `:Lazy install` — plugin management.
- `:Mason` — LSP servers / formatters / linters.
- `:checkhealth` — diagnose broken installs.
- `stylua <file>` — format Lua (config: `stylua.toml`, 2-space indent, 120 col width). Run after editing `lua/`.
- After editing config: restart nvim or `:source $MYVIMRC` + `:Lazy reload`.

## Gotchas

- `lazy-lock.json` pins plugin commits; `:Lazy update` rewrites it — expected.
- `lazyvim.json` `version: 8` is the migration/install version — don't edit manually.
- `install.colorscheme = { "tokyonight", "habamax" }` in `lazy.lua` is only the bootstrap fallback.
- Custom plugins default to eager load (`lazy = false`); the laziness defaults apply only to upstream LazyVim plugins.
- Any config decision should be judged against the READ-code / GIT-diff goal above — if it serves writing code first, it's off-direction.
