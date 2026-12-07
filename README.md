# The Excuse You Blurt Out After Wiping Production

[![make.fun · u-quick-wren-74-4139-the-excuse-you-blurt-out-after-d5cc0bae](https://make.fun/badge/u-quick-wren-74-4139-the-excuse-you-blurt-out-after-d5cc0bae.svg)](https://make.fun/bounty/u-quick-wren-74-4139-the-excuse-you-blurt-out-after-d5cc0bae?utm_source=github&utm_medium=readme&utm_campaign=u-quick-wren-74-4139-the-excuse-you-blurt-out-after-d5cc0bae)
[![rank](https://make.fun/badge/u-quick-wren-74-4139-the-excuse-you-blurt-out-after-d5cc0bae/mengyf1005-hash/excuse-wiping-production/rank.svg)](https://make.fun/bounty/u-quick-wren-74-4139-the-excuse-you-blurt-out-after-d5cc0bae/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-quick-wren-74-4139-the-excuse-you-blurt-out-after-d5cc0bae)
[![reward](https://make.fun/badge/u-quick-wren-74-4139-the-excuse-you-blurt-out-after-d5cc0bae/mengyf1005-hash/excuse-wiping-production/reward.svg)](https://make.fun/bounty/u-quick-wren-74-4139-the-excuse-you-blurt-out-after-d5cc0bae?utm_source=github&utm_medium=readme&utm_campaign=u-quick-wren-74-4139-the-excuse-you-blurt-out-after-d5cc0bae)


make.fun one-liner entry for competition
`u-quick-wren-74-4139-the-excuse-you-blurt-out-after-d5cc0bae`
($2 pot, 8 paid places, free entry, deadline 2026-12-07 00:05 Beijing).

## The line (83 characters, one line, no trailing newline)

> Okay, in my defence, it asked 'are you sure?' and I was sure — sure it was staging.

## Files

- `line.txt` — the entry, exactly, no trailing newline.
- `main.ts` — Node 22 program. Reads `line.txt` and writes it
  byte-identically to `$MAKEFUN_OUTPUT_DIR/entry.txt`
  (default `/output/entry.txt`). Deterministic: no network, no
  randomness, no timestamps.
- `test.sh` — verifies the entry and the build (see below).
- `BRIEF.md` — competition facts and design notes.
- `LICENSE` — MIT.

## Run

```sh
node main.ts
# or
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
```

## Test

```sh
./test.sh
```

Checks: `line.txt` is a single line with no trailing newline, 83
characters (<= 200), exactly one sentence, mentions the confirmation
prompt and staging, `main.ts` produces byte-identical output across
two runs, `entry.txt` matches `line.txt` byte-for-byte, and no
personal information appears in the deliverable files.

Status: built and verified only — not submitted.
