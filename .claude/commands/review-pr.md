---
description: Review the current branch diff and flag issues before pushing.
allowed-tools: [Bash, Read]
---

# Code Review

1. Run `git diff main...HEAD` to get the full diff.
2. Review for:
   - Security issues (hardcoded secrets, SQL injection, XSS, exposed API keys)
   - Logic errors (off-by-one, null checks, race conditions)
   - Missing error handling at system boundaries
   - Inconsistent naming or patterns vs the rest of the codebase
   - Dead code or unused imports
   - Missing tests for new logic
3. Score: SHIP IT / MINOR ISSUES / BLOCKING ISSUES
4. List each finding with file:line and a one-sentence fix suggestion.
5. If ship or minor, suggest the commit message for the fix.
