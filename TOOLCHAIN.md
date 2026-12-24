# Toolchain reproducibility

`nvim/lazy-lock.json` records lazy.nvim plugin Git revisions, not Mason packages,
system dependencies, project virtual environments, or globally installed npm tools.

## Dependency sources

- Neovim 0.12+ with lazy.nvim.
- Ubuntu / WSL2 host tools: Git, GCC/Clang, Python 3, ripgrep, fd, LazyGit,
  tmux and other executables required by the configuration.
- Node.js and global npm tools: NVM. Keep the project's required version separate
  from the shell default.
- Editor tooling: Mason's configured installation lists.
- Project tooling: use the project's lockfiles, compiler flags, and virtual environment.

## Record the installed versions

Refresh this inventory when making a meaningful toolchain change. Run the
following in an ordinary WSL Bash session and retain the relevant version output.

```bash
nvim --version | head -n 1
git --version
node --version
npm --version
python3 --version
gcc --version | head -n 1
clang --version | head -n 1
tmux -V
lazygit --version
npm list -g --depth=0
```

For Mason, check `:Mason` or read installed package receipts (default
Neovim data path; check `:echo stdpath('data')` if yours differs).

```bash
python3 - "${XDG_DATA_HOME:-$HOME/.local/share}/nvim/mason/packages" <<'PY'
import json
import sys
from pathlib import Path

for receipt in sorted(Path(sys.argv[1]).glob("*/mason-receipt.json")):
    data = json.loads(receipt.read_text())
    print(receipt.parent.name, data.get("source", {}).get("id", "unknown"))
PY
```

Review the output before committing it to this public repository.
A package inventory documents versions; it does not pin them. Use explicit
version constraints where a project requires exact reproducibility, and avoid
changing project tool versions merely to match the editor.

## Local verification inventory

Initial snapshot: reported by the 2026-12-24 local audit, not independently
rechecked. Update it with the outputs above after verification.

| Tool | Reported version / information |
| --- | --- |
| Neovim | 0.12.6 |
| NVM Node / npm | 26.13.1 / 11.20.0 |
| System Node / npm | 22.22.1 / 9.2.0 |
| Codex CLI (NVM) | 0.180.0 |
| Ubuntu LLVM | 21 |
| Mason clangd | 23.1.0 |
| Mason clang-format | 23.1.3 |

Record the remaining system tools and Mason package inventory here after
running the commands above. Keep project-specific dependencies in the projects
that require them.
