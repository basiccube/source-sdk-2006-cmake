set(TGADIFF_SRC
	tgadiff.cpp
	${ENGINE_OVERRIDE}
)

add_executable(tgadiff ${TGADIFF_SRC})

target_link_libraries(tgadiff
	bitmap
	mathlib
	tier2
)