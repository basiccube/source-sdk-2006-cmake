include_directories(${ENGINE_INCLUDE_DIR}/mathlib)

set(MATHLIB_SRC
	halton.cpp
	lightdesc.cpp
	mathlib_base.cpp
	powsse.cpp
	sseconst.cpp
)

add_library(mathlib ${MATHLIB_SRC})