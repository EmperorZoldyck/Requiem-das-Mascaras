//----------------------------
// HITSTOP
//----------------------------

if (scr_hitstop())
{
    image_speed = 0;

    // primeira frame do hitstop
    if (!hitstop_ativo)
    {
        hitstop_ativo = true;

        // guarda se tinha caminho ativo
        var _agent = global.Navigator.nav_agents[? id];

        if (_agent != undefined)
        {
            hitstop_tinha_nav = (_agent.nav_path != -1);

            if (hitstop_tinha_nav)
            {
                nav.pause();
            }
        }
    }

    exit;
}
else
{
    // voltou ao normal
    if (hitstop_ativo)
    {
        hitstop_ativo = false;

        image_speed = 1;

        // só continua se ainda fizer sentido
        if (hitstop_tinha_nav)
        {
            var _agent = global.Navigator.nav_agents[? id];

            if (_agent != undefined && _agent.nav_path != -1)
            {
                nav.resume();
            }
        }

        hitstop_tinha_nav = false;
    }
}

atualiza_hitflash();

image_speed = 1;

scr_knockback_step();

atualiza_squash();


//----------------------------
// ESTADO DO ROLAMENTO
//----------------------------

if(knockback_active)
{
	if (!nav_cancelado)
    {
        nav.stop();
        nav_cancelado = true;
    }
	
	//----------------------------
	// DANO DO ROLAMENTO
	//----------------------------

	ds_list_clear(lista_inimigos_rolamento);


	var _qtd = instance_place_list(
	    x,
	    y,
	    obj_inimigo_pai,
	    lista_inimigos_rolamento,
	    false
	);


	for(var i = 0; i < _qtd; i++)
	{
		var _inimigo = lista_inimigos_rolamento[| i];


	    if(!instance_exists(_inimigo))
	        continue;


	    with(_inimigo)
	    {

	        // Ignora inimigos vazios

	        if(personalidade == PERSONALIDADE.NENHUMA)
	            exit;


	        // Já está sofrendo impacto

	        if(knockback_active)
	            exit;


	        //--------------------------------
	        // DANO
	        //--------------------------------

	        vida -= other.dano_rolamento;
			
			efeito_hitflash(COR_POP_AMARELO, 0.7);

			efeito_floating_text(x + irandom_range(-3, 3), y - 20, "-"+string(other.dano_rolamento), COR_POP_VERMELHO);

	        vida = clamp(
	            vida,
	            0,
	            vida_max
	        );


	        //--------------------------------
	        // KNOCKBACK
	        //--------------------------------

	        scr_knockback_start(
	            other.knockback_dir,
	            other.forca_knockback_rolamento
	        );

	    }
	}
	
	sprite_index = spr_inimigo_especial_bomba_rolando;

	bomba_rolando = true;
	delay_tonto = delay_tonto_base;

	// vira para direção do movimento

	if(knockback_dir > 90 && knockback_dir < 270)
	{
		imagescale = -1;
	}
	else
	{
		imagescale = 1;
	}


	// estica conforme velocidade

	var _forca = clamp(
		knockback_speed / knockback_force,
		0,
		1
	);


	efeito_squash(
		1 + (_forca * 0.35),
		1 - (_forca * 0.25)
	);

}
else
{
	if(!explodindo)
	{
		if(is_callable(estado)){
			script_execute(estado);
		}
	}

	// volta ao normal

	efeito_squash(1,1);
}