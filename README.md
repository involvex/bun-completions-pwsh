# Bun PowerShell Completions

PowerShell tab completions for [Bun](https://bun.sh) package manager.

## Installation

Add to your PowerShell profile:

```powershell
# In your $PROFILE, add:
. "$env:USERPROFILE\path\to\buncompletions.ps1"
```

Or copy `buncompletions.ps1` to your PowerShell profile directory (typically `~\Documents\PowerShell\`).

## Features

- All Bun subcommands: `dev`, `create`, `run`, `install`, `add`, `remove`, `upgrade`, `pm`, `test`, `repl`, `update`, `outdated`, `link`, `unlink`, `build`, `help`, `init`, `completions`, `discord`, `x`
- Global options: `--use`, `--cwd`, `--config`, `--bunfile`, `--port`, `--version`, etc.
- Package manager options for `add`, `remove`, `install`: `--development`, `--optional`, `--peer`, `--force`, `--dry-run`, etc.
- Backend completion: `clonefile`, `copyfile`, `hardlink`, `symlink`
- Script completion from `package.json` for the `run` command
- File/folder completions for relevant options