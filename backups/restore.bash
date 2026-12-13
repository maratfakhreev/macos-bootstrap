#!/usr/bin/env bash
set -euo pipefail
umask 077
shopt -s dotglob nullglob

root="${HOME:?}/dev-backups"
backup="$root/ssh"
target="$HOME/.ssh"

if [[ ! -d "$backup" || -L "$root" || -L "$backup" ]]; then
  echo "Missing or symlinked SSH backup at $backup" >&2
  exit 1
fi
if [[ -L "$target" ]]; then
  echo "Refusing to restore through a symlink at $target" >&2
  exit 1
fi

restore_missing() {
  local source dest
  for source in "$1"/*; do
    dest="$2/${source##*/}"
    if [[ -d "$source" && ! -L "$source" && -d "$dest" && ! -L "$dest" ]]; then
      restore_missing "$source" "$dest"
    elif [[ -e "$dest" || -L "$dest" ]]; then
      echo "Keeping existing $dest"
    else
      cp -Rp "$source" "$dest"
    fi
  done
}

mkdir -p "$target"
chmod 700 "$target"
restore_missing "$backup" "$target"
echo "SSH restore complete"
