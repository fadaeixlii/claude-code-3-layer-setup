---
description: Create a git branch and ticket description from a one-liner.
argument-hint: <short task description>
allowed-tools: [Bash, Read, Write]
---

# Create Ticket

1. Parse the user's one-liner: $ARGUMENTS
2. Generate a branch name: `feat/[slug]` or `fix/[slug]` (lowercase, hyphens, max 50 chars).
3. Run `git checkout -b [branch-name]`.
4. Create a ticket description file at `.tickets/[branch-name].md` with:
   - Title
   - Problem statement (1-2 sentences)
   - Acceptance criteria (3-5 bullet points)
   - Files likely affected (scan the codebase)
5. Return the branch name and ticket path.
