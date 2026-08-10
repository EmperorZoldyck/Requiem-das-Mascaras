cursor_set_interaction(CURSOR_CONTEXT.INFO);

ROOM_ATUAL.add_inimigos();

alcance = 195;

delay_base_visivel = FPS * 8;
delay_base_escondido = FPS * 3;
delay_base_tiro = choose(FPS * 2, FPS * 4);
delay_tiro = delay_base_tiro;
delay_estado = delay_base_escondido;

enterrado = true;
queimado = false;
atirou = false;

inimigo_escondido = function(){
	
	delay_estado --;
	
	if(delay_estado <= 0){
		delay_estado = delay_base_visivel;
		scr_trocar_sprite(spr_inimigo_especial_atirador_subindo);
		estado = inimigo_aparecendo;
	}
	
}

inimigo_aparecendo = function(){
	if(scr_fim_animacao()){
		enterrado = false;
		scr_trocar_sprite(spr_inimigo_especial_atirador);
		estado = inimigo_visivel;
	}
}

inimigo_visivel = function(){
	
	delay_estado --;
	
	if(delay_estado <= 0){
		delay_estado = delay_base_escondido;
		scr_trocar_sprite(spr_inimigo_especial_atirador_descendo);
		estado = inimigo_descendo;
		exit;
	}
	
	var _p = obj_player;
	if _p.vida <= 0 exit;
	
	if(distance_to_object(obj_player) <= alcance){
		if(delay_tiro > 0){
			delay_tiro --;
		}else{
			delay_tiro = delay_base_tiro;
			
			scr_trocar_sprite(spr_inimigo_especial_atirador_atacando, 0);
			estado = inimigo_atacando;
			
		}
	}else{
		delay_tiro = delay_base_tiro;
	}
	
}

inimigo_atacando = function(){
	if(!atirou){
		var _imagem = floor(image_index);
	
		if _imagem != 6 exit
		
		// Direção do ataque
		var _dir = point_direction(
			x - 1,
			y - 5,
			obj_player.x,
			obj_player.y
		);

		// Cria destroço
		var _destroco = instance_create_layer(
			x - 1,
			y - 5,
			"Inimigos",
			obj_destroco
		);
		
		_destroco.sprite_index = spr_destroco_tiro;
		var _indice = sprite_get_number(spr_destroco_tiro);
		_destroco.image_index = irandom(_indice - 1);
		_destroco.image_angle = _dir;

		// Lança para longe do golpe
		with(_destroco){
			scr_knockback_start(
				_dir,
				irandom_range(10, 14)
			)
		}
		
		if(distance_to_object(obj_player) <= DIST_PADRAO){
			aud_play_sfx(sfx_tiro_inimigo);
		}
		
		atirou = true;
	}else{
		if(scr_fim_animacao()){
			atirou = false;
			scr_trocar_sprite(spr_inimigo_especial_atirador);
			estado = inimigo_visivel;
		}
	}
}

inimigo_descendo = function(){
	if(scr_fim_animacao()){
		enterrado = true;
		scr_trocar_sprite(spr_inimigo_especial_atirador_subterrado, 0);
		estado = inimigo_escondido;
	}
}

inimigo_queimado = function(){
	queimado = true;
	particle_burst(PARTICLE.EXP_INIMIGO_BOMBA, x, y, irandom(25));
	instance_destroy(id);
}

estado = inimigo_escondido;