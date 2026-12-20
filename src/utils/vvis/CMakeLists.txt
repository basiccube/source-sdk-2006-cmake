add_compile_definitions(PROTECTED_THINGS_DISABLE)
include_directories(${ENGINE_SRC_DIR}/utils/vmpi)

set(VVIS_SRC
	flow.cpp
	mpivis.cpp
	vvis.cpp
	waterdist.cpp

	# Common Files
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/loadcmdline.cpp
	${ENGINE_INCLUDE_DIR}/lumpfiles.cpp
	${ENGINE_INCLUDE_DIR}/scratchpad3d.cpp
	${ENGINE_INCLUDE_DIR}/zip_utils.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/bsplib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/mpi_stats.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/mysqldatabase.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/pacifier.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scratchpad_helpers.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scriplib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/threads.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/tools_minidump.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/vmpi_tools_shared.cpp
)

add_library(vvis_dll SHARED ${VVIS_SRC})

target_link_libraries(vvis_dll
	mathlib
	vmpi
	tier2
	ws2_32
)