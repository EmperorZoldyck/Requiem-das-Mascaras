/// @description Insert description here
// You can write your code in this editor

var _p = obj_player;

if(!configurou){
	if(instance_exists(_p)){
		if(_p.vida > 0){
			mascara_p = _p.personalidade;
		
			// Se a máscara é padrão
			if(mascara_p == PERSONALIDADE.NENHUMA){
				mascara_p = PERSONALIDADE.NENHUMA;
				dano = _p.dano_final;
				forca_empurrao = _p.forca_knockback;
				misericordia = false;
				vinganca = false;
			}
		
			// Se a máscara é ira
			if(mascara_p == PERSONALIDADE.IRA){
				dano = _p.dano_final + irandom(5);
				forca_empurrao = _p.forca_knockback * _p.mascara_knockback_mult
			}
		
			// Se a máscara é misericórdia
			if(mascara_p == PERSONALIDADE.MISERICORDIA){
				dano = _p.dano_final irandom(5);;
				forca_empurrao = _p.forca_knockback;
				misericordia = true;
			}
		
			// Se a máscara é vingança
			if(mascara_p == PERSONALIDADE.VINGANCA){
				dano = _p.dano_final + irandom_range(3, 7);;
				forca_empurrao = _p.forca_knockback;
				vinganca = true;
			}
		
			// Se a máscara é obsessão
			if(mascara_p == PERSONALIDADE.OBSESSAO){
				dano = _p.dano_final + irandom(5);
				forca_empurrao = _p.forca_knockback;
				obsessao = true;
			}
		
		}else{
			instance_destroy(id);	
		}
	}
	configurou = true;
}


scr_verificar_colisao_inimigos();

/*
scr_ataque_player_colisoes();