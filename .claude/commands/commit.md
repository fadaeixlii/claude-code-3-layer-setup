---
description: Stage changes, generate a conventional commit message from the diff.
allowed-tools: [Bash, Read]
---

# Smart Commit

1. Run `git diff --staged`. If empty, run `git diff` and show unstaged changes.
2. Ask the user which files to stage if nothing is staged.
3. Analyze the diff and generate a conventional commit message:
   - Format: `type(scope): description`
   - Types: feat, fix, refactor, docs, test, chore, style, perf
   - Scope: the primary file or module affected
   - Description: what changed and why, under 72 characters
4. Show the message to the user. If approved, run `git commit -m "message"`.
5. Never use --no-verify. If hooks fail, report the error.
