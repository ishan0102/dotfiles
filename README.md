# Ishan's dotfiles

Personal macOS and remote-shell configuration, with zsh as the primary shell
and Bash retained as a remote fallback.

Read [SETUP.md](SETUP.md) before applying anything to a machine. It defines the
incremental setup workflow, safety rules, machine profiles, and a prompt for a
setup agent.

Authored configuration is linked from this repository into `$HOME`, so editing
the live file updates the tracked file directly. Machine identity, credentials,
and other private values remain in ignored local files. There is no separate
copy or refresh step.

Repository layout:

- `shell/zsh/`: primary shell configuration
- `shell/bash/`: Bash fallback with optional work settings
- `shell/bash/third-party/`: external Bash code kept in this repository
- `git/`: shared Git settings and a private local example
- `terminal/`: Ghostty, tmux, and Readline settings
- `packages/`: package-manager settings and machine inventory notes
- `editors/vim/`: Vim settings and color themes
- `editors/vscode/`: VS Code-compatible settings and extension IDs
- `jobs/`: scheduled jobs for a workstation
- `macos/`: reviewed macOS preferences
- `scripts/`: safe linking and read-only health checks

The main home links are `~/.zshrc` and `~/.bashrc`. zsh is the primary Mac
shell, while Bash remains ready as a fallback and for remote machines. Each
shell entry file loads the other files from its directory. Those internal files
use clear names such as
`environment`, `aliases`, `functions`, and `prompt`. They are not hidden because
they are repository modules, not home dotfiles. Helper links such as
`~/.aliases` and `~/.functions` are not necessary.

Both shell directories keep machine-specific settings in an optional `work/`
directory. Remote machines use the shared zsh or Bash modules plus Git, tmux,
Vim, and input configuration. There is no second remote copy to keep
synchronized.

`backupmac` copies only `~/Documents/projects`, `~/dotfiles`, and `~/happenstance` to
`~/documents/mac-backup` on the host configured by `DEVBOX_IP`. It excludes
Git internals, dependency caches, and Happenstance iOS build output. It does
not delete remote files. The local `projects` folder maps to the existing
remote `mac-backup/code` folder so a rename does not create a second backup.
Use `backupmac --dry-run` to preview a run. Historical work, UT material, and
other static files belong in `~/documents/library` on the devbox and are not
part of recurring Mac backups.

See [SETUP.md](SETUP.md#files-backups-and-scheduled-tasks) for the current folder
layout, weekly backup, and new-Mac restore checklist.
