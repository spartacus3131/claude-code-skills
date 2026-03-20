# Independence Check

Before parallelizing, verify streams won't collide.

## Quick Check Matrix

For each pair of streams, ask:

| Question | If Yes |
|----------|--------|
| Do they touch the same files? | Cannot parallelize — sequence them |
| Do they touch the same DB tables? | Cannot parallelize — sequence them |
| Does one depend on the other's output? | Cannot parallelize — sequence them |
| Do they share imports/types but not implementation? | Safe — parallelize with shared types noted |
| Are they entirely different domains? | Safe — parallelize freely |

## Conflict Resolution

If 2 of 5 streams conflict:
1. Merge the conflicting streams into one task
2. Parallelize the remaining 3-4

If most streams conflict:
1. Recommend sequential execution instead
2. Offer to use `/parallel-session` for worktree-based branching as alternative
