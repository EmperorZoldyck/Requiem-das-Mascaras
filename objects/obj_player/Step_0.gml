/// @description Insert description here
// You can write your code in this editor

if(scr_hitstop() || instance_exists(obj_dialogue_box))
{
    image_speed = 0;
    exit;
}
else
{
    image_speed = 1;
}

if(room == rm_bairro01){
	if(TUTORIAL.primeiro_inimigo == false){
		if(distance_to_object(obj_inimigo_pai) <= 70){
			TUTORIAL.primeiro_inimigo = true;
			scr_criar_caixadetexto("tutorial_inimigo");
		}
	}
	
	if(TUTORIAL.mask_ira == false || TUTORIAL.mask_obsessao == false){
		if(distance_to_object(obj_mascara_pai) <= 50){
			TUTORIAL.mask_ira = true;
			TUTORIAL.mask_obsessao = true;
			scr_criar_caixadetexto("tutorial_mask01");
		}
	}
}

if(room == rm_bairro02){
	if(TUTORIAL.mask_misericordia == false ||TUTORIAL.mask_vinganca == false){
		if(distance_to_object(obj_mascara_pai) <= 50){
			TUTORIAL.mask_misericordia = true;
			TUTORIAL.mask_vinganca = true;
			scr_criar_caixadetexto("tutorial_mask02");
		}
	}
}

if(personalidade != PERSONALIDADE.NENHUMA){
	switch(personalidade){
		case PERSONALIDADE.IRA:
			if(estado != scr_player_atk){
				// Parado
				if(move_input_x == 0 && move_input_y == 0){
					if(vida > 0){
						sprite_mask = spr_p_p_mask_ira;
					}else{
						sprite_mask = noone;	
					}
				// Andando
				}else{
					if(vida > 0){
						sprite_mask = spr_p_a_mask_ira;
					}else{
						sprite_mask = noone;	
					}
				}
			}else{
				if(vida > 0){
					sprite_mask = spr_p_atk_mask_ira;
				}else{
					sprite_mask = noone;	
				}	
			}
		break;
		
		case PERSONALIDADE.MISERICORDIA:
			if(estado != scr_player_atk){
				// Parado
				if(move_input_x == 0 && move_input_y == 0){
					if(vida > 0){
						sprite_mask = spr_p_p_mask_misericordia;
					}else{
						sprite_mask = noone;	
					}
				// Andando
				}else{
					if(vida > 0){
						sprite_mask = spr_p_a_mask_misericordia;
					}else{
						sprite_mask = noone;	
					}
				}
			}else{
				if(vida > 0){
					sprite_mask = spr_p_atk_mask_misericordia;
				}else{
					sprite_mask = noone;	
				}	
			}
		break;
		
		case PERSONALIDADE.OBSESSAO:
			if(estado != scr_player_atk){
				// Parado
				if(move_input_x == 0 && move_input_y == 0){
					if(vida > 0){
						sprite_mask = spr_p_p_mask_obsessao;
					}else{
						sprite_mask = noone;	
					}
				// Andando
				}else{
					if(vida > 0){
						sprite_mask = spr_p_a_mask_obsessao;
					}else{
						sprite_mask = noone;	
					}
				}
			}else{
				if(vida > 0){
					sprite_mask = spr_p_atk_mask_obsessao;
				}else{
					sprite_mask = noone;	
				}	
			}
		break;
		
		case PERSONALIDADE.VINGANCA:
			if(estado != scr_player_atk){
				// Parado
				if(move_input_x == 0 && move_input_y == 0){
					if(vida > 0){
						sprite_mask = spr_p_p_mask_vinganca;
					}else{
						sprite_mask = noone;	
					}
				// Andando
				}else{
					if(vida > 0){
						sprite_mask = spr_p_a_mask_vinganca;
					}else{
						sprite_mask = noone;	
					}
				}
			}else{
				if(vida > 0){
					sprite_mask = spr_p_atk_mask_vinganca;
				}else{
					sprite_mask = noone;	
				}	
			}
		break;
	}
}else{
	sprite_mask = noone;	
}

// Ajustes da máscara da vingança
if(personalidade == PERSONALIDADE.VINGANCA){
	if(mascara_vinganca_delay > 0){
		mascara_vinganca_delay --;
		dano_final = dano_base + mascara_vinganca_stack
	}else{
		dano_final = dano_base;	
		mascara_vinganca_stack = 0;
	}
}else{
	dano_final = dano_base;
}

// Ajustes do dano
if(!tomar_dano){
	if(delay_tomar_dano > 0){
		delay_tomar_dano --;
	}else{
		tomar_dano = true;
		delay_tomar_dano = delay_tomar_dano_base;
	}	
}

#region Progresso do HP

//======================================================
// HP
//======================================================

circle_progress_set_value(
    progress.hp,
    vida
);

//------------------------------------------------------
// Cor dinâmica
//------------------------------------------------------

var p = clamp(vida / vida_max, 0, 1);

var cor_hp;

if (p > 0.75)
{
    cor_hp = make_color_rgb(116,210,120);
}
else if (p > 0.50)
{
    cor_hp = make_color_rgb(215,214,78);
}
else if (p > 0.25)
{
    cor_hp = make_color_rgb(232,145,48);
}
else
{
    cor_hp = make_color_rgb(196,56,58);
}

circle_progress_set_colors(

    progress.hp,

    cor_hp,

    merge_color(cor_hp, c_white, 0.45),

    make_color_rgb(42,18,22)

);

// Atualiza todos os círculos
circle_progress_update(progress);

#endregion

if(!instance_exists(obj_dialogue_box)){
	scr_player_step();
}else{
	sprite_index = spr_p_p;
	move_x = 0;
	move_y = 0;
}


if(!instance_exists(obj_dialogue_box)){
	//Dash
	scr_dash_step();

	//Knockback
	scr_knockback_step();
}

//Dash move
if(input_check_pressed(INPUT.DASH))
{
	if(dash > 0){
		aud_play_sfx(sfx_dash);
	}
	scr_dash_start(move_dir);
}

#region Efeitos visuais

atualiza_squash();
atualiza_tilt();

#endregion

atualiza_hitflash();

atualiza_hud_inertia();


//if(keyboard_check_released(vk_numpad0)){
//	scr_criar_caixadetexto("prologo");
//	//audio_environment_set(
//	//	AUDIO_ENVIRONMENT.NORMAL
//	//);
//}

//if(keyboard_check_released(vk_numpad1)){
//	scr_criar_caixadetexto("tutorial_inimigo");
//	//audio_environment_set(
//	//	AUDIO_ENVIRONMENT.CAVE
//	//);
//}

//if(keyboard_check_released(vk_numpad2)){
//	scr_criar_caixadetexto("tutorial_mask01");
//	//audio_environment_set(
//	//	AUDIO_ENVIRONMENT.UNDERWATER
//	//);
//}

//if(keyboard_check_released(vk_numpad3)){
//	scr_criar_caixadetexto("tutorial_mask02");
////	audio_state_set(
////	AUDIO_STATE.PAUSE
////);
//	/*audio_environment_set(
//		AUDIO_ENVIRONMENT.DREAM
//	);
//	*/
//}

//if(keyboard_check_released(vk_numpad4)){
//	scr_criar_caixadetexto("brigada");
////	audio_state_set(
////	AUDIO_STATE.NONE
////);
//	/*audio_environment_set(
//		AUDIO_ENVIRONMENT.NIGHTMARE
//	);
//	*/
//}

//if(keyboard_check_released(vk_numpad5)){
//	scr_criar_caixadetexto("final_ira");
//	//audio_environment_clear();
//}

//if(keyboard_check_released(vk_numpad6)){
//	scr_criar_caixadetexto("final_misericordia");
//	//audio_event_play(
//	//	AUDIO_EVENT.EXPLOSION
//	//);
//}

//if(keyboard_check_released(vk_numpad7)){
//	scr_criar_caixadetexto("final_obsessao");
//	//audio_event_play(
//	//	AUDIO_EVENT.FLASHBANG
//	//);
//}

//if(keyboard_check_released(vk_numpad8)){
//	scr_criar_caixadetexto("final_vinganca");
//	//audio_event_play(
//	//	AUDIO_EVENT.FLASHBANG
//	//);
//}
