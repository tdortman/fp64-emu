#!/usr/bin/env bash
# Run the full benchmark suite from a single git revision while continuously sampling
# GPU clocks, power, temperature, and competing compute apps every 1 second.
set -euo pipefail

OUT_DIR="${1:-benchmarks/results/rtx_5090}"
DEVICE="${CUDA_VISIBLE_DEVICES:-0}"
ALLOW_DIRTY="${ALLOW_DIRTY:-0}"

if [[ "$ALLOW_DIRTY" != "1" ]] && [[ -n "$(git status --porcelain)" ]]; then
  echo "ERROR: working tree has uncommitted changes. Commit first (or set ALLOW_DIRTY=1)." >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
REV="$(git rev-parse HEAD)"
TELEMETRY="$OUT_DIR/telemetry.log"
ENV_FILE="$OUT_DIR/env.txt"

{
  echo "git_rev=$REV"
  echo "hostname=$(hostname)"
  echo "date_utc=$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "kernel=$(uname -a)"
  echo "cuda_visible_devices=$DEVICE"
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
  nvcc --version
  nvidia-smi -i "$DEVICE" --query-gpu=name,uuid,driver_version,vbios_version,power.limit --format=csv
} >"$TELEMETRY"

# Background sampler during execution (1s cadence) for clocks, temp, power, and compute apps.
(
  while true; do
    ts="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
    gpu="$(nvidia-smi -i "$DEVICE" --query-gpu=clocks.sm,clocks.mem,temperature.gpu,power.draw,utilization.gpu --format=csv,noheader)"
    apps="$(nvidia-smi -i "$DEVICE" --query-compute-apps=pid,process_name,used_memory --format=csv,noheader | tr '\n' ';')"
    printf '%s | %s | apps=[%s]\n' "$ts" "$gpu" "$apps" >>"$TELEMETRY"
    sleep 1
  done
) &
SAMPLER_PID=$!
trap 'kill "$SAMPLER_PID" 2>/dev/null || true' EXIT

run_nvbench() {
  local bin="$1"
  local out="$2"
  echo "=== Running $bin -> $out ==="
  CUDA_VISIBLE_DEVICES="$DEVICE" "./build/benchmarks/$bin" \
    --devices 0 --stopping-criterion entropy --md "$OUT_DIR/$out"
}

echo "=== Running bench-arch -> bench_arch.txt ==="
CUDA_VISIBLE_DEVICES="$DEVICE" ./build/benchmarks/bench-arch >"$OUT_DIR/bench_arch.txt"

run_nvbench bench-dgemm bench_dgemm.md
run_nvbench bench-ops bench_ops.md
run_nvbench bench-minimd bench_minimd.md
run_nvbench bench-npb-ep bench_npb_ep.md
run_nvbench bench-chaotic-ode bench_chaotic_ode.md
run_nvbench bench-stiff-ode bench_stiff_ode.md
run_nvbench bench-orient2d bench_orient2d.md
run_nvbench bench-workloads bench_workloads.md
run_nvbench bench-cccl-lib bench_cccl_lib.md

echo "=== Running bench-ipm -> bench_ipm.md ==="
CUDA_VISIBLE_DEVICES="$DEVICE" ./build/benchmarks/bench-ipm --m 4096 --n 16384 >"$OUT_DIR/bench_ipm.md"

kill "$SAMPLER_PID" 2>/dev/null || true
wait "$SAMPLER_PID" 2>/dev/null || true

echo "=== Generating tables ==="
./scripts/generate_tables.py "$OUT_DIR" >"$OUT_DIR/generated_tables.md"
echo "Done. Revision: $REV. Telemetry: $TELEMETRY"
