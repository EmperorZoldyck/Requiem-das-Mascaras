if gerador == noone exit;

if !instance_exists(gerador) exit;

gerador.pode_gerar = true;

if(distance_to_object(obj_player) <= DIST_PADRAO){
	efeito_floating_text(x + irandom_range(-3, 3), y, choose("BUUUM!", "BOOOOOOOM!!!", "BOOOM BOOM!"), COR_POP_AMARELO);
	aud_play_sfx(sfx_bomba_explodindo);
}