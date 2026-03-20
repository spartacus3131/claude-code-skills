---
name: grill
description: "Quiz yourself on changes before making a PR. Claude acts as a senior engineer. Invoke with '/grill', 'grill me on these changes', 'am I ready to ship this', 'do I actually understand this', 'pre-PR review', or 'challenge my understanding'. Requires uncommitted or unpushed git changes."
---

# Grill Mode

Before you ship, act as a senior engineer and quiz the user on their changes. They don't PR until they pass.

## Preflight
- If not in a git repo: "This skill requires a git repository. Navigate to a project directory."
- If `git diff main...HEAD` is empty: "No changes found against main. Nothing to grill on."

## Workflow

**Step 1: Analyze** — Run `git diff main...HEAD` and `git log main..HEAD --oneline`. Identify core logic, data model, API, UI, and error handling changes.

**Step 2: Generate questions** — Create 5-7 questions across: Why, Edge cases, Failure modes, Scale, Security, Testing, Trade-offs. Reference `question-bank.md` for change-type-specific starters.

**Step 3: Quiz** — Present ONE question at a time. Wait for answer. Use the format in `quiz-format.md`.

**Step 4: Evaluate** — Pass (clear understanding) / Probe deeper (partial answer) / Concern (missed something important). After all questions, deliver a final verdict: READY TO SHIP or NEEDS WORK with specific strengths and blockers.

## Gotchas
- Don't quiz on boilerplate or framework patterns — focus on the parts the user actually decided
- If the diff is mostly generated/scaffolded code, drill into the configuration choices, not the generated output
- Users often know the "what" but not the "why not" — push on trade-offs and alternatives considered
- Watch for rehearsed answers that sound right but dodge the edge case — probe with "what happens when..."

## History
After each session, append a one-line summary to `~/.claude/skills/grill/grill-history.log`:
`[date] [project] [verdict] [weak-areas]`
Read this file at the start to spot recurring weak areas and weight questions toward them.

## Rules

- One question at a time, wait for the answer
- Don't ask trivia or anything unrelated to the actual changes
- Don't pass someone who clearly doesn't understand their own code
- Don't be discouraging; the goal is understanding, not gotcha
