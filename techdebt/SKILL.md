---
name: techdebt
description: "Find technical debt, duplicated code, and inconsistencies in the current codebase. Invoke with '/techdebt', 'find tech debt', 'audit this codebase', 'what's messy in here', 'find code smells', 'find duplicate logic', or 'what needs cleanup'. Requires a code project in the current directory."
---

# Tech Debt Finder

Scan the codebase for technical debt and report findings with severity and suggested fixes.

## Preflight
- If no code files in current directory: "No code found. Run this from a project directory."
- Detect the dominant language first (see `scan-commands.md`) to run the right scans.

## Steps

1. **Quick scan** — run `scripts/scan.sh` for auto-detection, or see `scan-commands.md` for language-specific commands.
2. **Structural analysis** — find large files (>400 lines), duplicate logic, and inconsistent patterns.
3. **Classify findings** — High / Medium / Low severity. See `severity-classification.md`.
4. **Report** — output using the template in `report-template.md`. Include location, pattern, impact, and fix for each item.

## Gotchas
- Single-file HTML dashboards (common in Justin's projects) will always flag as "large file" — focus on logic duplication within them, not file size
- FastAPI projects with SQLite often have raw SQL — this is tech debt only if there's no parameterization, not just because it's not an ORM
- Don't flag Railway Procfile patterns as debt — single worker + gunicorn is intentional for background thread safety
- `scripts/` directories with one-off files are common in Justin's projects — flag only if they duplicate src/ logic

## Scope Rules

- Skip style issues if a linter is configured
- Skip console.logs in test/spec files
- Don't recommend rewriting working code for aesthetics only
