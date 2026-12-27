gtest_main_dep = dependency('gtest_main', required: true)

minimd_data_arg = '-DMINIMD_DATA_DIR="' + (
    meson.project_source_root() / 'benchmarks/data'
) + '"'

test_accuracy = executable(
    'test-accuracy',
    [
        'test_accuracy_workloads.cu',
        'test_accuracy_apps.cu',
        'test_accuracy_math.cu',
    ],
    dependencies: [internal_research_dep, cccl_dep, gtest_main_dep],
    cuda_args: cuda_args + [minimd_data_arg],
    install: false,
)

test_edge_cases = executable(
    'test-edge-cases',
    [
        'test_edge_cases_arith.cu',
        'test_edge_cases_ops.cu',
    ],
    dependencies: [internal_research_dep, cccl_dep, gtest_main_dep],
    cuda_args: cuda_args,
    install: false,
)

test_ufp64_fma_fast_path = executable(
    'test-ufp64-fma-fast-path',
    'test_ufp64_fma_fast_path.cu',
    dependencies: [internal_research_dep, cccl_dep, gtest_main_dep],
    cuda_args: cuda_args,
    install: false,
)

test_cccl_vectors = executable(
    'test-cccl-vectors',
    'test_cccl_vectors.cu',
    dependencies: [internal_research_dep, cccl_dep, gtest_main_dep],
    cuda_args: cuda_args,
    install: false,
)

dump_ufp64_vectors = executable(
    'dump-ufp64-vectors',
    'dump_ufp64_vectors.cu',
    dependencies: [fp64_emu_dep, cccl_dep],
    cuda_args: cuda_args,
    install: false,
)

fuzz_ufp64 = executable(
    'fuzz-ufp64',
    'fuzz_ufp64.cu',
    dependencies: [internal_research_dep, cccl_dep],
    cuda_args: cuda_args,
    install: false,
)

verify_mufu_seeds = executable(
    'verify-mufu-seeds',
    'verify_mufu_seeds.cu',
    dependencies: [fp64_emu_dep, cccl_dep],
    cuda_args: cuda_args,
    install: false,
)

verify_math_rne = executable(
    'verify-math-rne',
    'verify_math_rne.cu',
    dependencies: [fp64_emu_dep, cccl_dep],
    cuda_args: cuda_args,
    install: false,
)

test('accuracy', test_accuracy, protocol: 'gtest')
test('edge-cases', test_edge_cases, protocol: 'gtest')
test('ufp64-fma-fast-path', test_ufp64_fma_fast_path, protocol: 'gtest')
test('cccl-vectors', test_cccl_vectors, protocol: 'gtest')
test('verify-mufu-seeds', verify_mufu_seeds)
test(
    'fuzz-ufp64-smoke',
    fuzz_ufp64,
    args: ['--target', 'all', '--rounds', '8', '--seed', '0x20261222'],
)

uv = find_program('uv', required: false)
sass_targets = [test_accuracy, test_edge_cases, verify_math_rne]

if cublas_lib.found()
    test_dgemm_tc = executable(
        'test-dgemm-tc',
        'test_dgemm_tc.cu',
        dependencies: [
            internal_research_dep,
            cccl_dep,
            cublas_dep,
            gtest_main_dep,
        ],
        cuda_args: cuda_args,
        install: false,
    )
    test('dgemm-tc', test_dgemm_tc, protocol: 'gtest')
    sass_targets += [test_dgemm_tc]

    dgemm_oracle_harness = executable(
        'dgemm-oracle-harness',
        'dgemm_oracle_harness.cu',
        dependencies: [
            fp64_emu_dep,
            cccl_dep,
            cublas_dep,
        ],
        cuda_args: cuda_args,
        install: false,
    )
    test(
        'verify-dgemm-oracle',
        uv,
        args: ['run', '--script', files('verify_dgemm_oracle.py'), dgemm_oracle_harness],
        timeout: 120,
    )

    test_multi_gpu = executable(
        'test-multi-gpu',
        'test_multi_gpu.cu',
        dependencies: [
            internal_research_dep,
            cccl_dep,
            cublas_dep,
            gtest_main_dep,
        ],
        cuda_args: cuda_args,
        install: false,
    )
    test('multi-gpu', test_multi_gpu, protocol: 'gtest')
endif

if uv.found()
    test(
        'pure-sass-zero-fp64',
        uv,
        args: ['run', '--script', files('check_pure_sass.py'), sass_targets],
        timeout: 90,
    )
    test(
        'verify-math-rne',
        uv,
        args: ['run', '--script', files('verify_math_rne.py'), verify_math_rne],
        timeout: 120,
    )
endif
