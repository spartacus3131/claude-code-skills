# Report Template

## Tech Debt Report

**Scan date**: [date]
**Files scanned**: [count]

### High Severity (X items)

#### 1. [Issue Title]
- **Location**: `path/to/file.ts:42`
- **Pattern**: [what's wrong]
- **Impact**: [why it matters]
- **Suggested fix**: [how to fix]

### Medium Severity (X items)
[Same format]

### Low Severity (X items)
[Same format]

### Summary

| Severity | Count | Estimated Effort |
|----------|-------|------------------|
| High | X | [time] |
| Medium | X | [time] |
| Low | X | [time] |

### Recommended Priority

1. [First thing to fix]
2. [Second thing to fix]
3. [Third thing to fix]

---

## Example Output

**Scan date**: 2026-02-01
**Files scanned**: 47

### High Severity (2 items)

#### 1. Hardcoded API endpoint
- **Location**: `src/lib/api.ts:12`
- **Pattern**: `const API_URL = "https://api.example.com"`
- **Impact**: Can't switch environments without a code change
- **Suggested fix**: Move to environment variable

#### 2. Duplicate form validation
- **Location**: `src/components/LoginForm.tsx` and `src/components/SignupForm.tsx`
- **Pattern**: Same email/password validation logic copied verbatim
- **Impact**: Bug fixes need two changes
- **Suggested fix**: Extract to `src/lib/validation.ts`

### Summary

| Severity | Count | Estimated Effort |
|----------|-------|------------------|
| High | 2 | 1 hour |
| Medium | 5 | 2 hours |
| Low | 8 | 3 hours |
