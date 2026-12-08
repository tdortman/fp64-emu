project(
    'fp64-emu',
    ['cuda', 'cpp'],
    version: '0.1.0',
    meson_version: '>= 1.3.0',
    default_options: [
        'warning_level=2',
        'cpp_std=c++20',
        'buildtype=release',
    ],
)

cuda_arch_args = [
    '-gencode=arch=compute_120,code=sm_120',
]

cuda_args = [
    '-std=c++20',
    '--expt-extended-lambda',
    '--expt-relaxed-constexpr',
    '--generate-line-info',
    '-Xptxas=-v',
] + cuda_arch_args

driver_library_dir = get_option('driver_library_dir')
cuda_driver_cmake_defines = driver_library_dir == '' ? {} : {
    'CUDA_cuda_driver_LIBRARY': driver_library_dir / 'libcuda.so',
    'CUDA_nvml_LIBRARY': driver_library_dir / 'libnvidia-ml.so',
}

cccl_dep = subproject(
    'cccl',
    default_options: {'driver_library_dir': driver_library_dir},
).get_variable('cccl_dep')

inc = include_directories('include')

fp64_emu_dep = declare_dependency(
    include_directories: inc,
    dependencies: [cccl_dep],
)

build_benchmarks = get_option('benchmarks').enabled()
build_tests = get_option('tests').enabled()

nvbench_dep = disabler()
nvbench_main = disabler()
if build_benchmarks
    nlohmann_json_dep = subproject('nlohmann_json').get_variable('nlohmann_json_dep')
    cmake = import('cmake')

    nvbench_opts = cmake.subproject_options()
    nvbench_opts.set_override_option('cuda_std', 'c++17')
    nvbench_opts.add_cmake_defines({
        'CMAKE_CXX_STANDARD': '20',
        'CCCL_DIR': meson.project_source_root() / 'subprojects/cccl/lib/cmake/cccl',
        'CMAKE_PROJECT_NVBench_INCLUDE': meson.project_source_root() / 'subprojects/packagefiles/nvbench/cccl.cmake',
        'CPM_nlohmann_json_SOURCE': meson.project_source_root() / 'subprojects/nlohmann_json-3.12.0',
        'NVBENCH_JSON_INCLUDE': meson.project_source_root() / 'subprojects/nlohmann_json-3.12.0/include',
    })
    if get_option('rapids_cmake_source') != ''
        nvbench_opts.add_cmake_defines({
            'FETCHCONTENT_SOURCE_DIR_RAPIDS-CMAKE': get_option('rapids_cmake_source'),
        })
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

if build_benchmarks
    subdir('benchmarks')
endif

if build_tests
    subdir('tests')
endif
