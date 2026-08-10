#region MACROS

//Pegando o FPS do jogo
#macro FPS game_get_speed(gamespeed_fps)

//Se o modo DEBUG está ativado
#macro DEBUG_MODE true

//Distância para acontecer as coisas
#macro DIST_PADRAO 300

//banco
#macro STATS global.game_db.estatisticas
#macro TUTORIAL global.game_db.tutorial
#macro ROOM_ATUAL global.game_db.room_atual

#macro COR_TEXTO make_colour_rgb(232, 228, 232)
#macro COR_TEXTO_DESTAQUE make_colour_rgb(201, 182, 216)

#macro COR_POP_VERDE make_colour_rgb(169, 229, 139)
#macro COR_POP_VERMELHO make_colour_rgb(240, 111, 124)
// Não é mais amarelo, agora é branco
#macro COR_POP_AMARELO make_colour_rgb(242, 238, 229)
#macro COR_POP_SOMBRA make_colour_rgb(40, 27, 37)

#endregion