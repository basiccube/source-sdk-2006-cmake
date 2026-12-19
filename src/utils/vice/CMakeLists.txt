set(VICE_SRC
	vice.cpp
	${ENGINE_INCLUDE_DIR}/icekey.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_OVERRIDE}
)

add_executable(vice ${VICE_SRC})
target_link_libraries(vice tier2)