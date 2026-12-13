#!/usr/bin/env bash
set -euo pipefail
umask 077

root="${HOME:?}/dev-backups"
backup="$root/ssh"

if [[ ! -d "$HOME/.ssh" || -L "$root" || -L "$backup" ]]; then
  echo "Expected ~/.ssh to exist and backup paths to be real directories." >&2
  exit 1
fi

mkdir -p "$root"
chmod 700 "$root"
stage=$(mktemp -d "$root/.ssh.XXXXXXXX")
trap 'rm -rf "$stage"' EXIT

# Copy links as links and omit runtime sockets and other special files.
rsync -rltp "$HOME/.ssh/" "$stage/"
chmod 700 "$stage"

if [[ -e "$backup" ]]; then
  previous=$(mktemp -d "$root/previous.XXXXXXXX")
  mv "$backup" "$previous/ssh"
  echo "Previous backup saved to $previous/ssh"
fi
mv "$stage" "$backup"
trap - EXIT
echo "SSH backup saved to $backup"
