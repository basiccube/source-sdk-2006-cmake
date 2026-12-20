set_game_path(hl2mp)

set(SERVER_HL2MP_DEFINES
	${SERVER_HL2_DEFINES}
	HL2MP
	HL2_EPISODIC
)

set(SERVER_HL2MP_INCLUDES
	${SERVER_HL2_INCLUDES}
	${SHARED_DIR}/hl2mp
	hl2mp_dll
	episodic
)

set(SERVER_HL2MP_BASE_SRC ${SERVER_HL2_SRC})
list(REMOVE_ITEM SERVER_HL2MP_BASE_SRC
	base_gameinterface.cpp
	hl2_dll/hl2_client.cpp
	hl2_dll/npc_alyx.cpp
	hl2_dll/npc_combine.cpp
	hl2_dll/vehicle_cannon.cpp
	hl2_dll/weapon_357.cpp
	hl2_dll/weapon_alyxgun.cpp
	hl2_dll/weapon_ar2.cpp
	hl2_dll/weapon_crossbow.cpp
	hl2_dll/weapon_crowbar.cpp
	hl2_dll/weapon_frag.cpp
	hl2_dll/weapon_physcannon.cpp
	hl2_dll/weapon_pistol.cpp
	hl2_dll/weapon_rpg.cpp
	hl2_dll/weapon_shotgun.cpp
	hl2_dll/weapon_smg1.cpp
	hl2_dll/weapon_stunstick.cpp
	${SHARED_DIR}/weapon_parse_default.cpp
)

set(SERVER_HL2MP_SRC
	${SERVER_HL2MP_BASE_SRC}
	
	${SHARED_DIR}/predicted_viewmodel.cpp
	hl2mp_dll/hl2mp_bot_temp.cpp
	
	# HL2MP
	hl2mp_dll/hl2mp_client.cpp
	hl2mp_dll/hl2mp_cvars.cpp
	hl2mp_dll/hl2mp_gameinterface.cpp
	${SHARED_DIR}/hl2mp/hl2mp_gamerules.cpp
	hl2mp_dll/hl2mp_player.cpp
	${SHARED_DIR}/hl2mp/hl2mp_player_shared.cpp
	${SHARED_DIR}/hl2mp/hl2mp_weapon_parse.cpp
	hl2mp_dll/te_hl2mp_shotgun_shot.cpp
	
	# Weapons
	hl2mp_dll/grenade_satchel.cpp
	hl2mp_dll/grenade_tripmine.cpp
	${SHARED_DIR}/hl2mp/weapon_357.cpp
	${SHARED_DIR}/hl2mp/weapon_ar2.cpp
	${SHARED_DIR}/hl2mp/weapon_crossbow.cpp
	${SHARED_DIR}/hl2mp/weapon_crowbar.cpp
	${SHARED_DIR}/hl2mp/weapon_frag.cpp
	${SHARED_DIR}/hl2mp/weapon_hl2mpbase.cpp
	${SHARED_DIR}/hl2mp/weapon_hl2mpbase_machinegun.cpp
	${SHARED_DIR}/hl2mp/weapon_hl2mpbasebasebludgeon.cpp
	${SHARED_DIR}/hl2mp/weapon_hl2mpbasehlmpcombatweapon.cpp
	${SHARED_DIR}/hl2mp/weapon_physcannon.cpp
	${SHARED_DIR}/hl2mp/weapon_pistol.cpp
	${SHARED_DIR}/hl2mp/weapon_rpg.cpp
	${SHARED_DIR}/hl2mp/weapon_shotgun.cpp
	${SHARED_DIR}/hl2mp/weapon_slam.cpp
	${SHARED_DIR}/hl2mp/weapon_smg1.cpp
	${SHARED_DIR}/hl2mp/weapon_stunstick.cpp
	
	# Episodic
	hl2_dll/npc_alyx_episodic.cpp
	hl2_dll/npc_combine_episodic.cpp
	episodic/ai_behavior_passenger_companion.cpp
	episodic/ai_behavior_passenger_zombie.cpp
	episodic/grenade_hopwire.cpp
	episodic/prop_coreball.cpp
	episodic/prop_stickybomb.cpp
	episodic/vehicle_jeep_episodic.cpp
)

add_library(server_hl2mp SHARED ${SERVER_HL2MP_SRC})

target_compile_definitions(server_hl2mp PUBLIC ${SERVER_HL2MP_DEFINES})
target_include_directories(server_hl2mp PUBLIC ${SERVER_HL2MP_INCLUDES})

set_server_name(server_hl2mp)