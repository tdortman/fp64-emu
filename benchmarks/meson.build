executable(
    'bench-arch',
    'bench_arch.cu',
    dependencies: [fp64_emu_dep],
    cuda_args: cuda_args,
    install: false,
)

executable(
    'bench-ops',
    'bench_ops.cu',
    dependencies: [fp64_emu_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args,
    install: false,
)

executable(
    'bench-workloads',
    'bench_workloads.cu',
    dependencies: [fp64_emu_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args,
    install: false,
)

executable(
    'bench-npb-ep',
    'bench_npb_ep.cu',
    dependencies: [fp64_emu_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args,
    install: false,
)

executable(
    'bench-orient2d',
    'bench_orient2d.cu',
    dependencies: [fp64_emu_dep, nvbench_dep, nvbench_main],
    cuda_args: cuda_args,
    install: false,
)
