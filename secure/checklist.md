# Security Checklist — Detailed Patterns

## Secrets & Credentials
- Hardcoded strings matching: `sk-`, `pk-`, `AKIA`, `ghp_`, `gho_`, `Bearer `, `Basic `
- `.env` files tracked in git
- Credentials in docker-compose.yml, railway.json, or config files
- Secrets logged to console/stdout
- Secrets passed as URL query parameters

## Injection
- **SQL**: String concatenation in queries, missing parameterized queries, raw SQL with user input
- **Command**: `os.system()`, `subprocess` with `shell=True`, `exec()`, backtick execution
- **XSS**: Unescaped user input in HTML, `dangerouslySetInnerHTML`, `v-html`, template literals in DOM
- **Template**: User input in Jinja2/Mako/EJS templates without escaping
- **Path traversal**: User input in file paths, `../` not sanitized, `os.path.join` with absolute user input

## Authentication & Authorization
- Endpoints without auth middleware
- Role checks missing on sensitive operations
- JWT tokens without expiry or verification
- Session tokens in URLs
- Password comparison without constant-time comparison
- Missing CSRF protection on state-changing endpoints

## Data Exposure
- Full stack traces in production error responses
- PII (emails, names, SSNs) in log output
- Sensitive fields returned in API responses (password hashes, tokens)
- Missing encryption for data at rest
- HTTP instead of HTTPS for sensitive data

## Dependencies
- `npm audit` / `pip-audit` / `pip list --outdated` results
- Packages with known CVEs
- Wildcard or `latest` version specifiers
- Unused packages that increase attack surface

## Configuration
- `DEBUG=True` or `NODE_ENV=development` in production
- `CORS: *` (allow all origins)
- Missing security headers: CSP, X-Frame-Options, X-Content-Type-Options
- Default credentials or admin passwords
- Exposed admin panels or debug endpoints

## API Security
- No rate limiting on authentication endpoints
- No input validation/schema enforcement
- Mass assignment (accepting all fields from request body)
- Missing pagination (allows data dump)
- Broken object-level authorization (user A accessing user B's data)

## Infrastructure (Railway / Deploy)
- Public database ports
- Missing HTTPS redirect
- Environment variables with secrets not marked as sensitive
- Exposed health/debug endpoints with system info
- Missing network isolation between services
