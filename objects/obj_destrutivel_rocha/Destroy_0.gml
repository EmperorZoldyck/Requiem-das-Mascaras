efeito_floating_text(x + irandom_range(-3, 3), y, choose("CRECK!", "CRACK!!", "BOOOOM"), COR_POP_AMARELO);
scr_nav_grid_mark_dirty();

if(distance_to_object(obj_player) <= DIST_PADRAO){
	aud_play_sfx(sfx_pedregulho_explodindo);
}