add_compile_definitions(
	MACRO_MATHLIB
	PROTECTED_THINGS_DISABLE
)

set(VBSP_SRC
	brushbsp.cpp
	csg.cpp
	cubemap.cpp
	detail.cpp
	detailobjects.cpp
	disp_ivp.cpp
	disp_vbsp.cpp
	faces.cpp
	glfile.cpp
	ivp.cpp
	leakfile.cpp
	map.cpp
	materialpatch.cpp
	materialsub.cpp
	nodraw.cpp
	normals.cpp
	overlay.cpp
	portals.cpp
	prtfile.cpp
	staticprop.cpp
	textures.cpp
	tree.cpp
	vbsp.cpp
	writebsp.cpp
	
	# Common Files
	${ENGINE_INCLUDE_DIR}/builddisp.cpp
	${ENGINE_INCLUDE_DIR}/chunkfile.cpp
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	${ENGINE_INCLUDE_DIR}/disp_common.cpp
	${ENGINE_INCLUDE_DIR}/disp_powerinfo.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_INCLUDE_DIR}/loadcmdline.cpp
	${ENGINE_INCLUDE_DIR}/lumpfiles.cpp
	${ENGINE_INCLUDE_DIR}/scratchpad3d.cpp
	${ENGINE_INCLUDE_DIR}/vmatrix.cpp
	${ENGINE_INCLUDE_DIR}/zip_utils.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/bsplib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/map_shared.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/mstristrip.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/pacifier.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/physdll.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/polylib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scratchpad_helpers.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scriplib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/threads.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/tools_minidump.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/utilmatlib.cpp
	${ENGINE_OVERRIDE}
)

add_executable(vbsp ${VBSP_SRC})

target_link_libraries(vbsp
	bitmap
	mathlib
	vtf
	tier2
)