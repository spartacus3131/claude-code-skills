---
name: meta-rule
description: "Update CLAUDE.md with a new rule after a correction. Use when Claude makes a mistake you don't want repeated. Invoke with '/meta-rule' or 'update your rules so you don't do that again'."
---

# Meta-Rule: Self-Improving Rules

Capture a correction as a rule in CLAUDE.md so the mistake doesn't repeat.

## Workflow

### Step 1: Identify the Mistake
Infer or ask: what happened, why was it wrong, is this project-specific or general?

### Step 2: Generalize the Pattern
Transform the specific mistake into a general rule.
See: [rule-patterns.md](rule-patterns.md) for mistake-to-rule examples.

### Step 3: Write the Rule
Use the format in [output-format.md](output-format.md). See [rule-categories.md](rule-categories.md) for categories.

### Step 4: Find the Right Place
- Project-specific mistake → `./CLAUDE.md`
- General mistake → `~/.claude/CLAUDE.md`
If no Rules section exists, create `## AI Working Rules`.

### Step 5: Add and Confirm
Write the rule. Confirm with: `Added to CLAUDE.md: > [the rule]`

## Gotchas
- Check existing CLAUDE.md rules before adding -- duplicate rules degrade context quality
- Rules that are too specific ("don't use X in file Y") won't generalize -- always frame as a pattern
- Home directory CLAUDE.md (`~/CLAUDE.md`) is already large -- prefer project-level CLAUDE.md unless the rule truly applies everywhere
- Don't add rules for things Claude already does by default (e.g., "use descriptive variable names") -- only for behaviors that override defaults or encode project-specific knowledge

## Rules
- Only add rules for repeatable patterns, not one-off situations
- Never add vague rules ("be careful with X") or duplicates
