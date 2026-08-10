/// @description Insert description here
// You can write your code in this editor

if(room == rm_inicializar){
	if(audio_group_is_loaded(audiogroup_music) && audio_group_is_loaded(audiogroup_sfx)){
		room_goto(rm_menu);
	}
}

ROOM_ATUAL.atualizar();

if(room == rm_bairro01 || room == rm_bairro02 || room == rm_bairro03){
	if(ROOM_ATUAL.comecou && !instance_exists(obj_transition)){
		if(ROOM_ATUAL.qtd_inimigos <= 0){
			if(!prosseguir){
				prosseguir = true;
				efeito_popup("Bairro Sentenciado!", FPS * 3, COR_POP_AMARELO);
			}else{
				if(!instance_exists(obj_popup)){
					tempo_prosseguir --;
				
					if(tempo_prosseguir <= 0){
						tempo_prosseguir = tempo_prosseguir_delay;
						prosseguir = false;
						
						if(room == rm_bairro01){
							scr_transition_create(rm_bairro02);
						}
						
						if(room == rm_bairro02){
							scr_transition_create(rm_reuniao);
						}
						
						if(room == rm_bairro03){
							scr_transition_create(rm_final);
						}
						
					}
				
				}
			}
		}
	}
}

if(room == rm_prologo || room == rm_reuniao || room == rm_final){
	if(!instance_exists(obj_transition)){
		if(!criou_texto){
			criar_texto --;
			
			if(criar_texto <= 0){
				
				criou_texto = true;
				criar_texto = criar_texto_delay;
			
				if(room == rm_prologo){
					scr_criar_caixadetexto("prologo");
				}
			
				if(room == rm_reuniao){
					scr_criar_caixadetexto("brigada");
				}
			
				if(room == rm_final){
					var _maior = max(
					    STATS.qtd_ira,
					    STATS.qtd_misericordia,
					    STATS.qtd_vinganca,
					    STATS.qtd_obsessao
					);

					if (STATS.qtd_ira == _maior)
					    scr_criar_caixadetexto("final_ira")
					else if (STATS.qtd_misericordia == _maior)
						scr_criar_caixadetexto("final_misericordia")
					else if (STATS.qtd_vinganca == _maior)
					    scr_criar_caixadetexto("final_vinganca")
					else if (STATS.qtd_obsessao == _maior)
					    scr_criar_caixadetexto("final_obsessao");
				
				}
			
			}
			
		}
	}
}

if(instance_exists(obj_player)){
	global.existe_player = true;
}else{
	global.existe_player = false;	
}
