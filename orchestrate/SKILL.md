---
name: orchestrate
description: "Spin up parallel agents to build, research, or review simultaneously. Invoke with '/orchestrate', 'orchestrate this', 'fan out agents', 'parallelize this work', 'spin up a team', or 'multi-agent this'. Use when work can be split across 2-5 independent streams."
---

# Orchestrate

Analyze work, create an Agent Team, assign tasks, and coordinate parallel execution.

## Preflight
- If not in a git repo: "Navigate to a project directory first."
- If work description is vague: ask "What are the 2-5 things you want built/done in parallel?"

## Workflow

**Step 1: Decompose the work** — Identify 2-5 independent streams. Validate independence using [independence-check.md](independence-check.md). If streams share files, flag the conflict and suggest sequencing.

**Step 2: Pick the team shape** — Match streams to agent roles. See [team-shapes.md](team-shapes.md) for patterns (build team, research team, review harness, hybrid).

**Step 3: Spin up the team** — Use TeamCreate, then spawn teammates via Agent tool with `team_name` and descriptive names. Create tasks with TaskCreate and assign with TaskUpdate.

**Step 4: Monitor and merge** — As teammates complete, review outputs. When all done, synthesize results and send shutdown requests. Clean up with TeamDelete.

## Gotchas
- Agents in worktrees can't see each other's changes — if Stream A creates a file that Stream B needs to import, they must run sequentially
- Research agents sometimes return massive dumps — tell them the output format and max length upfront
- If two agents edit the same file in different worktrees, the merge will conflict — check file overlap before spinning up
- Agent context is fresh — they don't see conversation history. Include all relevant context in the agent prompt, don't assume they "know" what you discussed earlier
- Haiku agents are fast but miss nuance in code review — use sonnet minimum for anything that touches business logic

## Rules
- Max 5 teammates per team (more = coordination overhead > speed gain)
- Each teammate gets exactly one task to start — add more only after first task completes
- Always use worktree isolation for teammates that write code
- Never auto-merge — present results for user review before combining
- Prefer haiku-model agents for research tasks, sonnet/opus for code changes
