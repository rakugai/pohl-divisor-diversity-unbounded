#!/usr/bin/env bash
set -euo pipefail
# Run after verifyStrong.py --output my-audit-strong
root=$(cd "$1" && pwd)
gold="$root/upstream/goldbach"
test "$(lean --githash)" = 62eed1db4d67327ec8120be05f1a1b0847d74561
export LEAN_PATH="$root/my-audit-strong:$gold/.lake/build/lib/lean"
for dir in "$gold"/.lake/packages/*/.lake/build/lib/lean; do LEAN_PATH="$LEAN_PATH:$dir"; done
unset LEAN_SRC_PATH
lean -DwarningAsError=true Power.lean | tee power.log
grep -F "'Pohl.power_gap' depends on axioms: [propext, Classical.choice, Quot.sound]" power.log
grep -F "'PowerAudit.checked' depends on axioms: [propext, Classical.choice, Quot.sound]" power.log
