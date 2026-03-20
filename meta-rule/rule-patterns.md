# Mistake-to-Rule Patterns

## Transformation Examples

| Specific Mistake | General Rule |
|------------------|--------------|
| "You used `any` type in that function" | "Always use explicit types, never `any`" |
| "You created a new file when you should have edited" | "Prefer editing existing files over creating new ones" |
| "You wrote tests before I asked" | "Only write tests when explicitly requested" |
| "You used emojis in the commit message" | "No emojis in commit messages" |
| "You used `console.log` instead of the logger" | "Use project logger (`src/lib/logger.ts`), never `console.log`" |
| "You explained too much, just do it" | "Skip explanation unless asked; act first" |

## Good Rule Checklist

- **Specific**: Not "write good code" but "use early returns instead of nested ifs"
- **Actionable**: Followable without judgment calls
- **Scoped**: Clear when it applies

## Proactive Suggestion

If the same mistake has been corrected twice, proactively suggest:

```
I notice I've [done X] twice and you've corrected me both times. Want me to add a rule for this?
```
