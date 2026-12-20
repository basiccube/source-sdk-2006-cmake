set_game_path(sdksample)

set(CLIENT_SDKSAMPLE_DEFINES
	SDK_DLL
)

set(CLIENT_SDKSAMPLE_INCLUDES
	sdk
	sdk/vgui
	${SHARED_DIR}/sdk
)

set(CLIENT_SDKSAMPLE_BASE_SRC ${CLIENT_BASE_SRC})
list(REMOVE_ITEM CLIENT_SDKSAMPLE_BASE_SRC
	hl2_hud/c_func_monitor.cpp
	hud_chat.cpp
	${SHARED_DIR}/weapon_parse_default.cpp
)

set(CLIENT_SDKSAMPLE_SRC
	${CLIENT_SDKSAMPLE_BASE_SRC}
	hl2_hud/c_strider.cpp
	hl2_hud/c_waterbullet.cpp
	hud_voicestatus.cpp
	${SHARED_DIR}/predicted_viewmodel.cpp
	
	# SDK
	sdk/c_sdk_env_sparkler.cpp
	sdk/c_sdk_player.cpp
	sdk/c_sdk_team.cpp
	sdk/c_te_firebullets.cpp
	sdk/clientmode_sdk.cpp
	${SHARED_DIR}/sdk/sdk_basegrenade_projectile.cpp
	sdk/sdk_fx_impacts.cpp
	${SHARED_DIR}/sdk/sdk_fx_shared.cpp
	sdk/sdk_fx_weaponfx.cpp
	${SHARED_DIR}/sdk/sdk_gamemovement.cpp
	${SHARED_DIR}/sdk/sdk_gamerules.cpp
	sdk/sdk_hud_ammo.cpp
	sdk/sdk_hud_chat.cpp
	sdk/sdk_hud_health.cpp
	sdk/sdk_hud_message.cpp
	sdk/sdk_hud_weaponselection.cpp
	sdk/sdk_in_main.cpp
	${SHARED_DIR}/sdk/sdk_player_shared.cpp
	${SHARED_DIR}/sdk/sdk_playeranimstate.cpp
	sdk/sdk_prediction.cpp
	${SHARED_DIR}/sdk/sdk_usermessages.cpp
	${SHARED_DIR}/sdk/sdk_weapon_parse.cpp
	sdk/vgui/sdkviewport.cpp
	sdk/vgui/vgui_rootpanel_sdk.cpp
	
	# Weapons
	${SHARED_DIR}/sdk/weapon_basesdkgrenade.cpp
	${SHARED_DIR}/sdk/weapon_grenade.cpp
	${SHARED_DIR}/sdk/weapon_mp5.cpp
	${SHARED_DIR}/sdk/weapon_sdkbase.cpp
	${SHARED_DIR}/sdk/weapon_shotgun.cpp
	
	# game_controls
	game_controls/buymenu.cpp
	game_controls/buysubmenu.cpp
	game_controls/classmenu.cpp
)

add_library(client_sdksample SHARED ${CLIENT_SDKSAMPLE_SRC})

target_compile_definitions(client_sdksample PUBLIC ${CLIENT_SDKSAMPLE_DEFINES})
target_include_directories(client_sdksample PUBLIC ${CLIENT_SDKSAMPLE_INCLUDES})

set_client_name(client_sdksample)
