---
name: refactor-skill
description: "Audit and refactor a Claude Code skill to follow best practices. Use when user says 'refactor this skill', 'make this skill better', 'slim down this skill', or 'audit my skill'. Takes a skill path or name as argument."
---

# Refactor Skill

Audit a Claude Code skill against best practices, then refactor it to be lean and effective.

## Steps

1. **Read the skill.** Read the target SKILL.md and any supporting files. Measure line count. Identify the skill's single job.

2. **Audit against best practices.** Score each dimension and report findings:
   - **Bloat**: Lines that instruct Claude to do things it already does by default (e.g. "be helpful", "use markdown", generic error handling). These should be deleted.
   - **Separation**: Reference content (tables, examples, templates) that belongs in supporting files, not SKILL.md. Move to `examples.md`, `reference.md`, or similar.
   - **Frontmatter**: Is the description keyword-rich for auto-invocation? Are `disable-model-invocation`, `allowed-tools`, or `context` needed?
   - **Structure**: Does it use numbered steps for task skills, or clear sections for reference skills? Is there a single responsibility?
   - **Line count**: Target 18-30 lines for task skills. Reference skills can be longer but SKILL.md should stay under 100 lines with heavy content in supporting files.

3. **Present the refactor plan.** Show: current line count vs target, what gets deleted, what moves to supporting files, and the proposed new SKILL.md. Ask user to confirm before writing.

4. **Implement.** Write the refactored SKILL.md and any new supporting files. Delete nothing without confirmation. Show before/after line counts.

## Gotchas
- Skills with hooks or config.json files need extra care -- don't accidentally remove configuration during refactor
- The description field is a trigger mechanism, not a summary -- optimize it for when the skill should fire, not what it does
- Supporting files referenced via `[file.md](file.md)` syntax enable progressive disclosure -- don't inline them into SKILL.md during refactor
- Check the skill-feedback.md log for known issues with the skill before refactoring -- those are the highest-priority fixes
