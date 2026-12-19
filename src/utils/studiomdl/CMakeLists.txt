add_compile_definitions(PROTECTED_THINGS_DISABLE)

include_directories(${ENGINE_SRC_DIR}/utils/nvtristriplib)

set(STUDIOMDL_SRC
	collisionmodel.cpp
	hardwarematrixstate.cpp
	hardwarevertexcache.cpp
	matsys.cpp
	mrmsupport.cpp
	objsupport.cpp
	optimize.cpp
	perfstats.cpp
	simplify.cpp
	studiomdl.cpp
	unifylods.cpp
	v1support.cpp
	write.cpp
	${ENGINE_INCLUDE_DIR}/bone_setup.cpp
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_INCLUDE_DIR}/studio.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/mstristrip.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/physdll.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scriplib.cpp
	${ENGINE_OVERRIDE}
)

add_executable(studiomdl ${STUDIOMDL_SRC})

target_link_libraries(studiomdl
	mathlib
	nvtristrip
	tier2
)