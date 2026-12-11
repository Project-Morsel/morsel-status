#!/usr/bin/env bash
# Points this clone at the hooks in .githooks/. Run it once per clone; worktrees share the
# setting.
set -euo pipefail

root=$(git rev-parse --show-toplevel)
cd "$root"

if [ ! -d .githooks ]; then
  echo "install-hooks: no .githooks folder here" >&2
  exit 1
fi
chmod +x .githooks/* scripts/*.sh
git config core.hooksPath .githooks

set=$(git config --get core.hooksPath)
[ "$set" = ".githooks" ] || { echo "install-hooks: core.hooksPath is '$set', expected .githooks" >&2; exit 1; }
echo "Hooks installed: core.hooksPath is $set"
ls .githooks | sed 's/^/  /'
