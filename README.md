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
├── tmux/          # tmux configuration (tested with 3.6)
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
ln -s ~/dotfiles/tmux ~/.config/tmux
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
| Ctrl+n / Ctrl+p | Next / previous suggestion |
| Ctrl+e | Close the menu |
| Enter | Accept an explicitly selected item, otherwise insert a newline |
| Alt+j / Alt+k | Scroll completion documentation |
| Alt+h / Alt+l | Jump backward / expand or jump forward in a snippet |
| Alt+a | Accept an inline Copilot suggestion when the menu is closed |
| Tab | Normal indentation |

## Appearance

Neovim uses the opaque `darker` style from `navarasu/onedark.nvim`. Lualine uses
the theme’s palette and shows encoding and line endings only for non-default
files. Bufferline appears when multiple buffers are listed. The tmux status bar
uses the same palette, with blue for the active pane and window.

## Neovim keys

Space is Leader. Pause for 250 ms to see Which-Key. It discovers actions from
their mappings. The Which-Key popup uses Nerd Font icons for group names.
Available actions depend on mode, file type, Git status and attached servers.

| Keys | Action |
| --- | --- |
| `H` / `M` / `L` | Move to the top, middle or bottom of the viewport |
| `[b` / `]b` | Previous / next listed buffer in Neovim order |
| `s` / `S` | Substitute characters / lines and enter Insert mode |
| `gi` / `gt` / `gR` | Insert at last insertion point / next tab / Virtual Replace |
| `[t` / `]t` | Previous / next tag match |
| `[d` / `]d` | Previous / next diagnostic |
| `grr` / `gri` / `grt` | References / implementations / type definitions |
| `grn` / `gra` / `K` | Rename / code action / hover when supported |
| `gd` / `gD` | Telescope definitions / LSP declaration in attached buffers |
| `[o` / `]o` | Previous / next TODO comment |
| `[h` / `]h` / `ih` | Previous hunk / next hunk / hunk text object |
| Ctrl+w then h, j, k or l | Move between splits |
| F5 / F10 / F11 / F12 | Start or continue / step over / step into / step out |

### Leader shortcuts

Press Space first. Uppercase letters require Shift.

| Group | Actions |
| --- | --- |
| Buffers | `bp` pick, `bx` pick to close, `bd` close, `bo` close others, `bh` / `bl` close left / right |
| Code | `cf` format file or selection, `cd` line diagnostics, `ci` lint, `cr` restart LSP, `cs` symbols, `cl` LSP locations, Visual `cw` wrap selection |
| Debugging | `db` breakpoint, `dB` conditional breakpoint, `dc` continue, `dr` restart, `dt` terminate, `du` toggle UI, `de` evaluate |
| Find | `ff` files, `fr` recent, `fs` live grep, `fc` grep word, `fb` buffers, `ft` TODOs, `fd` buffer diagnostics, `fR` LSP references |
| Git | `gg` LazyGit |
| Git hunks | `hs` toggle staging, `hr` reset (both support selections), `hS` stage buffer, `hR` reset buffer, `hp` preview, `hb` blame, `hB` toggle line blame, `hd` diff index, `hD` diff previous commit |
| Terminal | `tt` toggle |
| Windows | `wm` toggle maximized split |
| Diagnostics and Trouble | `xx` diagnostics, `xX` buffer diagnostics, `xL` location list, `xQ` quickfix, `xt` TODOs |
| Explorer | `e` toggle, `E` reveal current file |

### Moving from the old bindings

- Bufferline cycling on `H` / `L` moves to native `[b` / `]b`. TODOs move from
  `[t` / `]t` to `[o` / `]o`. Use Visual `P` to replace a selection while
  keeping the register. The substitute plugin's motion operator is gone.
  Visual `S` now changes lines. Use Space then `cw` to surround, or `gS` on new lines.
- LSP `gR`, `gi`, `gt`, Space `rn` and Space `ca` move to the native `gr` commands above.
  The Telescope implementation and type pickers remain available through
  `:Telescope lsp_implementations` and `:Telescope lsp_type_definitions`.
- After Space, `mp`, `d`, `D`, `ll`, `rs` and `lg` become `cf`, `cd`, `fd`, `ci`, `cr` and `gg`.
  Debugging moves from `g` to `d` with the same suffixes.
- Ctrl+j/k still move through Telescope results. Completion uses Ctrl+n/p.
  Insert `jk` exits Insert mode. Comment.nvim keeps `gcc`, `gc` and block comments
  with context-aware comment strings for mixed-language files.

## Terminals and tmux

Ctrl+backtick replaces Alt+t in Normal, Insert and ToggleTerm input modes.
Use Space then `tt` in Normal mode if the terminal cannot distinguish it from
Ctrl+Space. In a terminal, press `Ctrl+\` then Ctrl+n to reach Terminal-Normal
mode. Ctrl+h/j/k/l are available to shells and CLI applications.

Hiding ToggleTerm keeps the shell alive. Even a hidden idle shell can block
`:wqa` with E948. Use `:ls!` to locate terminal buffers, reopen the terminal,
finish or stop its foreground command safely, then run `exit` at the shell
prompt. Press `i` first if in Terminal-Normal mode. Repeat for other live
terminals and use `:wqa` again. Avoid forcing quit with work running.

Use tmux for servers, builds and persistent shells. Auto-session restores
editor layouts across restarts. A detached tmux session keeps processes alive.
LazyGit is available in the editor or as `lazygit` in a pane.

Press Ctrl+b first for each tmux command.

| Keys | Action |
| --- | --- |
| h / j / k / l | Select pane left / down / up / right |
| H / J / K / L | Resize by five cells |
| `\|` / `-` / `c` | Split side by side / stack panes / create window in current directory |
| `z` / `[` | Toggle zoom / enter vi copy mode |
| `d` / `s` / `r` | Detach / choose session / reload config |

Resume with `tmux attach`. Mouse support stays enabled. Reload with Ctrl+b then
`r` and start a fresh Neovim. tmux uses extended keys with CSI-u for applications
that request them. The outer terminal must send distinct input too.

To check dispatch, run this once outside tmux and once inside it.

```bash
nvim --clean -i NONE +'lua for _,k in ipairs({"<C-`>","<C-Space>"}) do vim.keymap.set("n",k,function() print(k) end) end'
```

Press Ctrl+backtick and Ctrl+Space in order, then `:messages` and `:qa`.
Expect Ctrl+backtick followed by Ctrl+Space. Identical results mean the keys
cannot be separated along that input path. Keep Ctrl+Space for completion.

## Status

This repository is actively maintained as my personal development environment. Configuration and tooling may change as my workflow evolves.
