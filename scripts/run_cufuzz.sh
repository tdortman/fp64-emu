#!/usr/bin/env bash
# Build and run GPU coverage-guided fuzzing via NVlabs/cuFuzz (NVBit + AFL++ persistent / SAND)
# or verify device coverage / sanitize the GPU fuzz harness directly.
#
# Usage:
#   ./scripts/run_cufuzz.sh [--verify|--sand|--sanitize] [--out DIR] [--seconds N]
#   CUFUZZ_DIR=/path/to/cuFuzz ./scripts/run_cufuzz.sh [--out DIR] [--seconds N]
set -euo pipefail

MODE="auto"
OUT_DIR="build/cufuzz-out"
SECONDS_LIMIT=""
GPU_ARCH="${GPU_ARCH:-sm_120}"

while [[ $# -gt 0 ]]; do
  case "$1" in
  --sanitize)
    MODE="sanitize"
    shift
    ;;
  --sand)
    MODE="sand"
    shift
    ;;
  --verify)
    MODE="verify"
    shift
    ;;
  --out)
    OUT_DIR="$2"
    shift 2
    ;;
  --seconds)
    SECONDS_LIMIT="$2"
    shift 2
    ;;
  -h | --help)
    sed -n '2,8p' "$0"
    exit 0
    ;;
  *)
    echo "Unknown option: $1" >&2
    exit 2
    ;;
  esac
done

VANILLA_BIN="${VANILLA_BIN:-build/tests/fuzz-cufuzz-gpu}"
if [[ ! -x "$VANILLA_BIN" ]]; then
  echo "Building $VANILLA_BIN via meson..."
  meson compile -C build tests/fuzz-cufuzz-gpu
fi

SEEDS_DIR="$OUT_DIR/seeds"
mkdir -p "$OUT_DIR"
"$VANILLA_BIN" --write-seeds "$SEEDS_DIR"

if [[ -z "${CUFUZZ_DIR:-}" ]] && [[ -d "subprojects/cufuzz" ]]; then
  CUFUZZ_DIR="$(realpath subprojects/cufuzz)"
fi

if [[ "$MODE" == "auto" ]]; then
  if [[ -n "${CUFUZZ_DIR:-}" ]]; then
    MODE="persistent"
  else
    MODE="sanitize"
  fi
fi

if [[ "$MODE" == "sanitize" ]]; then
  CS_BIN="$(command -v compute-sanitizer || true)"
  if [[ -z "$CS_BIN" ]]; then
    echo "ERROR: compute-sanitizer not found on PATH." >&2
    exit 1
  fi
  for tool in memcheck racecheck initcheck synccheck; do
    echo "=== compute-sanitizer --tool=$tool ($VANILLA_BIN --self-test) ==="
    "$CS_BIN" --tool="$tool" --error-exitcode 1 "$VANILLA_BIN" --self-test
  done
  echo "PASS: all 4 compute-sanitizer tools clean on $VANILLA_BIN"
  exit 0
fi

if [[ -z "${CUFUZZ_DIR:-}" ]] || [[ ! -d "$CUFUZZ_DIR" ]]; then
  echo "ERROR: enable the Meson subproject (meson configure build -Dcufuzz=enabled && meson compile -C build) or set CUFUZZ_DIR." >&2
  exit 1
fi

if ! command -v nvdisasm >/dev/null 2>&1; then
  echo "ERROR: nvdisasm not on PATH (NVBit requires nvdisasm to instrument kernels)." >&2
  exit 1
fi

AFL_FUZZ="$CUFUZZ_DIR/Tools/AFLplusplus/afl-fuzz"
AFL_SHOWMAP="$CUFUZZ_DIR/Tools/AFLplusplus/afl-showmap"
AFL_CC="$CUFUZZ_DIR/Tools/AFLplusplus/afl-clang-fast++"
COV_SO="$CUFUZZ_DIR/src/cufuzz_cov_nvbit/cufuzz_cov.so"
SAND_WRAPPER="$CUFUZZ_DIR/src/cufuzz_sand/wrapper_memcheck.out"

for req in "$AFL_FUZZ" "$COV_SO"; do
  if [[ ! -e "$req" ]]; then
    echo "ERROR: missing $req — run: meson configure build -Dcufuzz=enabled && meson compile -C build" >&2
    exit 1
  fi
done

AFL_EXTRA=()
if [[ -n "$SECONDS_LIMIT" ]]; then
  AFL_EXTRA+=(-V "$SECONDS_LIMIT")
fi

if [[ "$MODE" == "sand" ]]; then
  if [[ ! -x "$SAND_WRAPPER" ]]; then
    echo "ERROR: missing $SAND_WRAPPER in $CUFUZZ_DIR." >&2
    exit 1
  fi
  CS_BIN="$(command -v compute-sanitizer)"
  echo "=== Running cuFuzz SAND (memcheck) -> $OUT_DIR/findings ==="
  exec env \
    ORIGINAL_APP="$(realpath "$VANILLA_BIN")" \
    SANITIZER_PATH="$CS_BIN" \
    SANITIZER_ARG="--tool=memcheck --report-api-errors=no --error-exitcode 99" \
    CUFUZZ_MAP_SIZE=65536 \
    AFL_SKIP_CPUFREQ=1 \
    AFL_NO_AFFINITY=1 \
    "$AFL_FUZZ" -i "$SEEDS_DIR" -o "$OUT_DIR/findings" -t 1000000 "${AFL_EXTRA[@]}" \
    -- "$SAND_WRAPPER" @@
fi

if [[ ! -x "$AFL_CC" ]]; then
  echo "ERROR: missing $AFL_CC in $CUFUZZ_DIR." >&2
  exit 1
fi

CUDA_ROOT="${CUDA_PATH:-${CUDA_HOME:-/usr/local/cuda}}"
KERNELS_LIB="build/tests/libfuzz_cufuzz_kernels.a"
if [[ ! -f "$KERNELS_LIB" ]]; then
  echo "Building $KERNELS_LIB via meson..."
  meson compile -C build tests/libfuzz_cufuzz_kernels.a
fi
LIB_FLAGS=()
for d in "$CUDA_ROOT/lib" "$CUDA_ROOT/lib64"; do
  [[ -d "$d" ]] && LIB_FLAGS+=("-L$d" "-Wl,-rpath,$d")
done

build_afl_driver() {
  local out_bin="$1"
  shift
  "$AFL_CC" -std=c++20 -O2 -g \
    "$@" \
    -Itests \
    tests/fuzz_cufuzz_gpu.cpp \
    "$KERNELS_LIB" \
    "${LIB_FLAGS[@]}" \
    -lcublas -lcudart -lmpfr -lgmp -lpthread \
    -o "$out_bin"
}

if [[ "$MODE" == "verify" ]]; then
  SHOWMAP_BIN="$OUT_DIR/fuzz-cufuzz-gpu-forksrv"
  echo "=== Building cuFuzz forkserver GPU target -> $SHOWMAP_BIN ==="
  build_afl_driver "$SHOWMAP_BIN"
  SEED="$SEEDS_DIR/seed_03_math_pow_a1.bin"
  echo "=== Verifying NVBit GPU coverage oracle on $SEED ==="
  AFL_SKIP_CPUFREQ=1 AFL_NO_AFFINITY=1 CUFUZZ_MAP_SIZE=65536 \
    "$AFL_SHOWMAP" -t 60000 -o "$OUT_DIR/map.host" -- "$SHOWMAP_BIN" "$SEED"
  AFL_SKIP_CPUFREQ=1 AFL_NO_AFFINITY=1 CUFUZZ_MAP_SIZE=65536 TOOL_VERBOSE=1 \
    AFL_PRELOAD="$COV_SO" \
    "$AFL_SHOWMAP" -t 60000 -o "$OUT_DIR/map.nvbit" -- "$SHOWMAP_BIN" "$SEED" \
    >"$OUT_DIR/nvbit.log" 2>&1
  HOST_TUPLES="$(wc -l <"$OUT_DIR/map.host")"
  NVBIT_TUPLES="$(wc -l <"$OUT_DIR/map.nvbit")"
  echo "CUFUZZ_VERIFY host_tuples=$HOST_TUPLES nvbit_tuples=$NVBIT_TUPLES"
  if [[ "$NVBIT_TUPLES" -le "$HOST_TUPLES" ]]; then
    echo "ERROR: NVBit did not add device coverage tuples (see $OUT_DIR/nvbit.log)" >&2
    tail -n 40 "$OUT_DIR/nvbit.log" >&2
    exit 1
  fi
  echo "PASS: NVBit GPU coverage verified (+$((NVBIT_TUPLES - HOST_TUPLES)) device tuples)"
  exit 0
fi

PERSISTENT_BIN="$OUT_DIR/fuzz-cufuzz-gpu-persistent"
echo "=== Building persistent cuFuzz GPU target -> $PERSISTENT_BIN ==="
build_afl_driver "$PERSISTENT_BIN" -DFUZZ_CUFUZZ_PERSISTENT=1

echo "=== Launching cuFuzz persistent GPU fuzzer -> $OUT_DIR/findings ==="
exec env \
  COV_PERSISTENT=1 \
  CUFUZZ_MAP_SIZE=65536 \
  AFL_SKIP_CPUFREQ=1 \
  AFL_NO_AFFINITY=1 \
  AFL_PRELOAD="$COV_SO" \
  "$AFL_FUZZ" -i "$SEEDS_DIR" -o "$OUT_DIR/findings" -t 1000000 "${AFL_EXTRA[@]}" \
  -- "$PERSISTENT_BIN"
