include_directories(
	.
	game_controls
	${SHARED_DIR}
)

# Base client code
include(cmake/client_base.cmake)

# Half-Life 2 base client code
include(cmake/client_hl2_base.cmake)

# Half-Life 2
if (BUILD_GAME_HL2)
include(cmake/client_hl2.cmake)
endif()

# Half-Life 2: Episode One
if (BUILD_GAME_EPISODIC)
include(cmake/client_episodic.cmake)
endif()

# Half-Life 2: Deathmatch
if (BUILD_GAME_HL2MP)
include(cmake/client_hl2mp.cmake)
endif()

# SDK Sample
if (BUILD_GAME_SDKSAMPLE)
include(cmake/client_sdksample.cmake)
endif()