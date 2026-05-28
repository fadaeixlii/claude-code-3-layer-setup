#!/bin/bash
# Prevents committing .env files, credentials, or secrets.
# Catches it before the commit happens — no cleanup needed.

STAGED=$(git diff --cached --name-only)
BLOCKED_PATTERNS=".env credentials secrets.json .pem private.key id_rsa"

for pattern in $BLOCKED_PATTERNS; do
  MATCH=$(echo "$STAGED" | grep "$pattern")
  if [ -n "$MATCH" ]; then
    echo "BLOCKED: Attempting to commit '$MATCH'."
    echo "Remove it from staging: git reset HEAD $MATCH"
    echo "Add it to .gitignore if it isn't already."
    exit 1
  fi
done
