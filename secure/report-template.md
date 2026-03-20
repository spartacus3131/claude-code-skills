# Security Report Template

## Format

```markdown
# Security Audit — [Project Name]
**Mode:** Code Audit | Threat Model
**Date:** YYYY-MM-DD
**Scope:** [files/features scanned]

## Summary
- **CRITICAL:** X findings
- **HIGH:** X findings
- **MEDIUM:** X findings
- **LOW:** X findings

## Findings

### CRITICAL

#### [C1] [Title]
- **File:** `path/to/file.py:line`
- **Category:** [Secrets | Injection | Auth | etc.]
- **Description:** What the issue is
- **Risk:** What an attacker could do
- **Fix:** Specific remediation steps

---

### HIGH
[Same format]

### MEDIUM
[Same format]

### LOW
[Same format]

## Clean Areas
- [Things that were checked and look good — builds confidence]

## Recommended Next Steps
1. [Priority-ordered actions]
```

## Rules
- Always include the Summary counts even if all zeros
- Group findings by severity, not by category
- Include file path and line number for every code finding
- "Fix" must be specific and actionable, not generic advice
- Include "Clean Areas" to show what was checked — absence of findings matters
