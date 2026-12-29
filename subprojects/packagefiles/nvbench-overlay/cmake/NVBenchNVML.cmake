# Since this file is installed, we need to make sure that the CUDAToolkit has
# been found by consumers:
if (NOT TARGET CUDA::toolkit)
  find_package(CUDAToolkit REQUIRED)
endif()

add_library(nvbench::nvml INTERFACE IMPORTED)
target_link_libraries(nvbench::nvml INTERFACE CUDA::nvml)
