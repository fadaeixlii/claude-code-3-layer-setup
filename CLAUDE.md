# [Project Name]

## Stack
- Language: TypeScript
- Framework: Next.js
- Database: PostgreSQL
- Package manager: pnpm

## Commands
- Dev: `pnpm dev`
- Build: `pnpm build`
- Test: `pnpm test`
- Lint: `pnpm lint`

## File structure
- src/components/ — React components
- src/lib/ — shared utilities
- src/app/ — Next.js app router pages
- src/server/ — API routes and server logic
- tests/ — test files mirror src/ structure

## Conventions
- Naming: camelCase for variables, PascalCase for components
- Imports: absolute paths via @/ alias
- Commits: conventional commits (feat/fix/refactor/docs/test)
- Branches: feat/[slug] or fix/[slug] from main
- Tests: colocate test files next to source files

## Style preferences
- Prefer const over let
- Prefer early returns over nested if/else
- Prefer named exports over default exports
- Max file length: 300 lines. Split if longer.
- No console.log in committed code (use proper logger)

## What NOT to do
- Don't push directly to main (use PRs)
- Don't commit .env files
- Don't add dependencies without checking bundle size
- Don't skip TypeScript strict mode
