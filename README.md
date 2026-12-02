# Neovim Config

Personal Neovim configuration using [lazy.nvim](https://github.com/folke/lazy.nvim) for plugin management.

![Neovim editing lua/config/lspattach.lua](assets/screenshot.png)

## Requirements

- Neovim 0.11+ (uses the native `lsp/` config directory)
- Git
- A [Nerd Font](https://www.nerdfonts.com/) (for icons)
- `ripgrep` (for Telescope / grug-far searches)
- Optional: `cmake` (or `make` with a C compiler) to build `telescope-fzf-native`.
  Without either, the plugin is skipped and Telescope falls back to its default
  sorter, so Neovim still starts and works normally.

## Installation

```sh
git clone <repo-url> ~/.config/nvim
nvim
```

Plugins install automatically on first launch. Plugin versions are pinned in `lazy-lock.json`.

## Structure

```
init.lua          Entry point, loads modules from lua/config
lua/config/       Core settings: options, keymaps, LSP, diagnostics, etc.
lua/plugins/      One file per plugin spec (loaded by lazy.nvim)
lsp/              Native LSP server configs (clangd, lua_ls, neocmake)
```

## Highlights

- **LSP**: native `vim.lsp` configs, servers installed via Mason
- **Completion**: blink.cmp, Copilot
- **Navigation**: Telescope, Neo-tree, Oil, Dropbar
- **Formatting**: conform.nvim
- **Git**: gitsigns
- **Testing**: neotest
- **Diagnostics**: Trouble, workspace-diagnostics, todo-comments
- **UI**: cyberdream theme, lualine, which-key, indent-blankline, render-markdown
- **Misc**: toggleterm, compile-mode, grug-far, Comment.nvim
