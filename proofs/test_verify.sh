#!/usr/bin/env bash
# CLI regression for ufp64-verify and cross_check.sh; needs no GPU.
set -euo pipefail

proofs=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
verifier=$proofs/.lake/build/bin/ufp64-verify

(cd "$proofs" && lake build ufp64-verify)

# A line printed by dump-ufp64-vectors: 2 * (4 - ulp).
good='MUL 4000000000000000 400fffffffffffff 1 1 1fffffffffffff00 40000000 401fffffffffffff'
flipped=${good%f}e
truncated=${good% *}

failed=0

# expect pass|fail NAME INPUT COMMAND...
expect() {
  local want=$1 name=$2 input=$3 got=pass
  shift 3
  printf '%s' "$input" | "$@" >/dev/null 2>&1 || got=fail
  if [[ $got == "$want" ]]; then
    echo "ok: $name"
  else
    echo "FAIL: $name (expected $want, got $got)"
    failed=1
  fi
}

expect fail "empty stdin" '' "$verifier"
expect fail "comments and blank lines only" $'# comment\n\n   \n# another\n' "$verifier"
expect fail "empty file argument" '' "$verifier" /dev/null
expect pass "good vector" "$good"$'\n' "$verifier"
expect fail "flipped output bit" "$flipped"$'\n' "$verifier"
expect fail "truncated vector" "$truncated"$'\n' "$verifier"
# shellcheck disable=SC2016
expect fail "producer fails after good vector" '' \
  "$proofs/cross_check.sh" bash -c 'echo "$1"; exit 3' _ "$good"
expect pass "producer succeeds" '' "$proofs/cross_check.sh" echo "$good"

exit "$failed"
