crt_gui_begin();

draw_set_font(fnt_popup);

draw_set_halign(fa_center);

draw_set_valign(fa_middle);

var xx = popup_x;

if(xx < 0){
    xx = display_get_gui_width() * .5;
}

var yy = popup_y + offset_y;

//Sombra
draw_set_alpha(alpha*.5);

draw_set_color(c_black);

draw_text_transformed(

    xx+2,
    yy+2,

    texto,

    scale,
    scale,

    0

);

//Texto
draw_set_alpha(alpha);

draw_set_color(cor);

draw_text_transformed(

    xx,
    yy,

    texto,

    scale,
    scale,

    0

);

//Reset
draw_set_alpha(1);

draw_set_color(c_white);

draw_set_font(-1);

draw_set_halign(fa_left);

draw_set_valign(fa_top);

crt_gui_end();