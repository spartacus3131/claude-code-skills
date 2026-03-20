---
name: elegant-redo
description: "Scrap the current approach and implement the elegant solution. Invoke with '/elegant-redo', 'redo this elegantly', 'this is working but messy — rewrite it', 'too many conditionals', 'this feels wrong', or 'what's the clean version'. Use after a working-but-messy implementation exists."
---

# Elegant Redo

After a working but messy implementation, step back and redesign from scratch. The goal is the solution you'd be proud to show a senior engineer.

## Preflight
- If not in a git repo: "This skill requires a git repository with existing changes."
- If `git diff main...HEAD --stat` is empty: "No changes found. Make some changes first, then redo."

## Workflow

**Step 1: Identify what exists** — Run `scripts/analyze-diff.sh` or `git diff main...HEAD --stat`. Read the current implementation and note: what problem it solves, inputs/outputs, edge cases handled, and where it's messy.

**Step 2: Extract the essence** — Before rewriting, articulate the core problem in one sentence, what the new version must do, what's wrong with the current approach, and the key insight that enables a better solution. Use the analysis template in `templates.md`.

**Step 3: Propose the elegant approach** — Describe the new structure in 3-5 sentences, why it's better, and any trade-offs. Reference `elegance-patterns.md` for common transformations. Don't start coding yet.

**Step 4: Get confirmation** — State "This would replace X lines with Y lines and eliminate [specific problems]. Should I proceed?" Then implement: delete old code (don't comment it out), handle errors as part of the design, name things clearly. Close with a before/after comparison using the table in `templates.md`.

## Gotchas
- "Elegant" does not mean "fewer lines" — a 3-line list comprehension that nobody can read is worse than 8 clear lines
- Don't abstract patterns that only appear twice — wait for the third instance
- If the messy code has working error handling, preserve every error path in the redo — the most common redo regression is dropping edge cases
- Railway-deployed services can't have downtime — if the redo changes the API contract, flag it before proceeding

## Rules

- Elegance means obvious, minimal, robust, and idiomatic — not clever or abstract for its own sake
- Don't rewrite working code without a clear improvement thesis
- Don't change APIs without considering downstream impact
