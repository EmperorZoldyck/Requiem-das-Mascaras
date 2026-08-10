crt_gui_begin();

if(!instance_exists(obj_dialogue_box) && !instance_exists(obj_popup)){
	circle_progress_draw(
	    80,
	    68,
	    progress.hp
	);

	scr_gui_dash(140, 60);
}

draw_set_font(fnt_texto);
if(ROOM_ATUAL.qtd_inimigos > 0){
	var _x = 80;
	var _y = 140;
	var _espaco = 10;
	draw_sprite(spr_hud_sentenca, 0, _x, _y);
	var _cor = make_colour_rgb(226, 211, 154);
	draw_text_color(_x + (sprite_get_width(spr_hud_sentenca)/2) + _espaco, _y, string(ROOM_ATUAL.qtd_inimigos), _cor, _cor, _cor, _cor, 1);
}
draw_set_font(-1);

crt_gui_end();