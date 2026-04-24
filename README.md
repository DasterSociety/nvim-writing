# nvim-latex

A Neovim configuration focused on LaTeX writing, built on top of [LazyVim](https://www.lazyvim.org/).

## Features

- **VimTeX** — full LaTeX editing with compile-on-save, forward/inverse search with [Sioyek](https://sioyek.info/)
- **LSP** — grammar checking via `ltex-ls` (LanguageTool), toggle with `<leader>lt`
- **Thesaurus** — inline synonym lookup via Telescope (`<leader>th`)
- **Obsidian.nvim** — Markdown / notes integration
- **Zen mode + Twilight** — distraction-free writing
- **Auto-session** — restores your workspace per project
- **LazyGit** — git UI inside Neovim

## Requirements

- Neovim >= 0.10
- `git`, `curl`
- A LaTeX distribution (e.g. TeX Live, MacTeX)
- [Sioyek](https://sioyek.info/) as the PDF viewer (for forward/inverse search)
- Optional: `ltex-ls` for grammar checking (installed via Mason)

## Installation

1. Clone the repo:

```bash
git clone https://github.com/daster/nvim-latex.git ~/.config/nvim-latex
```

2. Launch Neovim with this config:

```bash
NVIM_APPNAME=nvim-latex nvim
```

Lazy.nvim will bootstrap itself and install all plugins on first launch.

3. Set your Obsidian vault path in `lua/daster/plugins/obsidian_nvim.lua`:

```lua
path = "~/path/to/your/obsidian/vault",
```

## Inverse Search (Sioyek → Neovim)

Add this to your Sioyek user config (`~/.config/sioyek/prefs_user.config`):

```
inverse_search_command  nvr --nostart -cc "wincmd w" --remote +%2 "%1"
```

Requires `nvr` (`pip install neovim-remote`).

## Structure

```
.
├── init.lua
└── lua/
    └── daster/
        ├── core/         # options, keymaps, colorscheme switcher
        ├── plugins/      # plugin specs
        │   └── lsp/      # LSP and Mason config
        ├── lazy.lua      # lazy.nvim bootstrap
        └── lsp.lua       # LSP setup
```
