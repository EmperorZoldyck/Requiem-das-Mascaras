//----------------------------
// HITSTOP
//----------------------------

if(scr_hitstop())
{
    image_speed = 0;
    exit;
}
else
{
    image_speed = 1;
}

if(image_xscale != 1 || image_yscale != 1){
	image_xscale = scr_damp(image_xscale, 1, 0.5);
	image_yscale = scr_damp(image_yscale, 1, 0.05);
}

var _p = obj_player;

if !instance_exists(_p) exit;

if _p.vida <= 0 exit;

if(place_meeting(x, y, _p)){
	
	with(_p){
		
		if !tomar_dano exit;
		
		if dash_active exit;
		
		var _cor = c_red;
		var _qtd_blood = irandom_range(25, 35);
		var _dir_blood = irandom_range(1, 360);
		var _empurrao = irandom_range(4, 7);
		
		if(personalidade == PERSONALIDADE.VINGANCA)
		{
		    mascara_vinganca_stack++;

		    mascara_vinganca_delay = mascara_vinganca_delay_base;
		}
		
		if(other.dano_final <= 10){
			_cor = c_red;
			_qtd_blood = irandom_range(25, 35);
		}else{
			_cor = c_navy;	
			_qtd_blood = irandom_range(25, 35);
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
		
		camera_pulse(0.9,6);
		
		aud_play_sfx(sfx_hit_player);
		
		tomar_dano = false;
		
	}
	
	alarm[0] = 1;
	
}