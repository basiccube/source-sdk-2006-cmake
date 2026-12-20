set_game_path(sdksample)

set(SERVER_SDKSAMPLE_DEFINES
	SDK_DLL
	BOTS
)

set(SERVER_SDKSAMPLE_INCLUDES
	sdk
	${SHARED_DIR}/sdk
)

set(SERVER_SDKSAMPLE_BASE_SRC ${SERVER_BASE_SRC})
list(REMOVE_ITEM SERVER_SDKSAMPLE_BASE_SRC
	ai_behavior_passenger.cpp
	ai_eventresponse.cpp
	ai_relationship.cpp
	base_gameinterface.cpp
	basegrenade_concussion.cpp
	basegrenade_contact.cpp
	basegrenade_timed.cpp
	${SHARED_DIR}/gamestats/ep1_gamestats.cpp
	hl2_dll/func_monitor.cpp
	grenadethrown.cpp
	h_cycler.cpp
	monstermaker.cpp
	${ENGINE_INCLUDE_DIR}/registry.cpp
	${SHARED_DIR}/hl2/survival_gamerules.cpp
	vehicle_choreo_generic.cpp
	${SHARED_DIR}/weapon_parse_default.cpp
)

set(SERVER_SDKSAMPLE_SRC
	${SERVER_SDKSAMPLE_BASE_SRC}
	
	${SHARED_DIR}/predicted_viewmodel.cpp
	hl2_dll/WaterLODControl.cpp
	
	# SDK
	${SHARED_DIR}/sdk/sdk_basegrenade_projectile.cpp
	sdk/sdk_bot_temp.cpp
	sdk/sdk_brushentity.cpp
	sdk/sdk_client.cpp
	sdk/sdk_env_message.cpp
	sdk/sdk_env_sparkler.cpp
	sdk/sdk_eventlog.cpp
	${SHARED_DIR}/sdk/sdk_fx_shared.cpp
	sdk/sdk_gameinterface.cpp
	${SHARED_DIR}/sdk/sdk_gamemovement.cpp
	${SHARED_DIR}/sdk/sdk_gamerules.cpp
	sdk/sdk_logicalentity.cpp
	sdk/sdk_modelentity.cpp
	sdk/sdk_player.cpp
	${SHARED_DIR}/sdk/sdk_player_shared.cpp
	${SHARED_DIR}/sdk/sdk_playeranimstate.cpp
	sdk/sdk_playermove.cpp
	sdk/sdk_team.cpp
	${SHARED_DIR}/sdk/sdk_usermessages.cpp
	sdk/sdk_vehicle_jeep.cpp
	${SHARED_DIR}/sdk/sdk_weapon_parse.cpp
	sdk/te_firebullets.cpp
	
	# Weapons
	${SHARED_DIR}/sdk/weapon_basesdkgrenade.cpp
	${SHARED_DIR}/sdk/weapon_grenade.cpp
	${SHARED_DIR}/sdk/weapon_mp5.cpp
	${SHARED_DIR}/sdk/weapon_sdkbase.cpp
	${SHARED_DIR}/sdk/weapon_shotgun.cpp
)

add_library(server_sdksample SHARED ${SERVER_SDKSAMPLE_SRC})

target_compile_definitions(server_sdksample PUBLIC ${SERVER_SDKSAMPLE_DEFINES})
target_include_directories(server_sdksample PUBLIC ${SERVER_SDKSAMPLE_INCLUDES})

set_server_name(server_sdksample)