include_directories(
	.
	${SHARED_DIR}
	${ENGINE_UTILS_INCLUDE_DIR}
)

# Base server code
include(cmake/server_base.cmake)

# Half-Life 2 base server code
include(cmake/server_hl2_base.cmake)

# Half-Life 2
if (BUILD_GAME_HL2)
include(cmake/server_hl2.cmake)
endif()

# Half-Life 2: Episode One
if (BUILD_GAME_EPISODIC)
include(cmake/server_episodic.cmake)
endif()

# Half-Life 2: Deathmatch
if (BUILD_GAME_HL2MP)
include(cmake/server_hl2mp.cmake)
endif()

# SDK Sample
if (BUILD_GAME_SDKSAMPLE)
include(cmake/server_sdksample.cmake)
endif()