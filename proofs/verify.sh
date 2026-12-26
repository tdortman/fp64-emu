#!/usr/bin/env bash
# Builds the proofs, audits their axioms and checks the model against the GPU.
# Needs a configured Meson build directory in the repository root.
set -euo pipefail

proofs=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
repo=$(dirname -- "$proofs")

# Reads the output of Axioms.lean on stdin. Every audited theorem must be
# reported, and may depend only on the standard logical axioms and the
# `bv_decide` certificate axioms.
check_audit() {
  awk -v audited="$(sed -n 's/^#print axioms //p' "$proofs/Ufp64Proofs/Axioms.lean")" '
    function fail(msg) { print "FAIL: axiom audit: " msg > "/dev/stderr"; bad = 1 }
    { text = text $0 " " }
    END {
      record = "^ *\047[^ ]+\047 (does not depend on any axioms|depends on axioms: \\[[^]]*\\])"
      allowed = "^(propext|Classical\\.choice|Quot\\.sound|[^ ]+\\._native\\.bv_decide\\.ax_[0-9]+(_[0-9]+)*(✝)?)$"
      while (match(text, record)) {
        entry = substr(text, RSTART, RLENGTH)
        text = substr(text, RLENGTH + 1)
        split(entry, quoted, "\047")
        seen[quoted[2]] = 1
        if (match(entry, /\[.*\]/)) {
          n = split(substr(entry, RSTART + 1, RLENGTH - 2), axiom, /[, ]+/)
          for (i = 1; i <= n; i++)
            if (axiom[i] !~ allowed) fail(quoted[2] " depends on " axiom[i])
        }
      }
      if (text !~ /^ *$/) fail("unexpected output: " text)
      n = split(audited, name, "\n")
      if (n == 0) fail("no theorems listed in Axioms.lean")
      for (i = 1; i <= n; i++)
        if (!(name[i] in seen)) fail("no report for " name[i])
      exit bad
    }'
}

cd "$proofs"
lake build

status=0
audit=$(lake env lean Ufp64Proofs/Axioms.lean) || status=$?
printf '%s\n' "$audit"
if ((status != 0)); then
  echo "FAIL: axiom audit: lean exited with status $status" >&2
  exit "$status"
fi
check_audit <<<"$audit"

if [[ ! -f $repo/build/build.ninja ]]; then
  echo "FAIL: $repo/build is not configured; run: meson setup build -Dbuildtype=release" >&2
  exit 1
fi
meson compile -C "$repo/build" dump-ufp64-vectors

"$proofs/cross_check.sh" "$repo/build/tests/dump-ufp64-vectors"
