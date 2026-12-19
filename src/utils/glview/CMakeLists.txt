add_compile_definitions(PROTECTED_THINGS_DISABLE)

set(GLVIEW_SRC
	glview.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/physdll.cpp
	${ENGINE_OVERRIDE}
)

add_executable(glview ${GLVIEW_SRC})

target_link_libraries(glview
	opengl32
	glu32
	winmm
	mathlib
	tier2
)

set_exe_entry(glview)