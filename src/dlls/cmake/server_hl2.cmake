set_game_path(hl2)

add_library(server_hl2 SHARED ${SERVER_HL2_SRC})

target_compile_definitions(server_hl2 PUBLIC ${SERVER_HL2_DEFINES})
target_include_directories(server_hl2 PUBLIC ${SERVER_HL2_INCLUDES})

set_server_name(server_hl2)