/// @description Insert description here
// You can write your code in this editor

tempo_prosseguir_delay = FPS * 2;
tempo_prosseguir = tempo_prosseguir_delay;
prosseguir = false;

criou_texto = false;
criar_texto_delay = FPS;
criar_texto = criar_texto_delay;

scr_display_init(PLATFORM.WINDOWS);
scr_input_init();
scr_audio_init();

//Transições
scr_transition_setup();

//Iniciando tudo
scr_navigator_init();

//Profundidade
scr_depth_init();

//PLantas
scr_foliage_init();
scr_foliage_set_wind(2,0.12,-1);

scr_game_db_init();


global.existe_transicao = false;
global.existe_dialogo = false;
global.existe_player = false;

global.tela_cheia = false;

