#!/bin/bash
# Runs linter before every commit.
# Catches style issues before they reach code review.

echo "Running linter..."

if command -v pnpm &> /dev/null; then
  pnpm lint --quiet 2>&1
  RESULT=$?
elif command -v npm &> /dev/null; then
  npm run lint --quiet 2>&1
  RESULT=$?
elif command -v yarn &> /dev/null; then
  yarn lint --quiet 2>&1
  RESULT=$?
else
  echo "No package manager found. Skipping lint."
  exit 0
fi

if [ $RESULT -ne 0 ]; then
  echo "BLOCKED: Lint errors found. Fix them before committing."
  exit 1
fi

echo "Lint passed."
