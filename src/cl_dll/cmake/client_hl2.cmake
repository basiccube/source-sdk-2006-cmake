set_game_path(hl2)

add_library(client_hl2 SHARED ${CLIENT_HL2_SRC})

target_compile_definitions(client_hl2 PUBLIC ${CLIENT_HL2_DEFINES})
target_include_directories(client_hl2 PUBLIC ${CLIENT_HL2_INCLUDES})

set_client_name(client_hl2)
