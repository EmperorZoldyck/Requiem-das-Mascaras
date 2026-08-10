/// @description Insert description here
// You can write your code in this editor

aud_play_sfx(sfx_golpe_player);

depth = -999;

// Listas necessárias
colisao_inimigos = ds_list_create();
lista_inimigos = ds_list_create();

// Valores padrões
mascara_p = PERSONALIDADE.NENHUMA;
dano = irandom_range(5,8);
forca_empurrao = 10;
misericordia = false;
vinganca = false;
obsessao = false;
ultimo_alvo = noone;
dono = obj_player;
offx = 0;
offy = 0;

configurou = false;