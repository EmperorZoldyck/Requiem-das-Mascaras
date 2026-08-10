function scr_aplicar_mascara(_mascara, _destroy = false)
{
    personalidade = _mascara;
	
	aud_play_sfx(sfx_pegando_mascara);

    // Reset
    mascara_knockback_mult = 1;
    mascara_cura_hit = 0;
    mascara_regeneracao = 0;
    mascara_knockback_resistencia = 1;
    mascara_vinganca_stack = 0;
    mascara_vinganca_bonus = 0;
	
	if(object_index == obj_player){
		scr_dash_set_max(3);
		scr_dash_set(dash_max);
		mascara_vinganca_delay = mascara_vinganca_delay_base;
	}

    switch(personalidade)
    {

        case PERSONALIDADE.IRA:

            // Tudo voa mais longe
			if(object_index == obj_player){
				sprite_hud = spr_hud_p_ira;
			}
			
			if(object_index == obj_inimigo_pai || object_is_ancestor(object_index, obj_inimigo_pai)){
				sprite_index = spr_inimigo_ira;
				forca_knockback = 10;
				
				dano_base = 7;
				
				if(_destroy){
					var _qtd = irandom_range(20, 30);
					particle_burst(PARTICLE.EXP_IRA, x + irandom_range(-3, 3), y, _qtd);
				}
				
			}
			
            mascara_knockback_mult = 1.5;
			STATS.add_ira();

        break;



        case PERSONALIDADE.MISERICORDIA:

            // Bate menos, cura
			if(object_index == obj_player){
				sprite_hud = spr_hud_p_misericordia;
			}
			
			dano_base = 4;
			
			if(object_index == obj_inimigo_pai || object_is_ancestor(object_index, obj_inimigo_pai)){
				forca_knockback = 7;
				sprite_index = spr_inimigo_misericordia;
				
				if(_destroy){
					var _qtd = irandom_range(20, 30);
					particle_burst(PARTICLE.EXP_MISERICORDIA, x + irandom_range(-3, 3), y, _qtd);
				}
				
			}
			
            mascara_cura_hit = 3;
			STATS.add_misericordia();

        break;



        case PERSONALIDADE.OBSESSAO:

            // Knockback recebido perde metade do efeito
            mascara_knockback_resistencia = 0.5;
			if(object_index == obj_player){
				sprite_hud = spr_hud_p_obsessao;
				scr_dash_set_max(5);
				scr_dash_set(dash_max);
			}
			
			if(object_index == obj_inimigo_pai || object_is_ancestor(object_index, obj_inimigo_pai)){
				forca_knockback = 5;
				sprite_index = spr_inimigo_obsessao;
				
				if(_destroy){
					var _qtd = irandom_range(20, 30);
					particle_burst(PARTICLE.EXP_OBSESSAO, x + irandom_range(-3, 3), y, _qtd);
				}
				
			}
			
			STATS.add_obsessao();

        break;



        case PERSONALIDADE.VINGANCA:

            // Começa sem bônus
			if(object_index == obj_player){
				sprite_hud = spr_hud_p_vinganca;
			}
			
			dano_base = 6;
			
			if(object_index == obj_inimigo_pai || object_is_ancestor(object_index, obj_inimigo_pai)){
				forca_knockback = 8;
				sprite_index = spr_inimigo_vinganca;
				
				if(_destroy){
					var _qtd = irandom_range(20, 30);
					particle_burst(PARTICLE.EXP_VINGANCA, x + irandom_range(-3, 3), y, _qtd);
				}
				
			}
			
            mascara_vinganca_bonus = 0;
			STATS.add_vinganca();

        break;
		
		default:
			// Nada
		break;

    }
	
	with(obj_player){
		// Ícone central
		circle_progress_set_center_icon(

		    progress.hp,

		    sprite_hud,

		    1,

		    0,

		    c_white,

		    1
		);
	}
}