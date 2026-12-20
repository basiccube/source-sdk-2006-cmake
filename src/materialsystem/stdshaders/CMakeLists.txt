link_libraries(
	d3dx9
	mathlib
	shaderlib
)

set(GAME_SHADER_DX8_SRC
	basevsshader.cpp
	core_dx8.cpp
	lightmappedgeneric_decal.cpp
	lightmappedgeneric_dx8.cpp
	refract_dx80.cpp
	unlitgeneric_dx8.cpp
	vertexlitgeneric_dx8.cpp
	water_dx80.cpp
	water_dx81.cpp
	${ENGINE_INCLUDE_DIR}/vmatrix.cpp
	${ENGINE_OVERRIDE}
)

add_library(game_shader_dx8 SHARED ${GAME_SHADER_DX8_SRC})
target_compile_definitions(game_shader_dx8 PUBLIC STDSHADER_DX8_DLL_EXPORT)

set(GAME_SHADER_DX9_SRC
	basevsshader.cpp
	bloom.cpp
	core_dx9.cpp
	lightmappedgeneric_dx9.cpp
	lightmappedgeneric_dx9_helper.cpp
	lightmappedgeneric_hdr_dx9.cpp
	refract.cpp
	skin_dx9_helper.cpp
	unlitgeneric_dx9.cpp
	unlitgeneric_hdr_dx9.cpp
	vertexlitgeneric_dx9.cpp
	vertexlitgeneric_dx9_helper.cpp
	vertexlitgeneric_hdr_dx9.cpp
	water.cpp
	${ENGINE_INCLUDE_DIR}/bumpvects.cpp
	${ENGINE_INCLUDE_DIR}/vmatrix.cpp
	${ENGINE_OVERRIDE}
)

add_library(game_shader_dx9 SHARED ${GAME_SHADER_DX9_SRC})
target_compile_definitions(game_shader_dx9 PUBLIC STDSHADER_DX9_DLL_EXPORT DX9)
target_link_libraries(game_shader_dx9 d3d9)