set(HEIGHT2NORMAL_SRC
	height2normal.cpp
)

add_executable(height2normal ${HEIGHT2NORMAL_SRC})

target_link_libraries(height2normal
	bitmap
	mathlib
	tier2
)