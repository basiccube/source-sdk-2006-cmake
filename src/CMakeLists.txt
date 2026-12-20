set(ENGINE_SRC_DIR ${CMAKE_CURRENT_SOURCE_DIR})
set(ENGINE_INCLUDE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/public)
set(ENGINE_UTILS_INCLUDE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/utils/common)

set(ENGINE_MEMOVERRIDE ${ENGINE_INCLUDE_DIR}/tier0/memoverride.cpp)
set(ENGINE_OVERRIDE ${ENGINE_MEMOVERRIDE})

macro(set_game_path ARG_GAMENAME)
	set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${ENGINE_BUILD_PATH}/${ARG_GAMENAME}/bin)
endmacro()

macro(set_server_name ARG_TARGET)
	set_target_properties(${ARG_TARGET} PROPERTIES LIBRARY_OUTPUT_NAME "server")
	set_target_properties(${ARG_TARGET} PROPERTIES RUNTIME_OUTPUT_NAME "server")
endmacro()

macro(set_client_name ARG_TARGET)
	set_target_properties(${ARG_TARGET} PROPERTIES LIBRARY_OUTPUT_NAME "client")
	set_target_properties(${ARG_TARGET} PROPERTIES RUNTIME_OUTPUT_NAME "client")
endmacro()

set(SHARED_DIR ${ENGINE_SRC_DIR}/game_shared)
set(CLIENT_DIR ${ENGINE_SRC_DIR}/cl_dll)
set(SERVER_DIR ${ENGINE_SRC_DIR}/dlls)

include_directories(
	common
	${ENGINE_INCLUDE_DIR}
	${ENGINE_INCLUDE_DIR}/tier0
	${ENGINE_INCLUDE_DIR}/tier1
)
link_directories(lib)

# MSVC compile and link options
add_compile_options(
	/W4
	/GF
	/fp:fast
	/GR
	/Gw
	/TP
	/EHsc
	/Zi
	/Zc:wchar_t
	/Zc:externC-
)

add_compile_definitions(
	_CRT_SECURE_NO_DEPRECATE
	_CRT_NONSTDC_NO_DEPRECATE
	_ALLOW_RUNTIME_LIBRARY_MISMATCH
	_ALLOW_ITERATOR_DEBUG_LEVEL_MISMATCH
	_ALLOW_MSC_VER_MISMATCH
)

add_link_options(
	/NODEFAULTLIB:libc
	/NODEFAULTLIB:libcd
	/DEBUG
)

if (CMAKE_BUILD_TYPE STREQUAL Debug)
	add_compile_options(/Od /Gm /RTC1)
	add_compile_definitions(DEBUG)
	set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreadedDebug")
	add_link_options(/MAP)
else()
	add_compile_options(/O2 /Ob2 /Oi /Ot /Gy)
	add_compile_definitions(NDEBUG)
	set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded")
	add_link_options(/OPT:REF /OPT:ICF)
endif()

# Core Libraries
link_libraries(tier0)

add_subdirectory(tier1)
link_libraries(tier1)

link_libraries(vstdlib)

add_subdirectory(mathlib)

# Main Engine Libraries
add_subdirectory(choreoobjects)
add_subdirectory(materialsystem)

# VGUI
add_subdirectory(vgui2)

# Utilities
if (BUILD_UTILS)
add_subdirectory(utils)
endif()

# Game
add_subdirectory(cl_dll)
add_subdirectory(dlls)