---
description: Capture a lesson learned and save it to project documentation.
argument-hint: <what you just learned>
allowed-tools: [Read, Write]
---

# Capture Lesson

1. Take the user's input: $ARGUMENTS
2. Create or append to `docs/lessons-learned.md`:
   - **Date:** today's date
   - **Context:** what was being worked on
   - **Lesson:** the key insight
   - **Action:** what to do differently next time
3. If the lesson relates to a recurring mistake, suggest adding a rule
   to CLAUDE.md to prevent it automatically.
