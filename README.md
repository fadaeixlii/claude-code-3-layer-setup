# Claude Code 3-Layer Setup

Your CLAUDE.md rules are suggestions, not rules. Claude follows them about 70% of the time.

This repo gives you the 3-layer enforcement model that gets you to 100%.

## The 3 Layers

| Layer | Compliance | What it does |
|---|---|---|
| `CLAUDE.md` | ~70% | Style preferences, conventions, project context |
| `.claude/hooks/` | 100% | Shell scripts that block dangerous actions |
| `.claude/commands/` | 100% | Slash commands for repeatable workflows |

## What's Inside

```
.
├── CLAUDE.md                          # 40-line template (style only)
├── .claude/
│   ├── settings.json                  # Hook registration
│   ├── hooks/
│   │   ├── block-force-push.sh        # Blocks push to main/staging
│   │   ├── block-env-commit.sh        # Blocks .env and secrets
│   │   └── run-lint.sh                # Runs linter before commit
│   └── commands/
│       ├── ticket.md                  # /ticket — branch + description
│       ├── commit.md                  # /commit — smart conventional commit
│       ├── create-pr.md               # /create-pr — PR with auto summary
│       ├── review-pr.md               # /review-pr — diff review + scoring
│       ├── dev.md                     # /dev — start dev server
│       ├── litellm-check.md           # /litellm-check — validate proxy config
│       └── learn.md                   # /learn — capture lessons learned
```

## Quick Setup

### 1. Copy CLAUDE.md to your project root

```bash
cp CLAUDE.md /path/to/your/project/CLAUDE.md
```

Edit the values (stack, commands, file structure) to match your project.

### 2. Copy the .claude folder to your project

```bash
cp -r .claude /path/to/your/project/.claude
```

This gives you hooks + commands + settings in one shot.

### 3. Make hooks executable

```bash
chmod +x /path/to/your/project/.claude/hooks/*.sh
```

### 4. Restart Claude Code

Close and reopen Claude Code (or run `/quit` and relaunch).
Type `/` to see your 7 commands in the list.

## How It Works

**CLAUDE.md** is loaded every session as context. Claude reads it, but it's not enforced.
Good for: naming conventions, file structure hints, preferred libraries, test commands.

**Hooks** are shell scripts registered in `.claude/settings.json`. They run **outside** the AI.
Claude cannot skip them. Good for: blocking force-push, preventing secret commits, running linters.

**Commands** are markdown files in `.claude/commands/`. You invoke them with `/name`.
Every step runs. Good for: creating branches, writing commits, opening PRs, running reviews.

### The Decision Rule

Ask one question about each rule in your CLAUDE.md:

**"What happens if Claude ignores this?"**

- Nothing breaks? Keep it in **CLAUDE.md**
- Production risk? Move to a **hook**
- Multi-step workflow? Make it a **command**

## The 7 Commands

| Command | What it does | Time saved |
|---|---|---|
| `/ticket` | Creates branch + ticket description from a one-liner | 5 min |
| `/commit` | Stages, diffs, writes conventional commit message | 3 min |
| `/create-pr` | Opens PR with auto-filled summary from commits | 5 min |
| `/review-pr` | Reads diff, flags security/logic/style issues | 10 min |
| `/dev` | Starts dev server with correct environment | 2 min |
| `/litellm-check` | Validates LiteLLM proxy config and model routing | 5 min |
| `/learn` | Captures a lesson learned to project docs | 2 min |

20+ runs/day. ~60 minutes saved daily.

## The 3 Hooks

| Hook | Trigger | What it blocks |
|---|---|---|
| `block-force-push.sh` | pre-push | Direct pushes to main, master, staging, production |
| `block-env-commit.sh` | pre-commit | Committing .env, credentials, secrets, .pem, private keys |
| `run-lint.sh` | pre-commit | Commits with lint errors |

## Customizing

### Edit CLAUDE.md
Replace the placeholder values with your actual stack, commands, and conventions.
Keep it under 200 lines. Claude deprioritizes content past that.

### Add your own hooks
Create a new `.sh` file in `.claude/hooks/`, then register it in `.claude/settings.json`.

### Add your own commands
Create a new `.md` file in `.claude/commands/` with this frontmatter:

```yaml
---
description: What this command does
argument-hint: <optional arguments>
allowed-tools: [Bash, Read, Write]
---
```

Then write the steps in markdown. Restart Claude Code.

## Before and After

**Before:**
- 340 lines of CLAUDE.md
- Claude ignored instructions past line ~200
- "NEVER push to main" was a suggestion

**After:**
- 40 lines of CLAUDE.md. Style only.
- 3 hook scripts. Safety enforced structurally.
- 7 commands. Workflows run on demand.
- Zero ignored instructions.

---

Built by [Mohammad M.](https://linkedin.com/in/mohammadmkh) | Running on [aim2balance.ai](https://aim2balance.ai) with 10,000+ daily sessions.

Star this repo if it saved you time. Follow for more production Claude Code patterns.
