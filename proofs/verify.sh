#!/usr/bin/env bash
# Compiles proofs/ptx_probe.cu with nvcc -O3 --ptx, lifts the emitted PTX into
# Lean 4, builds the translation-validation proofs, and audits their axioms.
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

# Re-lift live nvcc -O3 PTX from proofs/ptx_probe.cu for sm_120 (Blackwell) and
# sm_86 (Ampere/Ada) so the translation-validation proofs always check the
# current headers and compiler output, and verify sm_80/sm_89 match sm_86.
tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

lift_arch() {
  local arch=$1 ns=$2 out=$3
  local ptx="$tmp_dir/${arch}.ptx"
  nvcc -std=c++20 -O3 -arch="$arch" -I "$repo/include" --ptx "$proofs/ptx_probe.cu" -o "$ptx"
  uv run --script "$proofs/lift_ptx.py" "$ptx" --namespace "$ns" -o "$out"
}

lift_arch "${PTX_ARCH:-sm_120}" Ufp64Proofs.PtxLifted "$tmp_dir/PtxLifted.lean"
if ! cmp -s "$tmp_dir/PtxLifted.lean" "$proofs/Ufp64Proofs/PtxLifted.lean"; then
  cp "$tmp_dir/PtxLifted.lean" "$proofs/Ufp64Proofs/PtxLifted.lean"
fi

lift_arch sm_86 Ufp64Proofs.PtxLiftedSm86 "$tmp_dir/PtxLiftedSm86.lean"
if ! cmp -s "$tmp_dir/PtxLiftedSm86.lean" "$proofs/Ufp64Proofs/PtxLiftedSm86.lean"; then
  cp "$tmp_dir/PtxLiftedSm86.lean" "$proofs/Ufp64Proofs/PtxLiftedSm86.lean"
fi

for arch in sm_80 sm_89; do
  lift_arch "$arch" Ufp64Proofs.PtxLiftedSm86 "$tmp_dir/${arch}.lean"
  if ! cmp -s "$tmp_dir/${arch}.lean" "$proofs/Ufp64Proofs/PtxLiftedSm86.lean"; then
    echo "FAIL: lifted PTX for $arch diverges from PtxLiftedSm86.lean" >&2
    exit 1
  fi
done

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
