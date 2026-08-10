crt_gui_begin();

draw_sprite(spr_menu, 0, 0, 0);

draw_set_halign(fa_left);
draw_set_valign(fa_middle);

scr_menu_draw();

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_font(-1);

crt_gui_end();