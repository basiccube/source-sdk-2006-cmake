set(DEMOINFO_SRC
	demoinfo.cpp
	tooldemofile.cpp
	${ENGINE_SRC_DIR}/tier1/characterset.cpp
	${ENGINE_SRC_DIR}/tier1/interface.cpp
	${ENGINE_SRC_DIR}/tier1/keyvalues.cpp
	${ENGINE_SRC_DIR}/tier1/utlbuffer.cpp
	${ENGINE_SRC_DIR}/tier1/utlsymbol.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
)

add_executable(demoinfo ${DEMOINFO_SRC})
target_link_libraries(demoinfo tier2)