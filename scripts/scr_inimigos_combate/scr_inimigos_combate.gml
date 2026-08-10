function scr_aplicar_dano_player(){
	var _p = obj_player;
	
	if !instance_exists(_p) exit;
	
	if _p.vida <= 0 exit;
	
	if _p.tomar_dano == false exit
	
	with(_p){
		
		var _qtd_blood = irandom_range(15, 20);
		var _dir_blood = irandom_range(1, 360);
		var _empurrao = other.forca_knockback * other.mascara_knockback_mult;
		
		if(personalidade == PERSONALIDADE.VINGANCA)
		{
		    mascara_vinganca_stack++;

		    mascara_vinganca_delay = mascara_vinganca_delay_base;
		}
		
		if(other.dano_final <= 10){
			_qtd_blood = irandom_range(15, 20);
		}else{
			_qtd_blood = irandom_range(15, 20);
		}
		
		vida -= other.dano_final;
		
		efeito_hitflash(COR_POP_AMARELO, 0.7);
		
		efeito_floating_text(
	        x + irandom_range(-3, 3),
	        y - 30,
	        "-" + string(other.dano_final),
	        COR_POP_VERMELHO
	    );
		
		blood_emit(x, y, _qtd_blood, _dir_blood);
		
		scr_knockback_from(
			other.x,
			other.y,
			_empurrao * mascara_knockback_resistencia
		);
		
		efeito_squash(
		    1.25,
		    0.75
		);
		
		camera_pulse(0.92,6);
		
		aud_play_sfx(sfx_hit_player);
		
		tomar_dano = false;
		
	}
	
}

function scr_ataque_inimigo_comum(){
	var _p = obj_player;
	
	if !instance_exists(_p) exit;
	
	if _p.vida <= 0 exit;
	
	if personalidade == PERSONALIDADE.NENHUMA exit;
	
	if(place_meeting(x, y, _p)){
		if(delay_atacar_player > 0){
			delay_atacar_player--;
		}else{
			scr_aplicar_dano_player();
			delay_atacar_player = delay_atacar_player_base;	
		}
	}else{
		delay_atacar_player = delay_atacar_player_base;
	}
	
}