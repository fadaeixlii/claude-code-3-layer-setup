---
description: Open a pull request with auto-filled summary from commit history.
allowed-tools: [Bash, Read]
---

# Create Pull Request

1. Run `git log main..HEAD --oneline` to get all commits on this branch.
2. Run `git diff main...HEAD --stat` to get changed files summary.
3. Draft a PR body:
   - **Summary:** 1-3 bullet points synthesized from commits
   - **Changes:** list of files changed with one-line descriptions
   - **Test plan:** checklist based on what was modified
4. Run `gh pr create --title "[title from branch name]" --body "[body]"`.
5. Return the PR URL.
