#!/usr/bin/env bash
# Checks for the wiping-production make.fun entry.
# Fails (non-zero exit) on the first failed check.
set -euo pipefail
cd "$(dirname "$0")"

fail() { echo "FAIL: $1" >&2; exit 1; }
pass() { echo "PASS: $1"; }

# 1. line.txt exists and is a single line with no trailing newline.
[ -f line.txt ] || fail "line.txt missing"
[ "$(wc -l < line.txt)" -eq 0 ] || fail "line.txt must be a single line (no trailing newline)"
[ -s line.txt ] || fail "line.txt is empty"
pass "line.txt is a single line with no trailing newline"

# 2. Character count: 83 chars, <= 200. Use Python: wc -m counts bytes
# under a non-UTF-8 locale (the em dash is 1 char but 3 bytes).
len=$(python3 -c "print(len(open('line.txt', encoding='utf-8').read()))")
[ "$len" -eq 83 ] || fail "expected 83 chars, found $len"
[ "$len" -le 200 ] || fail "entry too long ($len chars, max 200)"
pass "entry is 83 chars (<= 200)"

# 3. Exactly one sentence: one terminal period, ends with a period.
entry=$(cat line.txt)
periods=$(printf '%s' "$entry" | grep -o '\.' | wc -l | tr -d ' ')
[ "$periods" -eq 1 ] || fail "expected exactly one sentence (found $periods periods)"
case "$entry" in *. ) pass "exactly one sentence, ends with a period" ;; *) fail "entry must end with a period" ;; esac

# 4. The line is on-brief: the confirmation prompt and staging.
grep -q "are you sure" line.txt || fail "entry must mention the confirmation prompt"
grep -q "staging" line.txt || fail "entry must mention staging"
pass "on-brief: confirmation prompt + staging"

# 5. main.ts runs and produces byte-identical output across runs.
export MAKEFUN_OUTPUT_DIR=/tmp/makefun-wiping-production-test
rm -rf "$MAKEFUN_OUTPUT_DIR"
node main.ts >/dev/null
cp "$MAKEFUN_OUTPUT_DIR/entry.txt" /tmp/makefun-wiping-production-run1.txt
node main.ts >/dev/null
cmp -s "$MAKEFUN_OUTPUT_DIR/entry.txt" /tmp/makefun-wiping-production-run1.txt \
  || fail "runs are not byte-identical"
pass "byte-identical runs"

# 6. entry.txt matches line.txt byte-for-byte.
cmp -s "$MAKEFUN_OUTPUT_DIR/entry.txt" line.txt \
  || fail "entry.txt does not match line.txt byte-for-byte"
pass "entry.txt matches line.txt byte-for-byte"

# 7. No personal info anywhere in the entry or source files.
#    (test.sh itself is excluded: it literally contains the pattern strings)
if grep -rEi '@gmail|@qq\.com|1[0-9]{10}|[1-9A-HJ-NP-Za-km-z]{32,44}|passport|seed phrase|private key' \
    line.txt main.ts BRIEF.md README.md LICENSE >/dev/null 2>&1; then
  fail "personal info found in entry/source files"
fi
pass "no personal info in entry/source files"

echo "ALL CHECKS PASSED"
