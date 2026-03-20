# Secret Patterns to Grep For

Search for these patterns in code files (not node_modules, .git, venv, __pycache__).

## API Keys & Tokens
```
sk-[a-zA-Z0-9]{20,}
sk_live_[a-zA-Z0-9]+
sk_test_[a-zA-Z0-9]+
pk_live_[a-zA-Z0-9]+
AKIA[0-9A-Z]{16}
ghp_[a-zA-Z0-9]{36}
gho_[a-zA-Z0-9]{36}
glpat-[a-zA-Z0-9\-]{20,}
xox[bporas]-[a-zA-Z0-9\-]+
```

## Generic Secrets
```
password\s*=\s*["'][^"']+["']
PASSWORD\s*=\s*["'][^"']+["']
secret\s*=\s*["'][^"']+["']
token\s*=\s*["'][^"']+["']
api_key\s*=\s*["'][^"']+["']
apikey\s*=\s*["'][^"']+["']
```

## Connection Strings
```
postgres://[^@]+@
mysql://[^@]+@
mongodb(\+srv)?://[^@]+@
redis://:[^@]+@
```

## Auth Headers
```
Bearer [a-zA-Z0-9\-._~+/]+=*
Basic [a-zA-Z0-9+/]+=*
Authorization.*["'][^"']+["']
```

## Private Keys
```
-----BEGIN (RSA |EC |DSA )?PRIVATE KEY-----
-----BEGIN OPENSSH PRIVATE KEY-----
```

## Exclude (false positives)
- Environment variable references: `os.environ`, `process.env`, `ENV[`
- Placeholder values: `your-api-key`, `xxx`, `changeme`, `TODO`
- Test fixtures with obviously fake values
