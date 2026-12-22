{
  description = "High-throughput non-matrix FP64 emulation for sm_120";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      devShells = nixpkgs.lib.genAttrs supportedSystems (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };

          lib = pkgs.lib;
          cudaPkgs = pkgs.cudaPackages_13_5;
          llvmPkgs = pkgs.llvmPackages_22;

          cudaToolkit = pkgs.symlinkJoin {
            name = "cuda-toolkit";

            paths = with cudaPkgs; [
              cuda_nvcc
              cuda_crt
              cuda_cudart
              cccl
              cuda_profiler_api.include
              cuda_sanitizer_api
              cuda_cuobjdump
              cuda_nvdisasm
              cuda_gdb.bin
              nsight_systems
              nsight_compute
              cuda_nvml_dev.include
              cuda_nvml_dev.stubs
              cuda_cupti.lib
              cuda_cupti.include
              libcurand.include
              libcurand.lib
              libcublas.lib
              cuda_nvrtc.lib
            ];
          };

          cuda = {
            arch = "1200";
            smTarget = "sm_120";
            path = cudaToolkit;

            version = {
              complete = cudaPkgs.cudaMajorMinorVersion;
              major = cudaPkgs.cudaMajorVersion;
              minor = lib.lists.last (builtins.splitVersion cuda.version.complete);
            };
          };

          buildInputs = [
            cudaToolkit
            pkgs.stdenv.cc.cc.lib
          ];

          nativeBuildInputs = with pkgs; [
            llvmPkgs.clang-tools
            llvmPkgs.clang
            meson
            ninja
            pkg-config
            cmake
            elan
            cadical
          ];
        in
        {
          default = pkgs.mkShell {
            inherit buildInputs nativeBuildInputs;

            env = {
              CPATH = lib.makeIncludePath [ cuda.path ];
              CUDA_HOME = cuda.path;
              LD_LIBRARY_PATH = "${
                lib.makeLibraryPath (buildInputs ++ nativeBuildInputs)
              }:/run/opengl-driver/lib";
            };

            shellHook = ''
              export PATH="${cuda.path}/compute-sanitizer:$PATH"

              if [ ! -e .clangd ]; then
                cat > .clangd <<EOF
              CompileFlags:
                Compiler: ${llvmPkgs.clang}/bin/clang++
                Add:
                  - -std=c++20
                  - -D__INTELLISENSE__
                  - -D__CLANGD__
                  - -I$(pwd)/subprojects/cccl/libcudacxx/include
                  - -I$(pwd)/subprojects/cccl/cub
                  - -I$(pwd)/subprojects/cccl/thrust
                  - -I${cuda.path}/include
                  - -I$(pwd)/include
                  - -I$(pwd)/benchmarks
                  - -I$(pwd)/subprojects/nvbench
                  - -I$(pwd)/build/subprojects/nvbench/__CMake_build
                  - -I$(pwd)/subprojects/googletest-1.18.0/googletest/include

                Remove:
                  - -Xcompiler=*
                  - -G
                  - "-arch=*"
                  - "-Xfatbin*"
                  - "-Xnvlink*"
                  - "-Xptxas*"
                  - "-gencode*"
                  - "--generate-code*"
                  - "--generate-line-info"
                  - "--compiler-options*"
                  - "--expt-extended-lambda"
                  - "--expt-relaxed-constexpr"
                  - "-forward-unknown-to-host-compiler"
                  - "-Werror=cross-execution-space-call"

              Diagnostics:
                UnusedIncludes: None

              ---

              If:
                PathMatch: .*\.(cu|cuh)$

              CompileFlags:
                Add:
                  - -xcuda
                  - --cuda-path=${cuda.path}
                  - --cuda-gpu-arch=${cuda.smTarget}
                  - -D__LIBCUDACXX__STD_VER=${cuda.version.major}
                  - -D__CUDACC_VER_MAJOR__=${cuda.version.major}
                  - -D__CUDACC_VER_MINOR__=${cuda.version.minor}
                  - -D__CUDA_ARCH__=${cuda.arch}
                  - -D__CUDACC_EXTENDED_LAMBDA__

              Diagnostics:
                Suppress:
                  - variadic_device_fn
                  - attributes_not_allowed
                  - undeclared_var_use_suggest
                  - typename_invalid_functionspec
                  - expected_expression
                  - deduction_guide_target_attr
              EOF

                echo ".clangd created by flake shellHook"
              fi
            '';
          };
        }
      );
    };
}
