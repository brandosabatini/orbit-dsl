#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
REPO_URL="https://github.com/brandosabatini/orbit-dsl.git"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git init -b main
fi

if ! git config user.name >/dev/null || ! git config user.email >/dev/null; then
  echo "Configure your Git commit identity first (see PUBLISHING.md)." >&2
  exit 2
fi

if ! git rev-parse --verify HEAD >/dev/null 2>&1; then
  git add -A
  git commit -m "Initial ORBIT DSL implementation"
else
  git add -A
  if ! git diff --cached --quiet; then
    git commit -m "Update ORBIT DSL project"
  fi
fi

if git remote get-url origin >/dev/null 2>&1; then
  CURRENT_ORIGIN="$(git remote get-url origin)"
  if [[ "$CURRENT_ORIGIN" != "$REPO_URL" ]]; then
    echo "origin already points to $CURRENT_ORIGIN, expected $REPO_URL" >&2
    exit 2
  fi
else
  git remote add origin "$REPO_URL"
fi

# Safely integrate GitHub's initial commit (e.g. a LICENSE created on the website).
git fetch origin main
if ! git merge-base HEAD origin/main >/dev/null 2>&1; then
  echo "Remote main has an unrelated history; merging it without force-push."
  git merge --no-edit --no-ff --allow-unrelated-histories origin/main || {
    echo "Merge conflict detected. Resolve conflicts, commit the merge, then rerun this script." >&2
    exit 3
  }
else
  git merge --no-edit origin/main || {
    echo "Merge conflict detected. Resolve conflicts, commit the merge, then rerun this script." >&2
    exit 3
  }
fi

git push -u origin main
