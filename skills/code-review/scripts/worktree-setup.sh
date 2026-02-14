#!/usr/bin/env bash
set -euo pipefail

# Create isolated worktree with staged changes applied.
# Prints CR_PATCH and CR_WORKTREE paths for the caller.

if ! git rev-parse --is-inside-work-tree &>/dev/null; then
  echo "error: not inside a git repository" >&2
  exit 1
fi

CR_PATCH=$(mktemp)
CR_WORKTREE=$(mktemp -d)

git diff --cached > "$CR_PATCH"

if [ ! -s "$CR_PATCH" ]; then
  rm -f "$CR_PATCH"
  rmdir "$CR_WORKTREE"
  echo "error: no staged changes to review" >&2
  exit 1
fi

git worktree add --detach "$CR_WORKTREE" HEAD --no-checkout
cd "$CR_WORKTREE"
git checkout HEAD -- .
git apply "$CR_PATCH"

echo "CR_PATCH=$CR_PATCH"
echo "CR_WORKTREE=$CR_WORKTREE"
