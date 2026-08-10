event_inherited();

personalidade = PERSONALIDADE.NENHUMA;

pegar_mascara = function(){
	if !instance_exists(obj_player) exit;
	
	if obj_player.vida <= 0 exit;
	
	if(instance_place(x, y, obj_player)){
		var _qtd = irandom_range(15, 20);
		
		var _part = PARTICLE.EXP_IRA;
		
		switch(personalidade){
			case PERSONALIDADE.IRA:
				_part = PARTICLE.EXP_IRA;
			break;
			
			case PERSONALIDADE.MISERICORDIA:
				_part = PARTICLE.EXP_MISERICORDIA;
			break;
			
			case PERSONALIDADE.OBSESSAO:
				_part = PARTICLE.EXP_OBSESSAO;
			break;
			
			case PERSONALIDADE.VINGANCA:
				_part = PARTICLE.EXP_VINGANCA;
			break;
			
			default:
				//
			break;
		}
		
		particle_burst(_part, x, y, _qtd);
		
		with(obj_player){
			scr_aplicar_mascara(other.personalidade);
		}
		
		instance_destroy(id);
		
	}
}