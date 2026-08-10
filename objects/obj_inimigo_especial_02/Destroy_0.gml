ROOM_ATUAL.remover_inimigos();
STATS.add_morte_inimigo();
if(distance_to_object(obj_player) <= DIST_PADRAO){
	aud_play_sfx(sfx_inimigo_fogo_morte);
	efeito_floating_text(x + irandom_range(-3, 3), y, choose("BUUUM!", "BOOOOOOOM!!!", "BOOOM BOOM!"), COR_POP_AMARELO);
}
scr_nav_agent_destroy(id);