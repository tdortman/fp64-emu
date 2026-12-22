gtest_main_dep = dependency('gtest_main', required: true)

test_accuracy = executable(
    'test-accuracy',
    'test_accuracy.cu',
    dependencies: [fp64_emu_dep, gtest_main_dep],
    cuda_args: cuda_args,
    install: false,
)

test_edge_cases = executable(
    'test-edge-cases',
    'test_edge_cases.cu',
    dependencies: [fp64_emu_dep, gtest_main_dep],
    cuda_args: cuda_args,
    install: false,
)

test_cccl_vectors = executable(
    'test-cccl-vectors',
    'test_cccl_vectors.cu',
    dependencies: [fp64_emu_dep, gtest_main_dep],
    cuda_args: cuda_args,
    install: false,
)

dump_ufp64_vectors = executable(
    'dump-ufp64-vectors',
    'dump_ufp64_vectors.cu',
    dependencies: [fp64_emu_dep],
    cuda_args: cuda_args,
    install: false,
)

fuzz_ufp64 = executable(
    'fuzz-ufp64',
    'fuzz_ufp64.cu',
    dependencies: [fp64_emu_dep],
    cuda_args: cuda_args,
    install: false,
)

test('accuracy', test_accuracy, protocol: 'gtest')
test('edge-cases', test_edge_cases, protocol: 'gtest')
test('cccl-vectors', test_cccl_vectors, protocol: 'gtest')
test('fuzz-ufp64-smoke', fuzz_ufp64, args: ['--target', 'all', '--rounds', '8', '--seed', '0x20261222'])
