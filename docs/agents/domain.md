# Domain Docs

## Layout

This project uses a **single-context** layout:

- `CONTEXT.md` at the repo root — the project's domain language, architecture, and key concepts
- `docs/adr/` at the repo root — architectural decision records (ADRs)

## Consumer Rules

Skills that read domain docs (`improve-codebase-architecture`, `diagnose`, `tdd`) follow these rules:

1. Read `CONTEXT.md` first to learn the project's domain language before making changes
2. Read relevant ADRs from `docs/adr/` to understand past architectural decisions
3. Use the domain language from `CONTEXT.md` when naming variables, functions, and types
4. Do not contradict an ADR without proposing an amendment first
5. If `CONTEXT.md` does not exist yet, the skill should prompt the user to create one before proceeding
