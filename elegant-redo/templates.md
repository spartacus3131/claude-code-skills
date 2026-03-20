# Elegant Redo Templates

## Step 2: Current Implementation Analysis

```
## Current Implementation Analysis

**Core problem**: [one sentence]

**What it must do**:
- [requirement 1]
- [requirement 2]

**What's wrong with current approach**:
- [issue 1]
- [issue 2]

**The insight for a better approach**:
[The key realization that enables elegance]
```

## Step 3: Elegant Approach Proposal

```
## Elegant Approach

**Key insight**: [the conceptual shift]

**New structure**:
[Describe the new approach in 3-5 sentences]

**Why this is better**:
- [benefit 1]
- [benefit 2]

**Trade-offs**:
- [what we give up, if anything]

This would replace X lines with Y lines and eliminate [specific problems].

Should I proceed with the rewrite?
```

## Step 4: Before vs After Comparison

```
## Before vs After

| Metric | Before | After |
|--------|--------|-------|
| Lines of code | X | Y |
| Files touched | X | Y |
| Key improvement | - | [what's better] |

### The key change

[Explain the conceptual improvement in 2-3 sentences]
```

## Full example

**User**: "This checkout flow works but it's a mess. /elegant-redo"

**Claude**:
```
## Current Implementation Analysis

**Core problem**: Process a multi-step checkout (cart → shipping → payment → confirm)

**What it must do**:
- Validate each step before proceeding
- Preserve state across steps
- Handle failures at any point
- Allow going back

**What's wrong with current approach**:
- State scattered across 4 useState hooks + localStorage
- Validation logic duplicated in each step component
- Error handling inconsistent (some throws, some returns null)
- Back navigation rebuilds state from localStorage (fragile)

**The insight for a better approach**:
This is a state machine. Each step is a state, transitions have guards (validation), and there's one source of truth.

## Elegant Approach

**Key insight**: Replace imperative state management with a checkout state machine using XState (already in dependencies).

**New structure**:
Single checkoutMachine with states: cart, shipping, payment, confirm, complete, error. Each transition validates via guards. Context holds all checkout data. Components just render current state and send events.

**Why this is better**:
- Impossible to be in invalid states
- Back/forward handled by machine
- Error handling is a state, not scattered try/catches

**Trade-offs**:
- Team needs to understand XState (30-min learning curve)

This would replace 280 lines across 4 files with 120 lines in 2 files.

Should I proceed with the rewrite?
```
