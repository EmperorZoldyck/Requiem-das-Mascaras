//var hud = desenha_hud_inertia()
/*
draw_text(150, 20, "Quantidade inimigos: "+string(ROOM_ATUAL.qtd_inimigos));
draw_text(150, 30, "Mask ira: "+string(STATS.qtd_ira));
draw_text(150, 40, "Mask mise: "+string(STATS.qtd_misericordia));
draw_text(150, 50, "Mask obse: "+string(STATS.qtd_obsessao));
draw_text(150, 60, "Mask vingan: "+string(STATS.qtd_vinganca));
draw_text(150, 70, "Completa? "+string(ROOM_ATUAL.terminou));
*/

//crt_gui_begin();

//crt_gui_end();

/*
draw_text(
    200,
    20,
    "Dash: " + string(dash) + "/" + string(dash_max)
);


draw_text(
    20,
    40,
    crtpkg_get_preset_name()
);

 draw_text(20, 60, chrono_global_format(id_match_timer));

/*
var pos = desenha_hud(32,32);

desenha_hp_delay(
	//32 + hud.x_hud,
	//32 + hud.y_hud,
	
	pos.pos_x,
	pos.pos_y,

	250,
	16,

	vida,
	vida_max,

	spr_bar_back,
	spr_bar_delay,
	spr_bar_fill,

	c_white,
	c_white

);