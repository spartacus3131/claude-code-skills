# Inference Strategy

When the spec has ambiguities, scan the codebase and infer — don't ask.

| Ambiguity | How to Infer |
|-----------|--------------|
| UI placement | Look at existing patterns in codebase |
| Styling | Match existing design system |
| Error messages | Use tone from existing error handling |
| API structure | Follow existing endpoint patterns |
| State management | Use what the app already uses |
| File location | Follow existing directory structure |

Always state the inference explicitly:

> "Assumption: [what] because [rationale from codebase]"

## Example

**User**: "Add a logout button"

**Spec produced**:

```markdown
## Logout Button

**Outcome**: Users can log out from any page with one click.

**Job**: When I'm done working, I want to end my session securely, so I can protect my account on shared devices.

**Requirements**:
- Logout button in header, right side (next to user avatar)
- Clicking clears auth token from localStorage and context
- Redirects to /login after logout
- Edge case: If logout API fails, still clear local state and redirect

**Not Building**: Confirmation modal, session timeout, "remember me"

**Assumptions**:
- Using existing IconButton component (matches Header.tsx)
- POST /api/auth/logout (matches login pattern)
- Auth state in AuthContext (src/contexts/AuthContext.tsx)

**Done When**:
- [ ] Button visible in header when logged in
- [ ] Clicking logs out and redirects to /login
- [ ] Auth state cleared from context and localStorage
```

Then build it.
