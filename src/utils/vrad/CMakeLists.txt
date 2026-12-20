add_compile_definitions(
	VRAD
	XBOX_DISABLED
	PROTECTED_THINGS_DISABLE
)

include_directories(${ENGINE_SRC_DIR}/utils/vmpi)

set(VRAD_SRC
	disp_vrad.cpp
	imagepacker.cpp
	incremental.cpp
	leaf_ambient_lighting.cpp
	lightmap.cpp
	macro_texture.cpp
	mpivrad.cpp
	radial.cpp
	samplehash.cpp
	trace.cpp
	vismat.cpp
	vrad.cpp
	vrad_dispcoll.cpp
	vraddetailprops.cpp
	vraddisps.cpp
	vraddll.cpp
	vradstaticprops.cpp

	# Common Files
	${ENGINE_INCLUDE_DIR}/anorms.cpp
	${ENGINE_INCLUDE_DIR}/bsptreedata.cpp
	${ENGINE_INCLUDE_DIR}/builddisp.cpp
	${ENGINE_INCLUDE_DIR}/bumpvects.cpp
	${ENGINE_INCLUDE_DIR}/chunkfile.cpp
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	${ENGINE_INCLUDE_DIR}/disp_common.cpp
	${ENGINE_INCLUDE_DIR}/disp_powerinfo.cpp
	${ENGINE_INCLUDE_DIR}/dispcoll_common.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/loadcmdline.cpp
	${ENGINE_INCLUDE_DIR}/lumpfiles.cpp
	${ENGINE_INCLUDE_DIR}/scratchpad3d.cpp
	${ENGINE_INCLUDE_DIR}/scratchpadutils.cpp
	${ENGINE_INCLUDE_DIR}/vmatrix.cpp
	${ENGINE_INCLUDE_DIR}/zip_utils.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/bsplib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/map_shared.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/mpi_stats.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/mysqldatabase.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/pacifier.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/physdll.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/polylib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scriplib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/threads.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/tools_minidump.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/utilmatlib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/vmpi_tools_shared.cpp
	${ENGINE_OVERRIDE}
)

add_library(vrad_dll SHARED ${VRAD_SRC})

target_link_libraries(vrad_dll
	bitmap
	mathlib
	raytrace
	vmpi
	vtf
	tier2
	ws2_32
)