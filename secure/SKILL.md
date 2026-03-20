---
name: secure
description: "Security audit for code and architecture. Scans for vulnerabilities before commit (OWASP top 10, exposed secrets, auth gaps, injection, insecure deps) or threat-models during planning. Invoke with '/secure', 'security check', 'is this secure', 'audit security', 'check for vulnerabilities', 'threat model this', or 'what are the security risks'. Works in two modes: code audit (when code exists) and threat model (during planning)."
---

# Secure

One skill, two modes. Detects context automatically.

## Mode Detection

- **Code audit mode**: There are changed files (`git diff --stat` or new files), OR user points at specific code/files. Run the vulnerability scan.
- **Threat model mode**: User is discussing architecture, planning a feature, or no code exists yet. Run the threat model.
- If ambiguous, ask: "Want me to scan existing code or threat-model the design?"

---

## Mode 1: Code Audit (Pre-Commit)

### Preflight
- If not in a git repo: "Navigate to a project directory first."
- Detect language/framework from project files.

### Scan Checklist

Run through each category against the changed/target files. See `checklist.md` for detailed checks per category.

| Category | What to find |
|----------|-------------|
| **Secrets & credentials** | Hardcoded API keys, tokens, passwords, .env files in commits, secrets in logs |
| **Injection** | SQL injection, command injection, XSS, template injection, path traversal |
| **Authentication & authorization** | Missing auth checks, broken access control, privilege escalation, insecure session handling |
| **Data exposure** | Sensitive data in responses, verbose error messages, PII in logs, missing encryption |
| **Dependencies** | Known CVEs in packages, outdated deps with security patches, unused deps with large attack surface |
| **Configuration** | Debug mode in production, CORS misconfiguration, missing security headers, insecure defaults |
| **API security** | Missing rate limiting, no input validation, mass assignment, broken object-level auth |
| **Infrastructure** | Exposed ports, missing HTTPS, insecure Railway/deploy config, open database access |

### Workflow

1. **Scope** — `git diff --stat` to see what changed. Read the changed files.
2. **Scan** — Walk through each checklist category against the code. Use `checklist.md` for specific patterns to search.
3. **Check dependencies** — If package.json/requirements.txt/Pipfile exists, check for known issues. Run `npm audit` or `pip-audit` if available.
4. **Check for secrets** — Grep for patterns: API keys, tokens, passwords, connection strings. See `secret-patterns.md`.
5. **Classify** — Rate each finding: CRITICAL / HIGH / MEDIUM / LOW. See `severity.md`.
6. **Report** — Use the format in `report-template.md`. Group by severity.
7. **Offer to fix** — For CRITICAL and HIGH, offer specific fixes. Don't auto-fix.

### Rules
- Never dismiss a finding as "probably fine" — flag it and let the user decide
- If a secret is found, flag it as CRITICAL immediately — even if it looks like a placeholder
- Check .gitignore for missing entries (.env, credentials, private keys)
- If everything is clean, say so clearly. Don't invent issues.

---

## Mode 2: Threat Model (Planning)

### When to use
- User is describing a feature, architecture, or system design
- User asks "what could go wrong" or "what are the risks"
- No code to scan yet

### Workflow

1. **Understand the system** — Ask clarifying questions only if the design is truly unclear. Otherwise, infer from context.
2. **Identify assets** — What data/systems are valuable? What would an attacker target?
3. **Map attack surface** — Entry points (APIs, user inputs, webhooks, third-party integrations, public URLs).
4. **STRIDE analysis** — Walk through each threat type against the design:
   - **S**poofing — Can someone impersonate a user or service?
   - **T**ampering — Can data be modified in transit or at rest?
   - **R**epudiation — Can actions be denied without audit trail?
   - **I**nformation disclosure — Can sensitive data leak?
   - **D**enial of service — Can the system be overwhelmed?
   - **E**levation of privilege — Can a user gain unauthorized access?
5. **Rank risks** — CRITICAL / HIGH / MEDIUM / LOW based on likelihood + impact.
6. **Recommend mitigations** — Specific, actionable steps. Not generic advice.

### Output format
```
## Threat Model: [Feature/System Name]

### Assets
- [What's valuable]

### Attack Surface
- [Entry points]

### Threats
| # | Threat | STRIDE | Severity | Mitigation |
|---|--------|--------|----------|------------|
| 1 | ...    | ...    | ...      | ...        |

### Recommendations (Priority Order)
1. [Most critical first]
```

---

## Gotchas
- `.env.save` files (like in Justin's home dir) are often missed by `.gitignore` — always check for these
- Railway env vars are visible to anyone with project access — flag secrets that should use Railway's reference variables
- SQLite databases on Railway volumes are not encrypted at rest — flag PII stored in them (Bridgely, CiteMine)
- Webhook secrets hardcoded in CLAUDE.md or code comments show up in git history even after removal
- `pip-audit` and `npm audit` miss transitive vulnerabilities from pinned sub-deps — check lock files too
- Apify actors run on shared infra — never log API keys or tokens, even in debug mode

## General Rules
- This skill complements `/verify` — verify is for bugs and logic, secure is for vulnerabilities and threats
- Always check for the basics even if the code looks simple: secrets, injection, auth
- For Railway-deployed apps, check environment variable handling and public endpoint security
- For Apify actors, check input sanitization and data handling
- Be direct about risk. Don't soften findings.
