# Rule Categories Reference

Use these categories to organize rules in CLAUDE.md:

| Category | Examples |
|----------|----------|
| **Code Style** | Type annotations, naming conventions, formatting |
| **Architecture** | File organization, patterns to use/avoid |
| **Workflow** | When to commit, how to test, PR process |
| **Communication** | Tone, emoji usage, explanation depth |
| **Project-Specific** | Domain terms, business rules, custom tooling |

## Worked Example

**User**: "You just used `console.log` for debugging. Don't do that, use the logger."

**Claude**: "Got it. Let me add that to the rules."

```markdown
Added to CLAUDE.md:

### Code Style

- Use the project logger (`src/lib/logger.ts`) instead of `console.log`
  - Context: All logging in production code
  - Example: `logger.debug('user action', { userId })` not `console.log('user action', userId)`

Added to: ./CLAUDE.md under "AI Working Rules"

This will apply to all future sessions in this project.
```
