set_game_path(episodic)

set(CLIENT_EPISODIC_SRC
	${CLIENT_HL2_SRC}
	episodic/c_prop_coreball.cpp
	episodic/c_weapon_hopwire.cpp
	episodic/episodic_screenspaceeffects.cpp
)

add_library(client_episodic SHARED ${CLIENT_EPISODIC_SRC})

target_compile_definitions(client_episodic PUBLIC ${CLIENT_HL2_DEFINES})
target_include_directories(client_episodic PUBLIC ${CLIENT_HL2_INCLUDES})

set_client_name(client_episodic)
