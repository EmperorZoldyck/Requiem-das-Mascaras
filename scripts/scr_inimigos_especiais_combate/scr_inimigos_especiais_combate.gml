function scr_explodir()
{
	// Segurança
	if(instance_exists(id) == false)
	{
		return;
	}


	// Efeito visual

	particle_burst(
		PARTICLE.EXP_INIMIGO_BOMBA,
		x,
		y,
		irandom_range(25,40)
	);
	
	particle_burst(
		PARTICLE.SMOKER_P,
		x,
		y,
		irandom_range(20, 30)
	);

	camera_shake(10);



	//--------------------------------
	// PROCURA OBJETOS PRÓXIMOS
	//--------------------------------


	var _lista = ds_list_create();


	var _qtd = collision_circle_list(
		x,
		y,
		64,
		obj_destrutivel_pai,
		false,
		true,
		_lista,
		0
	);



	for(var i = 0; i < _qtd; i++)
	{
		var _obj = _lista[| i];


		// Proteção

		if(!instance_exists(_obj))
		{
			continue;
		}


		with(_obj)
		{
			// Se o objeto tiver a função
			// chama a reação dele
			scr_destruir_em_cadeia();
		}
	}


	ds_list_destroy(_lista);



	// destrói a bomba

	instance_destroy();
}