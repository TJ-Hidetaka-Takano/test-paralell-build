cmake_minimum_required(VERSION 3.21)

project(test-parallel-build)

include(ExternalProject)

# 並列処理数算出
execute_process(
  COMMAND bash -c "echo $(( $(lscpu --parse=core | grep -v '^#' | sort -u | wc -l) + 1 ))"
  OUTPUT_VARIABLE PAR_NUM
  OUTPUT_STRIP_TRAILING_WHITESPACE
)
if(NOT PAR_NUM OR PAR_NUM EQUAL 0)
  set(PAR_NUM 1) # デフォルト値
endif()
# set(CMAKE_BUILD_PARALLEL_LEVEL ${PAR_NUM})
message(STATUS "Parallel build num: ${PAR_NUM}")

ExternalProject_Add(
  yaml-cpp
  URL https://github.com/jbeder/yaml-cpp/archive/refs/tags/yaml-cpp-0.7.0.tar.gz
  PREFIX ${CMAKE_CURRENT_BINARY_DIR}/yaml-cpp
  CMAKE_GENERATOR "${CMAKE_GENERATOR}"
  CMAKE_GENERATOR_PLATFORM ${CMAKE_GENERATOR_PLATFORM}
  CMAKE_GENERATOR_TOOLSET ${CMAKE_GENERATOR_TOOLSET}
  CMAKE_ARGS
    -DCMAKE_BUILD_TYPE=MinSizeRel
    -DCMAKE_INSTALL_PREFIX=${CMAKE_INSTALL_PREFIX}
    --toolchain ${CMAKE_TOOLCHAIN_FILE}
  BUILD_COMMAND ${CMAKE_COMMAND} --build . -- -j${PAR_NUM}
  INSTALL_COMMAND ${CMAKE_COMMAND} --install .
)
