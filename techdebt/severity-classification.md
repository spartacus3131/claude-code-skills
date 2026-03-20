# Severity Classification

## High (Fix Soon)

| Pattern | How to Find | Why It Matters |
|---------|-------------|----------------|
| Duplicated logic | Functions with >70% similar code | Bug fixes need N changes |
| Dead code | Unused exports, unreachable branches | Confusion, bloat |
| Hardcoded secrets | API keys, passwords in code | Security risk |
| TODO/FIXME/HACK | Comments with these keywords | Known problems |
| Console.log in production | `console.log` outside dev utils | Noise, potential leaks |

## Medium (Plan to Fix)

| Pattern | How to Find | Why It Matters |
|---------|-------------|----------------|
| Inconsistent naming | `getUserData` vs `fetchUser` | Cognitive load |
| Mixed async patterns | Callbacks + promises + async/await | Hard to maintain |
| Large files | >400 lines | Hard to navigate |
| Deep nesting | >4 levels of indentation | Hard to read |
| Implicit any (TS) | `any` types, missing types | Type safety gaps |

## Low (Nice to Have)

| Pattern | How to Find | Why It Matters |
|---------|-------------|----------------|
| Old dependencies | `npm outdated` | Security, features |
| Missing tests | Low coverage areas | Regression risk |
| Inconsistent formatting | Mixed styles | Nitpicky PRs |
