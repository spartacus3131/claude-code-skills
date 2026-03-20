# Team Shapes

Pick the shape that matches the work. All shapes follow Boris Cherny's principle: give agents freedom to build, then verify the output — don't box them in with rigid process.

## Build Team
**When:** 2-5 independent features or modules to implement
**Shape:** Each teammate owns a feature in an isolated worktree. Builders have full freedom on approach — no prescribed TDD or process. They verify their own work by running it.
**Agent type:** `general-purpose` with `isolation: "worktree"`
**Model:** sonnet or opus for code changes

```
Lead (you) ──┬── builder-auth (worktree)
              ├── builder-api (worktree)
              └── builder-ui (worktree)
```

**Builder instructions:** "Build [feature]. Verify it works by running tests, starting the server, or whatever confirms success. Fix anything broken before reporting back."

## Research Team
**When:** Need intel from multiple sources or angles simultaneously
**Shape:** Each teammate researches one angle, returns findings
**Agent type:** `Explore` for codebase, `general-purpose` for web research
**Model:** haiku for cost efficiency

```
Lead (you) ──┬── researcher-competitors
              ├── researcher-market
              └── researcher-technical
```

## Review Harness (Anthropic's "Dev Harness" pattern)
**When:** Code exists and needs quality verification
**Shape:** 3 bug hunters + 1 adversarial verifier
**Agent type:** `general-purpose` for all (need tool access for testing)
**Model:** sonnet for reviewers, opus for adversarial verifier

```
Lead (you) ──┬── reviewer-security
              ├── reviewer-performance
              ├── reviewer-correctness
              └── verifier-adversarial
```

**Verifier role:** Challenge every proposed fix. Ask "what if this is wrong?" Run edge cases. Only approve when reasoning is sound.

## Build → Verify (Default for real projects)
**When:** Building features AND want quality checks. This is the recommended default.
**Philosophy:** Builders get full autonomy. Verifiers pressure-test after. This mirrors Anthropic's internal model: generate parallel outputs with specialized agents, then use additional agents to pressure-test.

**Phase 1: Build** — Builders implement in isolated worktrees. No rigid process imposed. Each builder self-verifies (runs code, checks output) before reporting done.

```
Phase 1: Build ──┬── builder-a (worktree) — "build it, verify it runs"
                  ├── builder-b (worktree) — "build it, verify it runs"
                  └── builder-c (worktree) — "build it, verify it runs"
```

**Phase 2: Verify** — Once builders report done, spin up the harness. Reviewers look for what builders missed. Verifier challenges everything.

```
Phase 2: Verify ──┬── reviewer-bugs — "find bugs, run edge cases"
                   ├── reviewer-security — "find vulnerabilities"
                   └── verifier-adversarial — "challenge all assumptions"
```

**Phase 3: Fix** — Route verification findings back to builders. Each builder fixes issues in their worktree. Re-verify if needed (max 3 iterations).

```
Phase 3: Fix ──┬── builder-a — "fix: [specific issues from verify]"
                └── builder-b — "fix: [specific issues from verify]"
```

**Two rules:**
1. Never run build and verify on the same code simultaneously
2. Max 3 build→verify iterations — if it's not right after 3, the approach is wrong
