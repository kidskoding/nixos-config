#!/usr/bin/env bash
# ship: move this worktree's changes onto master and rebuild !!

set -euo pipefail

DEV=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
MAIN="${FLAKE_DIR:-$HOME/nixos}"

if [ "$(git -C "$MAIN" branch --show-current)" != master ] || [ -n "$(git -C "$MAIN" status --porcelain)" ]; then
    echo "$MAIN must be on master with nothing uncommitted."
    exit 1
fi

git -C "$DEV" add -A
git -C "$DEV" diff --cached --quiet || git -C "$DEV" commit -q -m wip
git -C "$DEV" rebase master

git -C "$MAIN" merge -q --squash "$(git -C "$DEV" rev-parse HEAD)"

if ! FLAKE_DIR="$MAIN" "$MAIN/scripts/rebuild.sh"; then
    git -C "$MAIN" reset -q --hard
    echo "rebuild failed; master is untouched and your changes are still in $DEV."
    exit 1
fi

git -C "$DEV" reset -q --keep master
