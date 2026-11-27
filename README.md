# Bun PowerShell Completions

PowerShell tab completions for [Bun](https://bun.sh) package manager.

## Installation

Add to your PowerShell profile:

```powershell
# In your $PROFILE, add:
. "$env:USERPROFILE\path\to\buncompletions.ps1"
```

Or copy `buncompletions.ps1` to your PowerShell profile directory (typically `~\Documents\PowerShell\`).

Dot-sourcing the script registers the `bun` and `br` completions automatically — no separate registration step is needed.

## Features

- All Bun subcommands: `run`, `test`, `check`, `lint`, `fmt`, `x`, `repl`, `exec`, `install`, `add`, `remove`, `update`, `audit`, `dedupe`, `prune`, `outdated`, `link`, `unlink`, `publish`, `patch`, `pm`, `info`, `why`, `build`, `compile`, `init`, `create`, `upgrade`
- Aliases: `i` (install), `a` (add), `rm` / `r` (remove), `c` (create)
- Global options including `--check`, `--aot`, `--aot-allow-code-from-disk`, `--cwd`, `--config`, `--port`, `--version`
- Package-manager options: shared flags such as `--force`, `--dry-run`, `--frozen-lockfile`, plus command-specific ones like `--dev`, `--optional`, `--peer`, `--latest`, `--trim`
- `package.json` script completion for `run`, plus the `br` shortcut for `bun run`
- Installed-dependency completion for `remove` and `update`
- Project templates for `create`; subcommands for `pm`
- Completion data is static and reflects Bun 1.4.x (checked against 1.4.6-canary)