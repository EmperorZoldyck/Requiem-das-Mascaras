/// @description Insert description here
// You can write your code in this editor

//Celulas é cada quadrado
//Tamanho
cel_t = 32;
//Largura
cel_l = 32;


//Celulas na vertical, tem que ser número inteiro
cel_v = room_height div cel_t;
//Celulas na horizontal
cel_h = room_width div cel_l;

//Criando a grid
grid = mp_grid_create(0, 0, cel_h, cel_v, cel_l, cel_t);
//Quais são os obstáculos
//False = se for caixa. True = se for pixel perfect, porém mais lento
mp_grid_add_instances(grid, obj_colisao, false);