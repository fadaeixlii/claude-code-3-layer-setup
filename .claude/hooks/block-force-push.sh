#!/bin/bash
# Blocks direct pushes to protected branches.
# Claude can't bypass this — it runs outside the AI.

BRANCH=$(git rev-parse --abbrev-ref HEAD)

if echo "$BRANCH" | grep -qE '^(main|master|staging|production)$'; then
  echo "BLOCKED: Direct push to '$BRANCH' is not allowed."
  echo "Create a feature branch and open a PR instead."
  echo "  git checkout -b feat/your-feature"
  exit 1
fi
