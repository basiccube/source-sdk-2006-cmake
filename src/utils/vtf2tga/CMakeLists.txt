set(VTF2TGA_SRC
	vtf2tga.cpp
	${ENGINE_OVERRIDE}
)

add_executable(vtf2tga ${VTF2TGA_SRC})

target_link_libraries(vtf2tga
	bitmap
	mathlib
	vtf
	tier2
)