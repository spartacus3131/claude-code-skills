# Severity Classification

## CRITICAL — Fix before commit
- Exposed secrets (API keys, passwords, tokens in code)
- SQL injection with user input
- Command injection
- Authentication bypass
- Publicly accessible database/admin without auth
- Private keys in repository

## HIGH — Fix before deploy
- XSS vulnerabilities
- Missing auth on sensitive endpoints
- CORS allowing all origins on authenticated endpoints
- Sensitive data in logs (PII, tokens)
- Known CVEs in dependencies (high/critical severity)
- Missing HTTPS on data-handling endpoints
- Path traversal vulnerabilities

## MEDIUM — Fix soon
- Missing rate limiting on auth endpoints
- Overly permissive CORS (specific but too broad)
- Debug mode flags that could leak to production
- Missing input validation on API endpoints
- Outdated dependencies with medium-severity CVEs
- Missing security headers (CSP, X-Frame-Options)
- Verbose error messages in production

## LOW — Track and fix
- Missing security headers (non-critical)
- Unused dependencies increasing attack surface
- Inconsistent input validation
- Missing audit logging
- Weak password requirements
- Missing request size limits
