/// @description
/// Inicializa todo o estado de uma instância de caixa de diálogo:
/// dimensões da caixa, sprite, texto, posição na GUI, áudio, opções,
/// efeitos, auto-advance, callback de término, eventos nomeados padrão
/// e tags de digitação ([event]/[pause]/[speed]).
/// Depende de: dialog_core.gml (scr_dialog_get_posicao,
/// scr_padrao_para_textos) e dialog_callbacks.gml (dialog_register_event).

#region Profundidade

depth = -9999;

#endregion

if(room == rm_bairro01 || room == rm_bairro02){
	aud_duck_music(.35);
}

#region Caixa de texto

largura_caixa_base = 511;
altura_caixa_base = 96;

ui_scale = 1; //scr_ui_get_scale();

largura_caixa = largura_caixa_base * ui_scale;
altura_caixa = altura_caixa_base * ui_scale;

// Espaçamento interno
borda = 2;

// Espaçamento vertical entre linhas
linha_sep = 18;

// Largura máxima do texto
largura_linha = largura_caixa - borda * 2;

#endregion

#region Sprite da caixa

sprite_caixa[0] = spr_caixa_texto;

sprite_caixa_numero = 0;

var _veloc_sprite = sprite_get_speed(sprite_caixa[0]);

sprite_caixa_velocidade = _veloc_sprite / FPS;

#endregion

#region Texto

pagina = 0;
numero_paginas = 0;

texto[0] = "";

tamanho_texto = [];

caractere[0,0] = "";

caractere_offset_x[0,0] = 0;
caractere_offset_y[0,0] = 0;

caractere_desenhado = 0;

velocidade_texto = 1;

configurado = false;

#endregion

#region Posição GUI

// Posição final da caixa na GUI
caixa_texto_x = 0;
caixa_texto_y = 0;

// Margens
gui_margin_x = 64;
gui_margin_bottom = 24;

scr_dialog_get_posicao();

// Área útil da GUI
gui_width = 0;
gui_height = 0;

#endregion

#region Audio

snd_delay = 4;
snd_contador = snd_delay;

#endregion

#region Opções

opcao[0] = "";

opcao_link_id[0] = -1;

opcao_pos = 0;
opcao_numero = 0;

#endregion

#region Efeitos

ultimo_espaco_livre = 0;

texto_pausa_temporizador = 0;
texto_pausa_tempo = 16;

#endregion

#region Auto Advance

auto_advance[0] = false;
auto_advance_tempo[0] = 0;

auto_advance_timer = 0;

#endregion

#region Callback

dialog_finish_callback = noone;

#endregion

#region Eventos Inline

dialog_evento_numero = 0;

dialog_evento_nome[0] = "";
dialog_evento_callback[0] = noone;

evento_inline_num[0] = 0;

evento_inline_pos[0,0] = 0;
evento_inline_nome[0,0] = "";

evento_inline_executado[0,0] = false;

#endregion

#region Tags

pause_tag_num[0] = 0;
pause_tag_pos[0,0] = 0;
pause_tag_tempo[0,0] = 0;

speed_tag_num[0] = 0;
speed_tag_pos[0,0] = 0;
speed_tag_valor[0,0] = 1;

#endregion

#region Eventos (registro padrão)
// Eventos nomeados usados pela tag [event=nome] dentro dos textos.
// Ver dialog_callbacks.gml para a implementação de dialog_register_event.

dialog_register_event("pulsar", function()
{
	camera_pulse(0.7, 20);
});

dialog_register_event("rapido", function()
{
	velocidade_texto = 4;
});

dialog_register_event("lento", function()
{
	velocidade_texto = 0.5;
});

dialog_register_event("normal", function()
{
	velocidade_texto = 1;
});

dialog_register_event("pausa_curta", function()
{
	texto_pausa_temporizador = 15;
});

dialog_register_event("pausa_media", function()
{
	texto_pausa_temporizador = 30;
});

dialog_register_event("pausa_longa", function()
{
	texto_pausa_temporizador = 60;
});

#endregion

#region Configuração padrão

scr_padrao_para_textos();

#endregion

#region Integração com meu Module_Scene

dialog_register_event("scene_next", function()
{
	scene_next();
});

dialog_register_event("scene_previous", function()
{
	scene_previous();
});

dialog_register_event("scene_restart", function()
{
	scene_restart();
});

dialog_register_event("scene_close", function()
{
	scene_close();
});

#endregion