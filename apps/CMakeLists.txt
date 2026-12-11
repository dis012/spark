add_executable(spark_app main.cpp)

target_link_libraries(spark_app PRIVATE spark::spark spark_options)
