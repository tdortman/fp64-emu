{
  description = "High-throughput FP64 emulation for NVIDIA GPUs (sm_80+)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      treefmt-nix,
      ...
    }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
      pkgsFor =
        system:
        import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
      cudaEnvFor =
        pkgs:
        let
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
              libcublas.include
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
        in
        {
          inherit llvmPkgs cudaToolkit cuda;
        };
      treefmtEval = forAllSystems (
        system:
        let
          pkgs = pkgsFor system;
          cudaEnv = cudaEnvFor pkgs;
          clangTidyOne = pkgs.writeShellApplication {
            name = "treefmt-clang-tidy-one";
            runtimeInputs = [ cudaEnv.llvmPkgs.clang-tools ];
            text = ''
              f="$1"
              extra=()
              if [[ "$f" == *.cu || "$f" == *.cuh ]]; then
                extra=(
                  -xcuda
                  "--cuda-path=${cudaEnv.cuda.path}"
                  "--cuda-gpu-arch=${cudaEnv.cuda.smTarget}"
                  --cuda-device-only
                  "-D__CUDA_ARCH__=${cudaEnv.cuda.arch}"
                )
              fi
              exec clang-tidy --quiet --config-file=.clang-tidy --warnings-as-errors="*" "$f" -- \
                -std=c++20 \
                "--gcc-toolchain=${pkgs.gcc.cc}" \
                "''${extra[@]}" \
                -I. -Iinclude \
                -isystem "${cudaEnv.cuda.path}/include" \
                -isystem "${pkgs.gtest.dev}/include" \
                -isystem "${pkgs.mpfr.dev}/include" \
                -isystem "${pkgs.gmp.dev}/include"
            '';
          };
          clangTidyWrapper = pkgs.writeShellApplication {
            name = "treefmt-clang-tidy";
            runtimeInputs = [
              pkgs.findutils
              pkgs.coreutils
            ];
            text = ''
              jobs="''${NIX_BUILD_CORES:-0}"
              if [ "$jobs" -le 0 ] 2>/dev/null; then
                jobs="$(nproc)"
              fi
              printf '%s\0' "$@" | xargs -0 -r -P "$jobs" -n 1 "${pkgs.lib.getExe clangTidyOne}"
            '';
          };
        in
        treefmt-nix.lib.evalModule pkgs {
          projectRootFile = "flake.nix";
          programs.clang-format = {
            enable = true;
            package = cudaEnv.llvmPkgs.clang-tools;
          };
          settings.formatter.clang-format.includes = [
            "*.cu"
            "*.cuh"
          ];
          # Run clang-tidy on all C++/CUDA files whose headers are available in the offline check sandbox.
          # Excludes benchmarks/ and tests/ that transitively require Meson-fetched nvbench, cufuzz, or cuda/fpemu.
          settings.formatter.clang-tidy = {
            command = pkgs.lib.getExe clangTidyWrapper;
            includes = [
              "include/**/*.cuh"
              "experimental/**/*.cuh"
              "proofs/*.cu"
              "tests/*.cu"
              "tests/*.cuh"
              "tests/*.cpp"
              "tests/*.hpp"
              "tests/detail/*.cuh"
            ];
            excludes = [
              "tests/fuzz_*"
              "tests/test_accuracy_apps.cu"
              "tests/test_accuracy_workloads.cu"
              "tests/test_cccl_vectors.cu"
              "tests/test_edge_cases_arith.cu"
            ];
          };
          programs.nixfmt.enable = true;
          programs.meson.enable = true;
          programs.shfmt = {
            enable = true;
            indent_size = 2;
          };
          programs.shellcheck = {
            enable = true;
            includes = [ "*.sh" ];
          };
          programs.ruff-check.enable = true;
          programs.ruff-format.enable = true;
          # The scripts name uv to fetch their imports, which the sandbox of a check cannot.
          settings.formatter.ty = {
            command = pkgs.lib.getExe pkgs.ty;
            includes = [
              "*.py"
              "*.pyi"
            ];
            options = [
              "check"
              "--python"
              "${pkgs.python3.withPackages (packages: [
                packages.matplotlib
                packages.mpmath
                packages.numpy
                packages.typer
              ])}"
              "--config"
              ''project-manager.script = "none"''
            ];
          };
          programs.prettier.enable = true;
          programs.taplo.enable = true;
          programs.cmake-format.enable = true;
          settings.excludes = [
            "benchmarks/data/**"
            "benchmarks/results/**/bench_*.md"
            "benchmarks/results/**/*.txt"
            "benchmarks/results/**/*.log"
            "paper/figures/**"
            "subprojects/packagefiles/**/*.patch"
            "subprojects/*.wrap"
            "flake.lock"
            "proofs/lake-manifest.json"
            "proofs/lean-toolchain"
            "*.lean"
          ];
        }
      );
    in
    {
      formatter = forAllSystems (system: treefmtEval.${system}.config.build.wrapper);

      checks = forAllSystems (system: {
        formatting = treefmtEval.${system}.config.build.check self;
      });

      devShells = forAllSystems (
        system:
        let
          pkgs = pkgsFor system;
          lib = pkgs.lib;
          inherit (cudaEnvFor pkgs) llvmPkgs cudaToolkit cuda;

          buildInputs = [
            cudaToolkit
            pkgs.stdenv.cc.cc.lib
            pkgs.mpfr
            pkgs.gmp
            pkgs.xxhash
          ];

          nativeBuildInputs = with pkgs; [
            llvmPkgs.clang-tools
            llvmPkgs.clang
            llvmPkgs.llvm.dev
            bc
            wget
            meson
            ninja
            pkg-config
            cmake
            elan
            cadical
            texliveFull
            treefmtEval.${system}.config.build.wrapper
          ];
        in
        {
          default = pkgs.mkShell {
            inherit buildInputs nativeBuildInputs;

            env = {
              CPATH = lib.makeIncludePath [
                cuda.path
                pkgs.mpfr.dev
                pkgs.gmp.dev
                pkgs.xxhash
              ];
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
                  - -idirafter
                  - $(g++ -print-file-name=include)

                Remove:
                  - -Xcompiler=*
                  - -G
                  - "-arch=*"
                  - "-rdc=*"
                  - "-isystem=*"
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
