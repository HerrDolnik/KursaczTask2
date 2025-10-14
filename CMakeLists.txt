cmake_minimum_required(VERSION 3.10)
project(KursaczTask2)

set(CMAKE_CXX_STANDARD 17)

include_directories(include)
add_library(calc STATIC calculator.cpp)
add_executable(app main.cpp)

target_link_libraries(app calc)
