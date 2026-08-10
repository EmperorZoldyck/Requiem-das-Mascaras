var _qtd = irandom_range(15, 25);

particle_burst(PARTICLE.EXP_INIMIGO_ESPECIAL, x, y, _qtd);

ROOM_ATUAL.remover_inimigos();
STATS.add_morte_inimigo();

if(distance_to_object(obj_player) <= DIST_PADRAO){
	aud_play_sfx(sfx_hit_inimigo_madeira);
	efeito_floating_text(x + irandom_range(-3, 3), y, choose("AARGH", "ORH!!", "UURGH!"), COR_POP_AMARELO);
}