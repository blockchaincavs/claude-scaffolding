#!/usr/bin/env bash
# Stop hook: runs the quick code checks when Claude finishes a turn.
# All passing -> silent (no tokens spent). Any failing -> prints a trimmed excerpt of each failing check
# (the failing tests, or the first errors) and exits 2, which tells Claude the turn isn't done until they pass. Full logs: logs/<check>.log.
# Keep this to fast code checks. Content checks (data files, uploads) belong in the script that
# publishes the content, so it refuses bad content itself, not here.
set -u
CHECKS="tests lint typecheck" # npm script names; edit per project
input=$(cat)
# Avoid an endless loop if Claude is already continuing because of this hook.
if echo "$input" | grep -q '"stop_hook_active": *true'; then exit 0; fi
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
# Skip when nothing changed since the last passing run (HEAD, tracked edits and untracked files).
state=$({ git rev-parse HEAD; git diff HEAD; git ls-files -o --exclude-standard -z | xargs -0 -r sha1sum; } 2>/dev/null | sha1sum)
if [ ! -d node_modules ]; then
  # A fresh workspace: nothing to check until something changed, then install first.
  [ -z "$(git status --porcelain 2>/dev/null)" ] && exit 0
  echo "Checks can't run: no node_modules. Run npm ci, then finish the turn again." >&2
  exit 2
fi
mkdir -p logs
[ "$state" = "$(cat logs/.checks-passed 2>/dev/null)" ] && exit 0
failed=0
for check in $CHECKS; do
  if ! npm run -s "$check" > "logs/$check.log" 2>&1; then
    echo "$check failing (full log: logs/$check.log):" >&2
    log="logs/$check.log"
    if [ "$check" = tests ]; then
      # Jest's summary reporter: the failing tests, then the totals and any coverage threshold miss.
      excerpt=$({ sed -n '/^Summary of all failing tests/,/^Test Suites:/p' "$log" | head -n 60
        grep -E '^Tests:|coverage threshold' "$log"; })
    else
      excerpt=$(head -n 30 "$log") # tsc and eslint list errors first
    fi
    [ -n "$excerpt" ] || excerpt=$(tail -n 20 "$log")
    echo "$excerpt" >&2
    failed=1
  fi
done
[ "$failed" -eq 0 ] || exit 2
echo "$state" > logs/.checks-passed
exit 0
