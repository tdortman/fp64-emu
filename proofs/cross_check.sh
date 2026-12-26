#!/usr/bin/env bash
# Usage: cross_check.sh PRODUCER [ARGS...]
# Checks the vectors PRODUCER prints against the Lean model; fails if either side fails.
set -euo pipefail

proofs=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

if (($# == 0)); then
  echo "usage: cross_check.sh PRODUCER [ARGS...]" >&2
  exit 2
fi

set +e
"$@" | "$proofs/.lake/build/bin/ufp64-verify"
status=("${PIPESTATUS[@]}")
set -e

if ((status[0] != 0)); then
  echo "FAIL: producer exited with status ${status[0]}: $*" >&2
  exit 1
fi
exit "${status[1]}"
