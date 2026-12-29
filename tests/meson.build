gtest_main_dep = dependency('gtest_main', required: true)
mpfr_dep = cpp_compiler.find_library('mpfr', required: false)
gmp_dep = cpp_compiler.find_library('gmp', required: false)
have_mpfr = mpfr_dep.found() and gmp_dep.found() and cpp_compiler.has_header(
    'mpfr.h',
)

minimd_data_arg = '-DMINIMD_DATA_DIR="' + (
    meson.project_source_root() / 'benchmarks/data'
) + '"'

test_accuracy_deps = [internal_research_dep, cccl_dep, gtest_main_dep]
test_accuracy_cuda_args = cuda_args + [minimd_data_arg]
if have_mpfr
    test_accuracy_deps += [mpfr_dep, gmp_dep]
    test_accuracy_cuda_args += ['-DFP64_EMU_HAVE_MPFR=1']
endif

test_accuracy = executable(
    'test-accuracy',
    [
        'test_accuracy_workloads.cu',
        'test_accuracy_apps.cu',
        'test_accuracy_math.cu',
    ],
    dependencies: test_accuracy_deps,
    cuda_args: test_accuracy_cuda_args,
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

pure_sass_probe = executable(
    'pure-sass-probe',
    'pure_sass_probe.cu',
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

uv = find_program('uv', required: true)
sass_targets = [
    test_accuracy,
    test_edge_cases,
    verify_math_rne,
    pure_sass_probe,
]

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
        args: [
            'run',
            '--script',
            files('verify_dgemm_oracle.py'),
            dgemm_oracle_harness,
        ],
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

test(
    'pure-sass-zero-fp64',
    uv,
    args: ['run', '--script', files('check_pure_sass.py'), sass_targets],
    timeout: 90,
)
if have_mpfr
    mpfr_oracle_cli = executable(
        'mpfr-oracle-cli',
        'mpfr_oracle_cli.cpp',
        dependencies: [mpfr_dep, gmp_dep],
        install: false,
    )
    cufuzz_kernel_deps = [fp64_emu_dep, cccl_dep]
    cufuzz_cuda_args = cuda_args + ['-lineinfo']
    if cublas_lib.found()
        cufuzz_kernel_deps += [cublas_dep]
        cufuzz_cuda_args += ['-DFP64_EMU_HAVE_CUBLAS=1']
    endif
    fuzz_cufuzz_kernels = static_library(
        'fuzz_cufuzz_kernels',
        'fuzz_cufuzz_gpu_kernels.cu',
        dependencies: cufuzz_kernel_deps,
        cuda_args: cufuzz_cuda_args,
        install: false,
    )
    fuzz_cufuzz_gpu = executable(
        'fuzz-cufuzz-gpu',
        'fuzz_cufuzz_gpu.cpp',
        link_with: [fuzz_cufuzz_kernels],
        dependencies: cufuzz_kernel_deps + [mpfr_dep, gmp_dep],
        install: false,
    )
    test('cufuzz-gpu-smoke', fuzz_cufuzz_gpu, args: ['--self-test'], timeout: 60)
    if build_cufuzz
        run_target(
            'cufuzz',
            command: [
                uv,
                'run',
                '--script',
                files('../scripts/run_cufuzz.py'),
            ],
            env: {'CUFUZZ_DIR': cufuzz_dir},
            depends: [fuzz_cufuzz_gpu, cufuzz_sub.get_variable('cufuzz_build')],
        )
        run_target(
            'cufuzz-sand',
            command: [
                uv,
                'run',
                '--script',
                files('../scripts/run_cufuzz.py'),
                '--mode',
                'sand',
            ],
            env: {'CUFUZZ_DIR': cufuzz_dir},
            depends: [fuzz_cufuzz_gpu, cufuzz_sub.get_variable('cufuzz_build')],
        )
    endif
    test(
        'verify-math-rne',
        uv,
        args: [
            'run',
            '--script',
            files('verify_math_rne.py'),
            verify_math_rne,
            '--mpfr-oracle',
            mpfr_oracle_cli,
        ],
        timeout: 120,
    )
else
    test(
        'verify-math-rne',
        uv,
        args: ['run', '--script', files('verify_math_rne.py'), verify_math_rne],
        timeout: 120,
    )
endif
