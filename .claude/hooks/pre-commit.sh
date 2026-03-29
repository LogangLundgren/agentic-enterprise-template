#!/bin/bash
# Pre-commit hook for Agentic Enterprise template
# Ensures quality standards before committing

echo "Running pre-commit checks..."

# Check that STATE.md has been updated recently (within this session)
if git diff --cached --name-only | grep -q "STATE.md"; then
  echo "  ✓ STATE.md is being updated"
else
  echo "  ⚠ Warning: STATE.md not included in this commit. Update it if this is a session-end commit."
fi

# Check for sensitive data patterns
if git diff --cached | grep -iE "(password|secret|api_key|token)\s*[:=]\s*['\"][^'\"]+['\"]" | grep -v ".env.example" | grep -v ".gitignore"; then
  echo "  ✗ ERROR: Possible hardcoded secret detected. Use .env variables instead."
  exit 1
fi
echo "  ✓ No hardcoded secrets detected"

# Check that LOG.md entries are append-only (no deletions of content lines)
for logfile in $(git diff --cached --name-only | grep "LOG.md"); do
  deletions=$(git diff --cached "$logfile" | grep "^-[^-]" | grep -v "^---" | wc -l)
  if [ "$deletions" -gt 0 ]; then
    echo "  ✗ ERROR: LOG.md files are append-only. Detected deletions in $logfile"
    exit 1
  fi
done
echo "  ✓ LOG.md append-only check passed"

echo "Pre-commit checks complete."
