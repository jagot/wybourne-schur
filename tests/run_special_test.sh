#!/usr/bin/env bash
# Usage: run_special_test.sh SCHUR TRIM TESTSDIR   (SCHURLIB must be set)
set -u
SCHUR=$1 TRIM=$2 TESTS=$3
export COLUMNS=67
work=$(mktemp -d "${TMPDIR:-/tmp}/schurtest.XXXXXX")
trap 'rm -rf "$work"' EXIT
cp "$TESTS"/test*.schur "$work"/
cd "$work" || exit 1
"$SCHUR" < "$TESTS/specialTest.cmds" | "$TRIM" > res
if diff -w res "$TESTS/specialTest.expected" > diff; then
  exit 0
fi
cat diff
echo ": $(grep -c '^<' diff) differences"
exit 1
