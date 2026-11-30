# EMBER Neovim

A custom, modular Neovim configuration, built on Lua and [lazy.nvim](https://github.com/folke/lazy.nvim).

EMBER Neovim combines a keyboard-driven workflow with a warm, dark color scheme inspired by the Project EMBER(my arch-linux sway desktop) desktop environment.

## Features

- Custom EMBER colorscheme
- Lazy.nvim plugin management
- Telescope fuzzy finder
- Nvim-tree file explorer
- Lualine statusline
- Which-key keybinding discovery
- Treesitter syntax highlighting
- LSP support and diagnostics
- Blink.cmp autocompletion
- Conform.nvim code formatting
- Gitsigns Git integration
- Custom options, keymaps and autocommands

## Supported languages

Lua, Python, JavaScript, TypeScript, C, C++, Bash, Go, SQL, HTML, CSS, JSON, YAML and Markdown.

Language support depends on the relevant language server, parser and formatter being installed.

## Requirements

- Neovim 0.12+
- Git
- GCC or another compatible compiler
- curl
- ripgrep
- fd
- Node.js and npm
- Tree-sitter CLI 0.26.1+
- A Nerd Font

Additional language servers and formatters are required depending on the languages you use.

## Installation

Back up your existing configuration first:

```bash
mv ~/.config/nvim ~/.config/nvim.backup
```

Clone EMBER Neovim:

```bash
git clone https://github.com/whos-muturi/ember-nvim.git ~/.config/nvim
```

Open Neovim:

```bash
nvim
```

Lazy.nvim will bootstrap and install the configured plugins.

## Keybindings

The leader key is `Space`.

| Key         | Action                     |
| ----------- | -------------------------- |
| `Space ff`  | Find files                 |
| `Space fg`  | Search project text        |
| `Space fb`  | Find open buffers          |
| `Space fh`  | Search help                |
| `Space w`   | Save file                  |
| `Space q`   | Quit window                |
| `Space Q`   | Quit Neovim                |
| `Space cf`  | Format buffer              |
| `gd`        | Go to definition           |
| `gD`        | Go to declaration          |
| `gi`        | Go to implementation       |
| `gr`        | Find references            |
| `K`         | Hover documentation        |
| `Space rn`  | Rename symbol              |
| `Space ca`  | Code action                |
| `[d` / `]d` | Previous / next diagnostic |

Git keybindings:

| Key         | Action                     |
| ----------- | -------------------------- |
| `]c` / `[c` | Next / previous Git change |
| `Space hp`  | Preview hunk               |
| `Space hs`  | Stage hunk                 |
| `Space hr`  | Reset hunk                 |
| `Space hS`  | Stage buffer               |
| `Space hu`  | Undo stage hunk            |
| `Space hb`  | Git blame                  |
| `Space hd`  | Diff current file          |

## Project structure

```text
nvim/
├── init.lua
├── lazy-lock.json
└── lua/
    ├── config/
    │   ├── autocmds.lua
    │   ├── colors.lua
    │   ├── keymaps.lua
    │   ├── lsp.lua
    │   └── options.lua
    └── plugins/
        ├── completion.lua
        ├── conform.lua
        ├── gitsigns.lua
        ├── lsp.lua
        ├── lualine.lua
        ├── nvim-tree.lua
        ├── telescope.lua
        ├── treesitter.lua
        └── which-key.lua
```

## License

MIT License. See [LICENSE](LICENSE).
