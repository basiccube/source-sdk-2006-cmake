add_compile_definitions(serverplugin_emptyONLY)

set(SERVERPLUGIN_SAMPLE_SRC
	serverplugin_bot.cpp
	serverplugin_convar.cpp
	serverplugin_empty.cpp
	${ENGINE_OVERRIDE}
)

add_library(serverplugin_sample SHARED ${SERVERPLUGIN_SAMPLE_SRC})

target_link_libraries(serverplugin_sample mathlib)