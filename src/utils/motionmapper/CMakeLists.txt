add_compile_definitions(PROTECTED_THINGS_DISABLE)

set(MOTIONMAPPER_SRC
	motionmapper.cpp
	${ENGINE_SRC_DIR}/tier1/characterset.cpp
	${ENGINE_SRC_DIR}/tier1/interface.cpp
	${ENGINE_SRC_DIR}/tier1/keyvalues.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scriplib.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
)

add_executable(motionmapper ${MOTIONMAPPER_SRC})

target_link_libraries(motionmapper
	mathlib
	tier2
)