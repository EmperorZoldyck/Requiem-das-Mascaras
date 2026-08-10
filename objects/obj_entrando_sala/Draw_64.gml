/// @description Insert description here
// You can write your code in this editor
//Desenhando o retângulo de acordo com o valor do alpha
draw_set_alpha(alpha);

//Deixando o retangulo preto
draw_set_color(c_black);

//Pegando informações da gui
var x2 = display_get_gui_width();
var y2 = display_get_gui_height();

//Desenhando um retângulo preto na tela
draw_rectangle(0,0,x2, y2, false);

//Resetando
draw_set_color(c_white);
draw_set_alpha(1);