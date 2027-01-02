project(
    'fp64-emu',
    ['cuda', 'cpp'],
    version: '0.8.0',
    license: 'BSL-1.0',
    license_files: 'LICENSE',
    meson_version: '>= 1.3.0',
    default_options: [
        'warning_level=2',
        'cpp_std=c++20',
        'buildtype=release',
    ],
)

raw_cuda_archs = get_option('gpu_archs')
if raw_cuda_archs.length() == 0
    env_cuda_archs = run_command('printenv', 'CUDAARCHS', check: false).stdout().strip()
    if env_cuda_archs != '' and env_cuda_archs != 'native'
        raw_cuda_archs = env_cuda_archs.replace(';', ',').split(',')
    endif
endif
if raw_cuda_archs.length() == 0
    nvidia_smi = find_program('nvidia-smi', required: false)
    if nvidia_smi.found()
        cap_res = run_command(
            nvidia_smi,
            '--query-gpu=compute_cap',
            '--format=csv,noheader',
            check: false,
        )
        if cap_res.returncode() == 0
            foreach line : cap_res.stdout().strip().split('\n')
                cap = line.strip().replace('.', '')
                if cap != '' and cap.to_int() >= 80 and cap not in raw_cuda_archs
                    raw_cuda_archs += [cap]
                endif
            endforeach
        endif
    endif
endif
if raw_cuda_archs.length() == 0
    raw_cuda_archs = ['80', '86', '89', '90', '100', '120']
endif

cuda_archs = []
cuda_arch_args = []
foreach raw_arch : raw_cuda_archs
    arch = raw_arch.strip().replace('sm_', '').replace('compute_', '')
    if arch == ''
        continue
    endif
    if arch.to_int() < 80
        error(
            'fp64-emu requires compute capability sm_80 or newer, got sm_' + arch,
        )
    endif
    if arch not in cuda_archs
        cuda_archs += [arch]
        cuda_arch_args += ['-gencode=arch=compute_' + arch + ',code=sm_' + arch]
    endif
endforeach
if cuda_archs.length() == 0
    error('gpu_archs resolved to an empty list')
endif
message('CUDA target architectures: ' + ', '.join(cuda_archs))

cuda_args = [
    '-std=c++20',
    '--expt-extended-lambda',
    '--expt-relaxed-constexpr',
    '--generate-line-info',
    '-Xptxas=-v',
] + cuda_arch_args

if host_machine.system() == 'linux'
    # Emit DT_RUNPATH so LD_LIBRARY_PATH (e.g. EasyBuild GCC libstdc++) takes precedence over
    # /usr/lib64 when driver_library_dir=/usr/lib64.
    add_project_link_arguments('-Xlinker=--enable-new-dtags', language: 'cuda')
    add_project_link_arguments('-Wl,--enable-new-dtags', language: 'cpp')
endif

driver_library_dir = get_option('driver_library_dir')
cuda_driver_cmake_defines = driver_library_dir == '' ? {} : {
    'CUDA_cuda_driver_LIBRARY': driver_library_dir / 'libcuda.so',
    'CUDA_nvml_LIBRARY': driver_library_dir / 'libnvidia-ml.so',
}

inc = include_directories('include')

cccl_dep = subproject(
    'cccl',
    default_options: {'driver_library_dir': driver_library_dir},
).get_variable('cccl_dep')

fp64_emu_dep = declare_dependency(
    include_directories: inc,
    dependencies: [cccl_dep],
)
meson.override_dependency('fp64-emu', fp64_emu_dep)

# Internal-only include paths for literature baselines (benchmarks/baselines/) and
# experimental methods (experimental/). Never exported in fp64_emu_dep or installed.
internal_inc = include_directories('.')
internal_research_dep = declare_dependency(
    include_directories: internal_inc,
    dependencies: [fp64_emu_dep],
)

install_headers(
    'include/fp64_emu/atomic.cuh',
    'include/fp64_emu/complex.cuh',
    'include/fp64_emu/dgemm.cuh',
    'include/fp64_emu/dgemm_tc.cuh',
    'include/fp64_emu/dual_pipe.cuh',
    'include/fp64_emu/fp64_emu.cuh',
    'include/fp64_emu/math.cuh',
    'include/fp64_emu/ufp64.cuh',
    subdir: 'fp64_emu',
)
install_headers(
    'include/fp64_emu/detail/config.cuh',
    'include/fp64_emu/detail/ptx.cuh',
    'include/fp64_emu/detail/softfloat_f64.cuh',
    subdir: 'fp64_emu/detail',
)
install_headers(
    'include/fp64_emu/detail/dgemm/kernels.cuh',
    subdir: 'fp64_emu/detail/dgemm',
)
install_headers(
    'include/fp64_emu/detail/dgemm_tc/crt.cuh',
    'include/fp64_emu/detail/dgemm_tc/kulisch.cuh',
    'include/fp64_emu/detail/dgemm_tc/launch.cuh',
    'include/fp64_emu/detail/dgemm_tc/quantize.cuh',
    'include/fp64_emu/detail/dgemm_tc/reconstruct.cuh',
    'include/fp64_emu/detail/dgemm_tc/workspace.cuh',
    subdir: 'fp64_emu/detail/dgemm_tc',
)
install_headers(
    'include/fp64_emu/detail/math/cr.cuh',
    'include/fp64_emu/detail/math/bessel.cuh',
    'include/fp64_emu/detail/math/bessel_tables.cuh',
    'include/fp64_emu/detail/math/cr_exact_algebraic.cuh',
    'include/fp64_emu/detail/math/cr_mpf_bessel.cuh',
    'include/fp64_emu/detail/math/cr_mpf_exp_log.cuh',
    'include/fp64_emu/detail/math/cr_mpf_special.cuh',
    'include/fp64_emu/detail/math/cr_mpf_trig.cuh',
    'include/fp64_emu/detail/math/cuda_extra.cuh',
    'include/fp64_emu/detail/math/exp_log.cuh',
    'include/fp64_emu/detail/math/extra.cuh',
    'include/fp64_emu/detail/math/extra_tables.cuh',
    'include/fp64_emu/detail/math/hyperbolic.cuh',
    'include/fp64_emu/detail/math/kernels.cuh',
    'include/fp64_emu/detail/math/mpf.cuh',
    'include/fp64_emu/detail/math/mpf_constants.cuh',
    'include/fp64_emu/detail/math/tables.cuh',
    'include/fp64_emu/detail/math/trig.cuh',
    subdir: 'fp64_emu/detail/math',
)
install_headers(
    'include/fp64_emu/detail/ufp64/add.cuh',
    'include/fp64_emu/detail/ufp64/cmp.cuh',
    'include/fp64_emu/detail/ufp64/cvt.cuh',
    'include/fp64_emu/detail/ufp64/directed.cuh',
    'include/fp64_emu/detail/ufp64/divsqrt.cuh',
    'include/fp64_emu/detail/ufp64/fma.cuh',
    'include/fp64_emu/detail/ufp64/limits.cuh',
    'include/fp64_emu/detail/ufp64/mul.cuh',
    'include/fp64_emu/detail/ufp64/ops.cuh',
    'include/fp64_emu/detail/ufp64/pure_fallback.cuh',
    'include/fp64_emu/detail/ufp64/round.cuh',
    'include/fp64_emu/detail/ufp64/storage.cuh',
    'include/fp64_emu/detail/ufp64/types.cuh',
    'include/fp64_emu/detail/ufp64/warp.cuh',
    subdir: 'fp64_emu/detail/ufp64',
)

pkgconfig = import('pkgconfig')
pkgconfig.generate(
    name: 'fp64-emu',
    filebase: 'fp64-emu',
    description: 'Header-only high-throughput FP64 emulation for NVIDIA GPUs (sm_80+)',
)

build_benchmarks = get_option('benchmarks').enabled()
build_tests = get_option('tests').enabled()
build_cufuzz = get_option('cufuzz').enabled()

cufuzz_dir = ''
if build_cufuzz
    cufuzz_sub = subproject(
        'cufuzz',
        required: true,
        default_options: {'cufuzz_gpu_arch': 'sm_' + cuda_archs[0]},
    )
    cufuzz_dep = cufuzz_sub.get_variable('cufuzz_dep')
    cufuzz_dir = cufuzz_dep.get_variable('cufuzz_dir')
endif

nvbench_dep = disabler()
nvbench_main = disabler()
if build_benchmarks
    nlohmann_json_dep = subproject('nlohmann_json').get_variable(
        'nlohmann_json_dep',
    )
    cmake = import('cmake')

    nvbench_opts = cmake.subproject_options()
    nvbench_opts.set_override_option('cuda_std', 'c++17')
    nvbench_opts.add_cmake_defines(
        {
            'CMAKE_CXX_STANDARD': '20',
            'CMAKE_CUDA_ARCHITECTURES': ';'.join(cuda_archs),
            'CCCL_DIR': meson.project_source_root() / 'subprojects/cccl/lib/cmake/cccl',
            'CMAKE_PROJECT_NVBench_INCLUDE': meson.project_source_root() / 'subprojects/packagefiles/nvbench/cccl.cmake',
            'CPM_nlohmann_json_SOURCE': meson.project_source_root() / 'subprojects/nlohmann_json-3.12.0',
            'NVBENCH_JSON_INCLUDE': meson.project_source_root() / 'subprojects/nlohmann_json-3.12.0/include',
        },
    )
    if get_option('rapids_cmake_source') != ''
        nvbench_opts.add_cmake_defines(
            {
                'FETCHCONTENT_SOURCE_DIR_RAPIDS-CMAKE': get_option(
                    'rapids_cmake_source',
                ),
            },
        )
    endif
    nvbench_opts.add_cmake_defines(cuda_driver_cmake_defines)
    nvbench_cmake = cmake.subproject(
        'nvbench',
        required: true,
        options: nvbench_opts,
    )
    nvbench_dep = nvbench_cmake.dependency('nvbench')
    nvbench_main = nvbench_cmake.dependency('nvbench.main')
endif

fs = import('fs')
cpp_compiler = meson.get_compiler('cpp')
cuda_home = run_command('printenv', 'CUDA_HOME', check: false).stdout().strip()
if cuda_home == '' and fs.is_dir('/usr/local/cuda')
    cuda_home = '/usr/local/cuda'
endif
cublas_search_dirs = cuda_home != '' ? [cuda_home / 'lib', cuda_home / 'lib64'] : []
cublas_lib = cpp_compiler.find_library(
    'cublas',
    dirs: cublas_search_dirs,
    required: false,
)
cublas_dep = disabler()
if cublas_lib.found()
    cublas_inc = cuda_home != '' ? include_directories(
        cuda_home / 'include',
        is_system: true,
    ) : []
    cublas_dep = declare_dependency(
        dependencies: [cublas_lib],
        include_directories: cublas_inc,
    )
endif

if build_benchmarks
    subdir('benchmarks')
endif

if build_tests
    subdir('tests')
endif
