# macOS bootstrap

Script to set up a macOS for life and web development.

## Install

```bash
git clone https://github.com/maratfakhreev/macos-bootstrap.git ~/macos-bootstrap
~/macos-bootstrap/bin/setup
```

Or you can run each module script one-by-one:

```bash
git clone https://github.com/maratfakhreev/macos-bootstrap.git ~/macos-bootstrap
~/macos-bootstrap/modules/node.bash
```

## Backup and restore

The backup saves `~/.ssh` to `~/dev-backups/ssh`, including hidden files and
symlinks. It skips sockets and moves each previous backup to a separate
`~/dev-backups/previous.*/ssh` directory. These copies may contain private
keys. Keep them secure and remove old copies when you no longer need them.

Restore adds missing files and keeps existing files. On a new Mac, copy the
backup to `~/dev-backups/ssh` and restore before running `bin/setup` so setup
can use your existing keys. Setup manages Zsh through the repository dotfiles.

```bash
~/macos-bootstrap/backups/backup.bash
~/macos-bootstrap/backups/restore.bash
```

## Development

Shell scripts are formatted with [shfmt](https://github.com/mvdan/sh) and linted with [shellcheck](https://www.shellcheck.net). Both are installed from the `Brewfile`.

```bash
~/macos-bootstrap/bin/lint        # check formatting and lint
~/macos-bootstrap/bin/lint --fix  # format files in place, then lint
```

`modules/git.bash` sets `core.hooksPath` to `.githooks`, so `bin/lint` runs as a pre-commit hook. To enable it manually:

```bash
git -C ~/macos-bootstrap config core.hooksPath .githooks
```
