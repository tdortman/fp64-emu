#!/usr/bin/env bash
# Build and run GPU coverage-guided fuzzing via NVlabs/cuFuzz (NVBit + AFL++ persistent / SAND)
# or sanitize the GPU fuzz harness directly with NVIDIA Compute Sanitizer.
#
# Usage:
#   ./scripts/run_cufuzz.sh --sanitize
#   CUFUZZ_DIR=/path/to/cuFuzz ./scripts/run_cufuzz.sh [--sand] [--out DIR] [--seconds N]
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
  echo "ERROR: set CUFUZZ_DIR to a built NVlabs/cuFuzz checkout (https://github.com/NVlabs/cuFuzz)." >&2
  exit 1
fi

AFL_FUZZ="$CUFUZZ_DIR/Tools/AFLplusplus/afl-fuzz"
AFL_CC="$CUFUZZ_DIR/Tools/AFLplusplus/afl-clang-fast++"
COV_SO="$CUFUZZ_DIR/src/cufuzz_cov_nvbit/cufuzz_cov.so"
SAND_WRAPPER="$CUFUZZ_DIR/src/cufuzz_sand/wrapper_memcheck.out"

for req in "$AFL_FUZZ" "$COV_SO"; do
  if [[ ! -e "$req" ]]; then
    echo "ERROR: missing $req — build NVlabs/cuFuzz first (GPU_ARCH=$GPU_ARCH ./build.sh)." >&2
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

PERSISTENT_BIN="$OUT_DIR/fuzz-cufuzz-gpu-persistent"
echo "=== Building persistent cuFuzz GPU target ($GPU_ARCH) -> $PERSISTENT_BIN ==="
nvcc -std=c++20 -O2 -lineinfo "-arch=$GPU_ARCH" \
  --expt-relaxed-constexpr --expt-extended-lambda \
  --compiler-bindir "$AFL_CC" \
  -DFP64_EMU_HAVE_CUBLAS=1 \
  -Iinclude -Itests \
  -Isubprojects/cccl/libcudacxx/include -Isubprojects/cccl/cub -Isubprojects/cccl/thrust \
  tests/fuzz_cufuzz_gpu.cu \
  -lcublas -lmpfr -lgmp \
  -o "$PERSISTENT_BIN"

echo "=== Launching cuFuzz persistent GPU fuzzer -> $OUT_DIR/findings ==="
exec env \
  COV_PERSISTENT=1 \
  CUFUZZ_MAP_SIZE=65536 \
  AFL_SKIP_CPUFREQ=1 \
  AFL_PRELOAD="$COV_SO" \
  "$AFL_FUZZ" -i "$SEEDS_DIR" -o "$OUT_DIR/findings" -t 1000000 "${AFL_EXTRA[@]}" \
  -- "$PERSISTENT_BIN" @@
