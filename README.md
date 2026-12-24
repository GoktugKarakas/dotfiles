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
- GitHub Copilot inline suggestions (Neovim 0.12+)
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

## Completion

Mason installs the Copilot language server along with the other LSP servers.
After installation, reopen Neovim in a source file in a Git repository and run
`:LspCopilotSignIn` to authenticate with GitHub. Use `:LspCopilotSignOut` to sign
out. Check `:checkhealth vim.lsp` if Copilot or a regular language server does
not attach.

Copilot uses native inline completion; nvim-cmp remains responsible for regular
completion and snippets. Copilot is a cloud service and may send code context to
GitHub; do not use it with code or files you are not allowed to share.

| Insert-mode key | Action |
| --- | --- |
| Ctrl+Space | Open regular completion |
| Ctrl+j / Ctrl+k | Navigate the menu |
| Ctrl+e | Close the menu |
| Enter | Accept an explicitly selected item, otherwise insert a newline |
| Alt+j / Alt+k | Scroll completion documentation |
| Alt+h / Alt+l | Jump backward / expand or jump forward in a snippet |
| Alt+a | Accept an inline Copilot suggestion when the menu is closed |
| Tab | Normal indentation |

Use Alt+t (or Space+t+t in normal mode) to toggle the terminal instead of
Ctrl+backtick, which can be indistinguishable from Ctrl+Space in some terminals.
Verify these mappings in both a regular terminal and tmux.

## Status

This repository is actively maintained as my personal development environment. Configuration and tooling may change as my workflow evolves.
