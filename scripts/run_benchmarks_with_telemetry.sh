#!/usr/bin/env bash
# Run the full benchmark suite from a single git revision across repeated passes with varied
# Method ordering while continuously sampling GPU clocks, power, temperature, and competing apps
# on an exact 1-second monotonic schedule.
set -euo pipefail

OUT_DIR="${1:-benchmarks/results/rtx_5090}"
DEVICE="${CUDA_VISIBLE_DEVICES:-0}"
ALLOW_DIRTY="${ALLOW_DIRTY:-0}"
REPEATS="${REPEATS:-3}"

if [[ "$ALLOW_DIRTY" != "1" ]] && [[ -n "$(git status --porcelain)" ]]; then
  echo "ERROR: working tree has uncommitted changes. Commit first (or set ALLOW_DIRTY=1)." >&2
  exit 1
fi

mkdir -p "$OUT_DIR/runs"
REV="$(git rev-parse HEAD)"
TELEMETRY="$OUT_DIR/telemetry.log"
ENV_FILE="$OUT_DIR/env.txt"
ORDER_FILE="$OUT_DIR/runs/order.txt"

MESON_VER="$(meson --version 2>/dev/null || echo unknown)"
CCCL_VER="$(sed -n "s/.*version: '\([^']*\)'.*/\1/p" subprojects/cccl/meson.build 2>/dev/null | head -n 1 || echo unknown)"
CCCL_REV="$(sed -n 's/^revision = //p' subprojects/cccl.wrap 2>/dev/null | head -n 1 || echo unknown)"
if [[ -d subprojects/cccl/.git ]]; then
  CCCL_HEAD="$(git -C subprojects/cccl rev-parse HEAD 2>/dev/null || echo "$CCCL_REV")"
else
  CCCL_HEAD="$CCCL_REV"
fi

{
  echo "git_rev=$REV"
  echo "hostname=$(hostname)"
  echo "date_utc=$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "kernel=$(uname -a)"
  echo "cuda_visible_devices=$DEVICE"
  echo "repeats=$REPEATS"
  echo "meson_version=$MESON_VER"
  echo "cccl_version=$CCCL_VER"
  echo "cccl_revision=$CCCL_HEAD"
  echo ""
  echo "=== nvidia-smi ==="
  nvidia-smi -i "$DEVICE" --query-gpu=index,name,uuid,driver_version,vbios_version,power.limit,memory.total,clocks.max.sm,clocks.max.mem --format=csv
  echo ""
  echo "=== nvcc ==="
  nvcc --version
  echo ""
  echo "=== g++ ==="
  g++ --version | head -n 1
  echo ""
  echo "=== lscpu ==="
  lscpu | head -n 25
} >"$ENV_FILE"

{
  echo "# Benchmark capture telemetry"
  echo "git_rev=$REV"
  echo "hostname=$(hostname)"
  echo "date_utc=$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "cuda_visible_devices=$DEVICE"
  echo "repeats=$REPEATS"
  echo "meson_version=$MESON_VER"
  echo "cccl_version=$CCCL_VER"
  echo "cccl_revision=$CCCL_HEAD"
  nvcc --version
  nvidia-smi -i "$DEVICE" --query-gpu=name,uuid,driver_version,vbios_version,power.limit --format=csv
} >"$TELEMETRY"

: >"$ORDER_FILE"

# Background sampler on an exact 1.0 s monotonic cadence (prevents sleep-after-query 2 s drift).
python3 -u - "$DEVICE" "$TELEMETRY" <<'PY' &
import datetime
import signal
import subprocess
import sys
import time

device, out_path = sys.argv[1], sys.argv[2]
stop = False

def handle(_sig, _frame):
    global stop
    stop = True

signal.signal(signal.SIGTERM, handle)
signal.signal(signal.SIGINT, handle)

next_t = time.monotonic()
with open(out_path, "a", encoding="utf-8") as fh:
    while not stop:
        ts = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
        gpu = subprocess.check_output(
            [
                "nvidia-smi", "-i", device,
                "--query-gpu=clocks.sm,clocks.mem,temperature.gpu,power.draw,utilization.gpu",
                "--format=csv,noheader",
            ],
            text=True,
        ).strip()
        apps = subprocess.check_output(
            [
                "nvidia-smi", "-i", device,
                "--query-compute-apps=pid,process_name,used_memory",
                "--format=csv,noheader",
            ],
            text=True,
        ).replace("\n", ";")
        fh.write(f"{ts} | {gpu} | apps=[{apps}]\n")
        fh.flush()
        next_t += 1.0
        now = time.monotonic()
        if next_t < now:
            next_t = now
        while not stop:
            rem = next_t - time.monotonic()
            if rem <= 0:
                break
            time.sleep(min(rem, 0.1))
PY
SAMPLER_PID=$!
trap 'kill "$SAMPLER_PID" 2>/dev/null || true' EXIT

run_nvbench_repeats() {
  local bin="$1"
  local stem="$2"
  local bin_path="./build/benchmarks/$bin"

  for ((r = 1; r <= REPEATS; r++)); do
    local out_file="$OUT_DIR/runs/${stem}.run${r}.md"
    mapfile -t axis_args < <(
      python3 - "$bin_path" "$bin" "$r" "$ORDER_FILE" <<'PY'
import random
import re
import subprocess
import sys

bin_path, bin_name, run_idx_s, order_file = sys.argv[1:5]
run_idx = int(run_idx_s)
text = subprocess.check_output([bin_path, "--list"], text=True)

benches = []
cur_bench = None
in_method = False
for raw in text.splitlines():
    m_bench = re.match(r"^## \[\d+\] `([^`]+)` \(\d+ configurations?\)", raw)
    if m_bench:
        cur_bench = (m_bench.group(1), [])
        benches.append(cur_bench)
        in_method = False
        continue
    if cur_bench is None:
        continue
    m_axis = re.match(r"^\* `([^`]+)` :", raw)
    if m_axis:
        in_method = (m_axis.group(1) == "Method")
        continue
    if in_method:
        m_val = re.match(r"^  \* `([^`]+)`", raw)
        if m_val:
            cur_bench[1].append(m_val.group(1))

args = []
with open(order_file, "a", encoding="utf-8") as fh:
    for bench_name, methods in benches:
        args.extend(["--benchmark", bench_name])
        if methods:
            ordered = list(methods)
            if run_idx == 2:
                ordered.reverse()
            elif run_idx >= 3:
                rng = random.Random(f"{bin_name}:{bench_name}:{run_idx}")
                rng.shuffle(ordered)
            args.extend(["--axis", "Method=[" + ",".join(ordered) + "]"])
            fh.write(f"{bin_name} run{run_idx} {bench_name}: {','.join(ordered)}\n")
        else:
            fh.write(f"{bin_name} run{run_idx} {bench_name}: (no Method axis)\n")

for a in args:
    print(a)
PY
    )
    echo "=== Running $bin (run $r/$REPEATS) -> $out_file ==="
    CUDA_VISIBLE_DEVICES="$DEVICE" "$bin_path" \
      --devices 0 --stopping-criterion entropy "${axis_args[@]}" --md "$out_file"
  done
}

echo "=== Running bench-arch -> bench_arch.txt ==="
CUDA_VISIBLE_DEVICES="$DEVICE" ./build/benchmarks/bench-arch >"$OUT_DIR/bench_arch.txt"

run_nvbench_repeats bench-dgemm bench_dgemm
run_nvbench_repeats bench-ops bench_ops
run_nvbench_repeats bench-minimd bench_minimd
run_nvbench_repeats bench-npb-ep bench_npb_ep
run_nvbench_repeats bench-chaotic-ode bench_chaotic_ode
run_nvbench_repeats bench-stiff-ode bench_stiff_ode
run_nvbench_repeats bench-orient2d bench_orient2d
run_nvbench_repeats bench-workloads bench_workloads
run_nvbench_repeats bench-cccl-lib bench_cccl_lib

for ((r = 1; r <= REPEATS; r++)); do
  out_file="$OUT_DIR/runs/bench_ipm.run${r}.md"
  echo "=== Running bench-ipm (run $r/$REPEATS) -> $out_file ==="
  CUDA_VISIBLE_DEVICES="$DEVICE" ./build/benchmarks/bench-ipm --m 4096 --n 16384 >"$out_file"
done

kill "$SAMPLER_PID" 2>/dev/null || true
wait "$SAMPLER_PID" 2>/dev/null || true

echo "=== Generating tables ==="
./scripts/generate_tables.py "$OUT_DIR" >"$OUT_DIR/generated_tables.md"
echo "Done. Revision: $REV. Repeats: $REPEATS. Telemetry: $TELEMETRY"
