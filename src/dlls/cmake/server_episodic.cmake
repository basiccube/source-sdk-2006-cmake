set_game_path(episodic)

set(SERVER_EPISODIC_DEFINES
	${SERVER_HL2_DEFINES}
	HL2_EPISODIC
)

set(SERVER_EPISODIC_INCLUDES
	${SERVER_HL2_INCLUDES}
	episodic
)

set(SERVER_EPISODIC_BASE_SRC ${SERVER_HL2_SRC})
list(REMOVE_ITEM SERVER_EPISODIC_BASE_SRC
	hl2_dll/npc_alyx.cpp
	hl2_dll/npc_combine.cpp
	hl2_dll/npc_vortigaunt.cpp
)

set(SERVER_EPISODIC_SRC
	${SERVER_EPISODIC_BASE_SRC}
	hl2_dll/npc_alyx_episodic.cpp
	hl2_dll/npc_combine_episodic.cpp
	hl2_dll/npc_vortigaunt_episodic.cpp
	hl2_dll/npc_zombine.cpp
	
	# Episodic
	episodic/ai_behavior_passenger_companion.cpp
	episodic/ai_behavior_passenger_zombie.cpp
	episodic/grenade_hopwire.cpp
	episodic/prop_coreball.cpp
	episodic/prop_stickybomb.cpp
	episodic/vehicle_jeep_episodic.cpp
	episodic/weapon_hopwire.cpp
	episodic/weapon_oldmanharpoon.cpp
)

add_library(server_episodic SHARED ${SERVER_EPISODIC_SRC})

target_compile_definitions(server_episodic PUBLIC ${SERVER_EPISODIC_DEFINES})
target_include_directories(server_episodic PUBLIC ${SERVER_EPISODIC_INCLUDES})

set_server_name(server_episodic)