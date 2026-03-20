---
name: kickoff
description: "Bootstrap a new vibe coding project from scratch. Creates git repo, CLAUDE.md, project structure, and optionally links Railway. Invoke with '/kickoff', 'start a new project', 'bootstrap this', 'init a new project', or 'set up a new app'. Use when starting from zero."
---

# Kickoff

Bootstrap a new project with everything an agent needs to start building.

## Preflight
- Ask for: project name and one-sentence description of what it does.
- If already in a git repo with a CLAUDE.md: "This project is already set up. Did you mean to start a new one?"

## Workflow

**Step 1: Create the project** — Make the directory, `git init`, create `.gitignore` (Node or Python as appropriate).

**Step 2: Create CLAUDE.md** — Use the template from the Vibe Coding guide. Fill in the project name and description. Set "Current Focus" to "Initial build."

**Step 3: Create minimal structure** — Based on what the user described:
- `ai-plans/decisions/` for decision records
- `src/` or appropriate source directory
- Don't over-scaffold — let the agent create files as needed during build

**Step 4: Optional integrations** — Ask once:
- "Want me to create a GitHub repo?" → `gh repo create`
- "Want me to link a Railway project?" → Railway MCP tools

**Step 5: Initial commit** — Stage everything, commit as "Initial project setup."

**Step 6: Orient** — Show what was created and suggest: "Ready to build. Describe what you want, or use plan mode (Shift+Tab twice) to think through it first."

## Gotchas
- Don't create a README.md — CLAUDE.md is the project's source of truth, a README just creates drift
- Justin's projects almost always end up on Railway — ask about Railway linking even if not mentioned
- FastAPI + SQLite + single-file HTML dashboard is the most common pattern — if user says "API" or "dashboard", default to this unless told otherwise
- Always create `.gitignore` before first commit — Python projects need `__pycache__/`, `.env`, `*.db`; Node needs `node_modules/`, `.env`
- Don't scaffold test directories upfront — Justin's projects add tests when they're needed, not at kickoff

## Rules
- Keep it minimal — don't create files the agent doesn't need yet
- Don't pick a tech stack unless the user specifies one — let the building agent decide
- One commit, then hand off to the user
