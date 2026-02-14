#!/usr/bin/env bash
set -uo pipefail

# Remove worktree and temp files created by worktree-setup.sh.
# Expects CR_PATCH and CR_WORKTREE as arguments or environment variables.
# Intentionally does not use set -e — must attempt all cleanup steps.

CR_WORKTREE="${1:-${CR_WORKTREE:-}}"
CR_PATCH="${2:-${CR_PATCH:-}}"

status=0

if [ -n "$CR_WORKTREE" ] && [ -d "$CR_WORKTREE" ]; then
  git worktree remove --force "$CR_WORKTREE" 2>/dev/null || {
    echo "warning: git worktree remove failed, removing manually" >&2
    rm -rf "$CR_WORKTREE"
    # prune stale worktree entry
    git worktree prune 2>/dev/null || true
  }
else
  echo "warning: worktree path missing or not a directory: $CR_WORKTREE" >&2
  status=1
fi

if [ -n "$CR_PATCH" ]; then
  rm -f "$CR_PATCH"
else
  echo "warning: no patch path provided" >&2
  status=1
fi

exit $status
