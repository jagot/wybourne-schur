#!/usr/bin/env bash
# Usage: run_help_test.sh SCHUR EXTRACT_EXAMPLE TRIM HELPFILE   (SCHURLIB must be set)
# Extracts the examples from a help file, runs them through schur and compares
# the output with the output documented in the help file.
set -u
SCHUR=$1 EXTRACT=$2 TRIM=$3 SRC=$4
export COLUMNS=67
work=$(mktemp -d "${TMPDIR:-/tmp}/schurtest.XXXXXX")
trap 'rm -rf "$work"' EXIT
cd "$work" || exit 1   # examples may create files in the cwd

"$EXTRACT" "$SRC" cmds exp || exit 1
"$SCHUR" < cmds | "$TRIM" > res
if diff -b exp res > diff; then
  exit 0
fi
cat diff
echo ": $(grep -c '^<' diff) differences"
exit 1
