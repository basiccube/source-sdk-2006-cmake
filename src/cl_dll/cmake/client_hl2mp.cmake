set_game_path(hl2mp)

set(CLIENT_HL2MP_DEFINES
	HL2MP
	HL2_EPISODIC
	${CLIENT_HL2_DEFINES}
)

set(CLIENT_HL2MP_INCLUDES
	hl2mp
	hl2mp/ui
	${SHARED_DIR}/hl2mp
	${CLIENT_HL2_INCLUDES}
)

set(CLIENT_HL2MP_BASE_SRC ${CLIENT_HL2_SRC})
list(REMOVE_ITEM CLIENT_HL2MP_BASE_SRC
	death.cpp
	hud_chat.cpp
	${SHARED_DIR}/weapon_parse_default.cpp
	hl2_hud/c_extinguisher.cpp
	hl2_hud/c_weapon_physcannon.cpp
	hl2_hud/c_weapon_stunstick.cpp
	hl2_hud/clientmode_hlnormal.cpp
	hl2_hud/hud_autoaim.cpp
	hl2_hud/hud_hdrdemo.cpp
)

set(CLIENT_HL2MP_SRC
	${CLIENT_HL2MP_BASE_SRC}
	
	hud_voicestatus.cpp
	${ENGINE_SRC_DIR}/tier1/keyvalues.cpp
	${SHARED_DIR}/predicted_viewmodel.cpp
	
	# HL2MP
	hl2mp/c_te_hl2mp_shotgun_shot.cpp
	hl2mp/c_hl2mp_player.cpp
	hl2mp/clientmode_hl2mpnormal.cpp
	${SHARED_DIR}/hl2mp/hl2mp_gamerules.cpp
	${SHARED_DIR}/hl2mp/hl2mp_player_shared.cpp
	${SHARED_DIR}/hl2mp/hl2mp_weapon_parse.cpp
	
	# Weapons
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
	
	# UI
	hl2mp/ui/backgroundpanel.cpp
	hl2mp/hl2mp_hud_chat.cpp
	hl2mp/hl2mp_hud_target_id.cpp
	hl2mp/hl2mp_hud_team.cpp
	hl2mp/ui/hl2mpclientscoreboard.cpp
	hl2mp/ui/hl2mptextwindow.cpp
	hl2mp/hud_deathnotice.cpp
	
	# Episodic
	episodic/c_prop_coreball.cpp
	episodic/c_weapon_hopwire.cpp
	episodic/episodic_screenspaceeffects.cpp
)

add_library(client_hl2mp SHARED ${CLIENT_HL2MP_SRC})

target_compile_definitions(client_hl2mp PUBLIC ${CLIENT_HL2MP_DEFINES})
target_include_directories(client_hl2mp PUBLIC ${CLIENT_HL2MP_INCLUDES})

set_client_name(client_hl2mp)
