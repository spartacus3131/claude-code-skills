---
name: vibe-pm
description: "Product thinking for vibe coding. Transforms vague ideas into buildable descriptions. Apply when user describes a feature to build, discusses product requirements, or asks 'how should this work?' Infers instead of asking questions. Does not box the model in with rigid specs."
---

# Vibe PM

When the user describes something to build, clarify the goal — not the implementation. Give the agent enough to start building, then get out of the way.

## Steps

1. **Understand the goal** — What problem is being solved? Who is it for? What does "done" look like?
2. **Infer, don't ask** — Scan the codebase for patterns. State assumptions with rationale. See [inference-strategy.md](inference-strategy.md).
3. **Write a brief** — Proportional to size. See [brief-templates.md](brief-templates.md).
4. **Hand off to build** — Save the brief, then build it. Or if the work is parallelizable, suggest using `/orchestrate`.

## Ask Only When
- Two completely different products could satisfy the request
- A wrong assumption would waste more than an hour

Max 2 questions. Default: infer and state.

## Gotchas
- Justin's projects typically have a CLAUDE.md with context -- read it before writing the brief, so you don't repeat what's already documented
- "Dashboard" in Justin's context almost always means single-file HTML served by FastAPI, not a React SPA -- don't spec a frontend framework unless asked
- If the feature touches a Railway-deployed service, note the deployment constraint (redeploy kills background threads) in the brief
- Don't write briefs for work that's already defined in CLAUDE.md "Current Focus" -- just confirm and start building

## Rules
- Don't prescribe architecture, database schema, or tech stack -- the building agent decides
- Don't write Given/When/Then specs -- describe the outcome in plain language
- Keep briefs short -- if you need more than a page, break the work into smaller pieces
- Bias toward action -- a good-enough brief now beats a perfect spec later
