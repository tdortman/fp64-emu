executable(
    'bench-arch',
    'bench_arch.cu',
    dependencies: [fp64_emu_dep, cccl_dep],
    cuda_args: cuda_args,
    install: false,
)

bench_math_shards = []
foreach shard : [0, 1, 2, 3, 4, 5, 6, 7, 8]
    bench_math_shards += static_library(
        f'bench_math_shard_@shard@',
        ['detail/ops/math_bench_shard.cu', 'detail/ops/math_slowpath_probe.cu'],
        dependencies: [internal_research_dep, cccl_dep],
        cuda_args: cuda_args + [f'-DFP64_EMU_MATH_SHARD=@shard@'],
        install: false,
    )
endforeach

executable(
    'bench-ops',
    ['bench_ops.cu'],
    link_with: bench_math_shards,
    dependencies: [internal_research_dep, cccl_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args,
    install: false,
)

executable(
    'bench-workloads',
    'bench_workloads.cu',
    dependencies: [internal_research_dep, cccl_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args,
    install: false,
)

executable(
    'bench-npb-ep',
    'bench_npb_ep.cu',
    dependencies: [internal_research_dep, cccl_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args,
    install: false,
)

executable(
    'bench-orient2d',
    'bench_orient2d.cu',
    dependencies: [internal_research_dep, cccl_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args,
    install: false,
)

minimd_data_arg = '-DMINIMD_DATA_DIR="' + (meson.current_source_dir() / 'data') + '"'

executable(
    'bench-stiff-ode',
    'bench_stiff_ode.cu',
    dependencies: [internal_research_dep, cccl_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args,
    install: false,
)

executable(
    'bench-chaotic-ode',
    'bench_chaotic_ode.cu',
    dependencies: [internal_research_dep, cccl_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args,
    install: false,
)

executable(
    'bench-minimd',
    'bench_minimd.cu',
    dependencies: [internal_research_dep, cccl_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args + [minimd_data_arg],
    install: false,
)

executable(
    'bench-ablation',
    'bench_ablation.cu',
    dependencies: [internal_research_dep, cccl_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args + [minimd_data_arg],
    install: false,
)

# Isolated -rdc=true build for CCCL fp64emu_high library mode (CCCL_FPEMU_LIB=1).
# Default ABI beats nv_abi preserve_n_data(16) preserve_n_control(2) on sm_120 (up to 18% faster).
cccl_fpemu_abi_args = ['-rdc=true']

cccl_fpemu_lib = static_library(
    'cccl_fpemu_lib',
    'cccl_fpemu_lib.cu',
    dependencies: [cccl_dep],
    cuda_args: cuda_args + cccl_fpemu_abi_args + ['-D_CCCL_FPEMU_BUILD_LIB'],
    install: false,
)

executable(
    'bench-cccl-lib',
    'bench_cccl_lib.cu',
    link_with: [cccl_fpemu_lib],
    dependencies: [internal_research_dep, cccl_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args + cccl_fpemu_abi_args + [
        '-DCCCL_FPEMU_LIB=1',
        minimd_data_arg,
    ],
    link_args: ['-rdc=true'] + cuda_arch_args,
    install: false,
)

cpu_march = get_option('cpu_march')
cpu_native_flags = [
    '-O3',
    '-march=' + cpu_march,
    '-fopenmp',
    '-fno-fast-math',
    '-fno-math-errno',
    '-ffp-contract=off',
]
if cpp_compiler.compiles(
    '#ifndef __AVX512F__\n#error no avx512f\n#endif\n',
    args: ['-march=' + cpu_march],
    name: 'AVX-512F support for -march=' + cpu_march,
)
    cpu_native_flags += ['-mprefer-vector-width=512']
endif
cpu_native_flags_arg = '-DCPU_NATIVE_FLAGS="' + ' '.join(cpu_native_flags) + '"'

executable(
    'bench-cpu-native',
    'bench_cpu_native.cpp',
    cpp_args: cpu_native_flags + [minimd_data_arg, cpu_native_flags_arg],
    link_args: ['-fopenmp'],
    install: false,
)

if cublas_lib.found()
    executable(
        'bench-dgemm',
        'bench_dgemm.cu',
        dependencies: [
            internal_research_dep,
            cccl_dep,
            cublas_dep,
            nvbench_dep,
            nvbench_main,
        ],
        cuda_args: cuda_args,
        install: false,
    )
    vnncomp_data_arg = '-DVNNCOMP_DATA_DIR="' + (
        meson.current_source_dir() / 'data/vnncomp'
    ) + '"'
    executable(
        'bench-nn-verify',
        'bench_nn_verify.cu',
        dependencies: [
            fp64_emu_dep,
            cccl_dep,
            cublas_dep,
            nvbench_dep,
            nvbench_main,
        ],
        cuda_args: cuda_args + [vnncomp_data_arg],
        install: false,
    )
    executable(
        'bench-ipm',
        'bench_ipm.cu',
        dependencies: [
            fp64_emu_dep,
            cccl_dep,
            cublas_dep,
        ],
        cuda_args: cuda_args,
        install: false,
    )
endif
