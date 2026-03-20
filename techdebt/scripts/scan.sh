#!/bin/bash
# Full tech debt scan — auto-detects language and runs matching checks
# Usage: bash scan.sh [language]

LANG=${1:-auto}

if [ "$LANG" = "auto" ]; then
  LANG=$(find . -type f -not -path '*/node_modules/*' -not -path '*/.git/*' -not -path '*/__pycache__/*' | sed 's/.*\.//' | sort | uniq -c | sort -rn | head -1 | awk '{print $2}')
  echo "Detected language: $LANG"
fi

echo "==============================="
echo "=== TODOs / FIXMEs / HACKs ==="
echo "==============================="

case $LANG in
  ts|tsx|js|jsx)
    grep -rn "TODO\|FIXME\|HACK\|XXX" --include="*.ts" --include="*.tsx" --include="*.js" --include="*.jsx" . 2>/dev/null
    echo ""
    echo "=== Console Logs (non-test) ==="
    grep -rn "console.log" --include="*.ts" --include="*.tsx" --include="*.js" . 2>/dev/null | grep -v "test\|spec"
    ;;
  py)
    grep -rn "TODO\|FIXME\|HACK\|XXX" --include="*.py" . 2>/dev/null
    echo ""
    echo "=== Print Statements (non-test) ==="
    grep -rn "print(" --include="*.py" . 2>/dev/null | grep -v "test_\|_test.py"
    ;;
  go)
    grep -rn "TODO\|FIXME\|HACK" --include="*.go" . 2>/dev/null
    echo ""
    echo "=== Debug Prints (non-test) ==="
    grep -rn "fmt.Println\|log.Println" --include="*.go" . 2>/dev/null | grep -v "_test.go"
    ;;
  rb)
    grep -rn "TODO\|FIXME\|HACK" --include="*.rb" . 2>/dev/null
    ;;
  *)
    grep -rn "TODO\|FIXME\|HACK" . --exclude-dir=node_modules --exclude-dir=.git 2>/dev/null
    ;;
esac

echo ""
echo "=== Potential Secrets ==="
grep -rn "sk-\|api_key\|password\|secret" . --exclude-dir=node_modules --exclude-dir=.git 2>/dev/null | grep -v ".env\|.example\|package-lock\|yarn.lock"

echo ""
echo "=== Largest Files ==="
find . -type f -not -path '*/node_modules/*' -not -path '*/.git/*' -not -path '*/__pycache__/*' | xargs wc -l 2>/dev/null | sort -rn | head -15
