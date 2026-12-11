#!/bin/sh
# Sets up a new machine: installs chezmoi, then applies these dotfiles.
# Safe to re-run.
set -eu

bin_dir="$HOME/.local/bin"
if command -v chezmoi >/dev/null 2>&1; then
  chezmoi=$(command -v chezmoi)
elif [ -x "$bin_dir/chezmoi" ]; then
  chezmoi="$bin_dir/chezmoi"
else
  sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "$bin_dir"
  chezmoi="$bin_dir/chezmoi"
fi

# From a clone, apply that clone. Otherwise clone from GitHub.
script_dir=$(cd "$(dirname "$0")" && pwd)
if [ -f "$script_dir/.chezmoiroot" ]; then
  exec "$chezmoi" init --apply --source="$script_dir" "$@"
else
  exec "$chezmoi" init --apply abukix "$@"
fi
