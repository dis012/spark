cmake_minimum_required(VERSION 3.25)
project(spark
        VERSION 0.1.0
        LANGUAGES CXX CUDA
)

if(NOT DEFINED CMAKE_CUDA_ARCHITECTURES)
  set(CMAKE_CUDA_ARCHITECTURES native)
endif()

option(SPARK_BUILD_TESTS      "Build tests"      ${PROJECT_IS_TOP_LEVEL})
option(SPARK_BUILD_APPS       "Build apps"       ${PROJECT_IS_TOP_LEVEL})

list(APPEND CMAKE_MODULE_PATH "${PROJECT_SOURCE_DIR}/cmake")
include(SparkOptions)

find_package(CUDAToolkit REQUIRED)

add_subdirectory(src)

if(SPARK_BUILD_APPS)
  add_subdirectory(apps)
endif()

if(SPARK_BUILD_TESTS)
  enable_testing()
  # add_subdirectory(tests)
endif()

