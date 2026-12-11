include(FetchContent)
FetchContent_Declare(googletest
  URL https://github.com/google/googletest/archive/refs/tags/v1.15.2.tar.gz
  DOWNLOAD_EXTRACT_TIMESTAMP ON)
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)  # Windows
FetchContent_MakeAvailable(googletest)

add_executable(myproj_tests test_vector_ops.cpp)
# target_link_libraries(myproj_tests PRIVATE myproj::core myproj_options GTest::gtest_main)
# target_link_libraries(myproj_tests PRIVATE myproj::core myproj_options GTest::gtest_main)

include(GoogleTest)
gtest_discover_tests(myproj_tests)
