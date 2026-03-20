# Brief Templates

Proportional to the size of the work. Smaller work = shorter brief.

## Tiny (< 30 min)

2-3 sentences. Just do it.

"Add a logout button to the header. Clears the session, redirects to /login."

## Small (< 2 hours)

```
## [Feature]

**Goal**: [One sentence — what should the user be able to do?]

**What it does**:
- [Behavior 1]
- [Behavior 2]
- Edge case: [what happens when X]

**Not building**: [What's explicitly out of scope]

**Assumptions**: [What you inferred from the codebase and why]
```

## Medium (half-day to 2 days)

```
## [Feature]

**Goal**: [One sentence]

**What it does**:
- [Behavior 1]
- [Behavior 2]
- [Behavior 3]

**Edge cases**:
- [Scenario] → [What should happen]
- [Scenario] → [What should happen]

**Not building**: [Scope boundaries]

**Assumptions**: [Inferences with rationale]

**Done when**: [2-3 plain language criteria]
```

## Big (3+ days)

Use medium template but break into 2-4 chunks. Each chunk is independently buildable. Note dependencies between chunks.

Consider suggesting `/orchestrate` to parallelize the chunks.
