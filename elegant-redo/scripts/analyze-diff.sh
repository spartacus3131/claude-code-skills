#!/bin/bash
# Outputs git diff stats for elegant-redo analysis
# Usage: bash analyze-diff.sh [base-branch]
BASE=${1:-main}

echo "=== File Changes ==="
git diff "$BASE"...HEAD --stat 2>/dev/null || echo "No changes found against $BASE"

echo ""
echo "=== Line Count Changes ==="
git diff "$BASE"...HEAD --numstat 2>/dev/null | awk '{add+=$1; del+=$2} END {print "Added: " add " lines, Removed: " del " lines"}'

echo ""
echo "=== Commits ==="
git log "$BASE"..HEAD --oneline 2>/dev/null || echo "No commits found"
