add_library(spark_options INTERFACE)

target_compile_features(spark_options INTERFACE cxx_std_20 cuda_std_20)

set(_gnu_like "$<CXX_COMPILER_ID:GNU,Clang>")

target_compile_options(spark_options INTERFACE
  # Host C++ warnings
  $<$<AND:$<COMPILE_LANGUAGE:CXX>,${_gnu_like}>:-Wall -Wextra -Wpedantic>
  $<$<AND:$<COMPILE_LANGUAGE:CXX>,$<CXX_COMPILER_ID:MSVC>>:/W4>

  # nvcc options
  $<$<COMPILE_LANGUAGE:CUDA>:--expt-relaxed-constexpr --extended-lambda>
  $<$<AND:$<COMPILE_LANGUAGE:CUDA>,${_gnu_like}>:-Xcompiler=-Wall,-Wextra>

  # Compile multiple architectures in parallel inside nvcc
  $<$<COMPILE_LANGUAGE:CUDA>:--threads=0>

  # Device debug info: -G (full, slow) or -lineinfo (cheap, good for profilers)
  $<$<AND:$<COMPILE_LANGUAGE:CUDA>,$<BOOL:${MYPROJ_DEVICE_DEBUG}>>:-G>
  $<$<AND:$<COMPILE_LANGUAGE:CUDA>,$<NOT:$<BOOL:${MYPROJ_DEVICE_DEBUG}>>>:-lineinfo>
)
