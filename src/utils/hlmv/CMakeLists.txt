add_compile_definitions(PROTECTED_THINGS_DISABLE)

set(HLMV_SRC
	attachments_window.cpp
	controlpanel.cpp
	debugdrawmodel.cpp
	fileassociation.cpp
	matsyswin.cpp
	mdlviewer.cpp
	mxlineedit2.cpp
	pakviewer.cpp
	physmesh.cpp
	studio_flex.cpp
	studio_render.cpp
	studio_utils.cpp
	sys_win.cpp
	viewersettings.cpp
	hlmv.rc
	${ENGINE_INCLUDE_DIR}/bone_setup.cpp
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_INCLUDE_DIR}/studio.cpp
	${ENGINE_OVERRIDE}
)

add_executable(hlmv ${HLMV_SRC})

target_link_libraries(hlmv
	appframework
	comctl32
	mathlib
	mxtoolkit
	winmm
)