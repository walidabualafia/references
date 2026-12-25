#!/usr/bin/env bash
# Check reference sheets against the house style.
# Usage: check-ref.sh refs/path/topic.md [...]
# Exits non-zero and prints file:line: problem for each issue.
set -u
status=0
for f in "$@"; do
  case $f in
    */refs/*.md|refs/*.md) ;;
    *) echo "$f: not a Markdown file under refs/"; status=1; continue ;;
  esac
  if [[ ! -s $f ]]; then echo "$f: missing or empty"; status=1; continue; fi
  topic=${f#*refs/}; topic=${topic%.md}
  if [[ ! $topic =~ ^[a-z0-9-]+(/[a-z0-9-]+)*$ ]]; then
    echo "$f: use lowercase letters, digits and hyphens in names"; status=1
  fi
  [[ -n $(tail -c1 "$f") ]] && { echo "$f: no newline at end of file"; status=1; }
  awk -v f="$f" -v topic="$topic" '
    NR == 1 {
      if ($0 !~ /^# /) { print f ":1: first line must be a # Title"; bad = 1 }
      else if (index($0, "· ref " topic) == 0) {
        print f ":1: title should end with \"· ref " topic "\""; bad = 1 }
    }
    /^```/ { fence = !fence; next }
    /[ \t]+$/ { print f ":" NR ": trailing whitespace"; bad = 1 }
    !fence && /^\|/ { next }            # tables may run long
    length($0) > 72 { print f ":" NR ": " length($0) " chars, keep to 72"; bad = 1 }
    !fence && NR > 1 && /^# / { print f ":" NR ": only one # heading"; bad = 1 }
    END {
      if (fence) { print f ": unclosed code fence"; bad = 1 }
      exit bad
    }' "$f" || status=1
done
exit $status
