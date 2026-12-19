set(VTFDIFF_SRC
	vtfdiff.cpp
	${ENGINE_OVERRIDE}
)

add_executable(vtfdiff ${VTFDIFF_SRC})

target_link_libraries(vtfdiff
	bitmap
	mathlib
	vtf
	tier2
)