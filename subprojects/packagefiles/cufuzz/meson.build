project('cufuzz', ['c', 'cpp'], version: '0.1.0', meson_version: '>= 1.1')

bash = find_program('bash', required: true)
cufuzz_src_dir = meson.current_source_dir()
cufuzz_gpu_arch = get_option('cufuzz_gpu_arch')

cufuzz_build = custom_target(
    'cufuzz-build',
    output: 'cufuzz.stamp',
    command: [
        bash,
        '-c',
        'set -euo pipefail; ' + '(cd "$1" && ' + 'if [[ ! -f Tools/AFLplusplus/Makefile ]]; then ' + '  git submodule update --init --depth 1 Tools/AFLplusplus; ' + 'fi && ' + 'export CUDA_PATH="${CUDA_PATH:-${CUDA_HOME:-/usr/local/cuda}}" && ' + 'export LIBRARY_PATH="${CUDA_PATH}/lib:${CUDA_PATH}/lib64:/run/opengl-driver/lib:${LIBRARY_PATH:-}" && ' + 'GPU_ARCH="$2" ./build.sh' + '); touch "$3"',
        '--',
        cufuzz_src_dir,
        cufuzz_gpu_arch,
        '@OUTPUT@',
    ],
    build_by_default: true,
    console: true,
)

cufuzz_dep = declare_dependency(
    sources: [cufuzz_build],
    variables: {'cufuzz_dir': cufuzz_src_dir},
)
meson.override_dependency('cufuzz', cufuzz_dep)
