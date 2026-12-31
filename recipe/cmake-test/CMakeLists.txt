cmake_minimum_required(VERSION 3.15)
project(capstone-test LANGUAGES NONE)

find_package(capstone CONFIG REQUIRED)
if(NOT TARGET capstone::capstone_shared)
    message(FATAL_ERROR "capstone::capstone_shared is missing")
endif()
