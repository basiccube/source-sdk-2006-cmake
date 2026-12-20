include_directories(.)

if (BUILD_SHADERS)
add_subdirectory(shaderlib)
add_subdirectory(stdshaders)
endif()