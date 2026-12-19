include_directories(${SHARED_DIR})
include_directories(${ENGINE_UTILS_INCLUDE_DIR})

add_library(choreoobjects
	${SHARED_DIR}/choreoactor.cpp
	${SHARED_DIR}/choreochannel.cpp
	${SHARED_DIR}/choreoevent.cpp
	${SHARED_DIR}/choreoscene.cpp
)
