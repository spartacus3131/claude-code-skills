# Scan Commands

Run during Step 1. Detect the dominant language first, then run matching commands.

## Language Detection
```bash
find . -type f | grep -v node_modules | grep -v .git | grep -v __pycache__ | sed 's/.*\.//' | sort | uniq -c | sort -rn | head -5
```

## JavaScript / TypeScript
```bash
grep -r "TODO\|FIXME\|HACK\|XXX" --include="*.ts" --include="*.tsx" --include="*.js" .
grep -r "console.log" --include="*.ts" --include="*.tsx" --include="*.js" . | grep -v "test\|spec"
grep -r "sk-\|api_key\|password\|secret" --include="*.ts" --include="*.tsx" --include="*.js" . | grep -v ".env\|.example"
find . -name "*.ts" -o -name "*.tsx" -o -name "*.js" | xargs wc -l 2>/dev/null | sort -rn | head -20
```

## Python
```bash
grep -r "TODO\|FIXME\|HACK\|XXX" --include="*.py" .
grep -r "print(" --include="*.py" . | grep -v "test_\|_test.py"
grep -r "password\|secret\|api_key" --include="*.py" . | grep -v ".env\|example"
find . -name "*.py" | xargs wc -l 2>/dev/null | sort -rn | head -20
```

## Go
```bash
grep -r "TODO\|FIXME\|HACK" --include="*.go" .
grep -r "fmt.Println\|log.Println" --include="*.go" . | grep -v "_test.go"
find . -name "*.go" | xargs wc -l 2>/dev/null | sort -rn | head -20
```

## Ruby
```bash
grep -r "TODO\|FIXME\|HACK" --include="*.rb" .
grep -r "puts\|p " --include="*.rb" . | grep -v "spec\|test"
find . -name "*.rb" | xargs wc -l 2>/dev/null | sort -rn | head -20
```

## SQL / Migrations
```bash
grep -r "TODO\|FIXME" --include="*.sql" .
grep -r "WHERE id = [0-9]" --include="*.sql" .
```

## Universal (run regardless of language)
```bash
find . -type f -not -path '*/node_modules/*' -not -path '*/.git/*' | xargs wc -l 2>/dev/null | sort -rn | head -20
ls package-lock.json yarn.lock Pipfile.lock go.sum 2>/dev/null
```
