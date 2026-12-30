#!/usr/bin/env bash
# Safe, stack-independent whitespace check after Claude Code file edits.
# It never stages, modifies, or deletes files.
set -u
command -v git >/dev/null 2>&1 || exit 0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0
git diff --check
