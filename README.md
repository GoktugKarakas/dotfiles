# Dotfiles

My personal development environment configuration for Linux and WSL2, built around Neovim.

## Environment

- **OS:** Ubuntu / WSL2
- **Editor:** Neovim
- **Shell:** Bash
- **Version Control:** Git & LazyGit
- **Plugin Manager:** lazy.nvim

## Features

- Native LSP integration and autocompletion
- Treesitter syntax highlighting
- Language-specific formatting and linting
- Interactive C/C++ debugging with DAP and CodeLLDB
- Integrated terminal management
- Buffer and window navigation
- Fuzzy finding and project search
- Git integration
- Session management

## Structure

```text
dotfiles/
├── nvim/          # Neovim configuration
├── lazygit/       # LazyGit configuration
└── README.md
```

## Installation

Clone the repository:

```bash
git clone https://github.com/GoktugKarakas/dotfiles.git ~/dotfiles
```

Back up any existing configurations before creating symbolic links:

```bash
mkdir -p ~/.config

ln -s ~/dotfiles/nvim ~/.config/nvim
ln -s ~/dotfiles/lazygit ~/.config/lazygit
```

Launch Neovim and allow lazy.nvim to install the required plugins.

## Dependencies

- Neovim 0.12+
- Git
- LazyGit
- Nerd Font
- ripgrep
- fd
- GCC / Clang
- Node.js & npm
- Python 3
- Tree-sitter CLI

Language servers, formatters, linters and debug adapters are primarily managed through Mason.

## Status

This repository is actively maintained as my personal development environment. Configuration and tooling may change as my workflow evolves.
