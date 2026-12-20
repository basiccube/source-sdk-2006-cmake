cmake_minimum_required(VERSION 3.15)

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED True)

if(NOT CMAKE_BUILD_TYPE)
	message(STATUS "No build type specified, defaulting to Debug")
	set(CMAKE_BUILD_TYPE Debug CACHE STRING "Build type: Debug or Release" FORCE)
endif()

macro(set_exe_entry ARG_TARGET)
	target_link_options(${ARG_TARGET} PUBLIC /ENTRY:WinMainCRTStartup /SUBSYSTEM:WINDOWS)
endmacro()

project(source C CXX)

set(ENGINE_BUILD_PATH ${CMAKE_BINARY_DIR}/bld)
set(ENGINE_BIN_PATH ${ENGINE_BUILD_PATH}/bin)

option(BUILD_SHADERS "Build game shader dlls" OFF)
option(BUILD_UTILS "Build utilities" OFF)

option(BUILD_GAME_HL2 "Build hl2" OFF)
option(BUILD_GAME_EPISODIC "Build episodic" OFF)
option(BUILD_GAME_HL2MP "Build hl2mp" OFF)
option(BUILD_GAME_SDKSAMPLE "Build sdksample" OFF)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${ENGINE_BIN_PATH})
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${ENGINE_BIN_PATH})
set(CMAKE_SHARED_LIBRARY_PREFIX "")
set(CMAKE_SHARED_MODULE_PREFIX "")
set(CMAKE_STATIC_LIBRARY_PREFIX "")
set(VS_DEBUGGER_WORKING_DIRECTORY ${ENGINE_BUILD_PATH})

include_directories(src)
add_subdirectory(src)