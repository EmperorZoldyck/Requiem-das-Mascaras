function scr_destruir_em_cadeia(){
	var _dist = 32; // tamanho da célula

	var _alvo;

	// Direita
	_alvo = instance_place(x + _dist, y, obj_destrutivel_pai);
	if (instance_exists(_alvo))
	{
	    with (_alvo)
	    {
	        alarm[0] = tempo_padrao;
	    }
	}

	// Esquerda
	_alvo = instance_place(x - _dist, y, obj_destrutivel_pai);
	if (instance_exists(_alvo))
	{
	    with (_alvo)
	    {
	        alarm[0] = tempo_padrao;
	    }
	}

	// Cima
	_alvo = instance_place(x, y - _dist, obj_destrutivel_pai);
	if (instance_exists(_alvo))
	{
	    with (_alvo)
	    {
	        alarm[0] = tempo_padrao;
	    }
	}

	// Baixo
	_alvo = instance_place(x, y + _dist, obj_destrutivel_pai);
	if (instance_exists(_alvo))
	{
	    with (_alvo)
	    {
	        alarm[0] = tempo_padrao;
	    }
	}
	
	var _qtd = irandom_range(20, 30);
	
	particle_burst(PARTICLE.EXP_ROCHA, x, y, _qtd);
	
	if(distance_to_object(obj_player) <= DIST_PADRAO){
		camera_shake(3);
	}
	
	instance_destroy(id);
}