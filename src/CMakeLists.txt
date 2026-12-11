add_library(spark
  device/Device.cu
  device/FreePtr.cpp
)
add_library(spark::spark ALIAS spark)

# Consumers include as "device/Device.h".
target_include_directories(spark PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})

target_compile_features(spark PUBLIC cxx_std_20 cuda_std_20)

target_link_libraries(spark
  PRIVATE spark_options
)
