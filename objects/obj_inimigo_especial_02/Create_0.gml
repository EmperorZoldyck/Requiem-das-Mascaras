event_inherited();

ROOM_ATUAL.add_inimigos();

efeito_hitflash();

cursor_set_interaction(CURSOR_CONTEXT.INFO);

scr_knockback_setup();

scr_knockback_set_collision([obj_colisao, obj_destrutivel_pai]);

knockback_weight = 0.5;
knockback_friction = 1//0.45;//0.15;

delay_tonto_base = FPS * 5;
delay_tonto = delay_tonto_base;

bateu = false;

delay_bomba_base = irandom_range(FPS * 7, FPS * 12);
delay_bomba = delay_bomba_base;

nav_cancelado = false;

lista_inimigos_rolamento = ds_list_create();

dano_rolamento = 3;
forca_knockback_rolamento = 6;

destino = noone;

// Registrando no nav
nav = scr_nav_agent_create(id);
nav.set_speed(irandom_range(1, 2));

// Registrando as callbacks do nav
nav.on("on_destination_reached", function(_owner)
{
    with(_owner)
    {
        destino = noone;
        estado = inimigo_procurando_local;
    }
});

nav.on("on_path_failed", function(_owner)
{
    with(_owner)
    {
        destino = noone;
        estado = inimigo_procurando_local;
    }
});

inimigo_andando = function()
{
	var _agent = global.Navigator.nav_agents[? id];

	if (_agent != undefined && _agent.nav_path != -1)
	{
	    var _tx = path_get_point_x(
	        _agent.nav_path,
	        _agent.nav_current_node
	    );

	    imagescale = (_tx >= x) ? 1 : -1;
	}
	
    delay_bomba--;

    if (delay_bomba <= 0)
    {
        nav.stop();

        estado = inimigo_botando_bomba;
    }
}

inimigo_botando_bomba = function()
{
    efeito_squash(
        0.85,
        1.20
    );

    instance_create_layer(
        x,
        y,
        "Inimigos",
        obj_bomba
    );

    delay_bomba = delay_bomba_base;

    if (instance_exists(destino))
	{
	    nav.goto(destino.x, destino.y);
	}

	estado = inimigo_andando;
}

inimigo_tonto = function()
{
    sprite_index = spr_inimigo_especial_bomba_tonto;

    delay_tonto--;

    if (delay_tonto <= 0)
    {
        delay_tonto = delay_tonto_base;

        sprite_index = spr_inimigo_especial_bomba;

       if (instance_exists(destino))
		{
		    // Se ainda estamos perto do destino antigo, continua.
		    if (point_distance(x, y, destino.x, destino.y) < 200)
		    {
		        nav.goto(destino.x, destino.y);
		    }
		    else
		    {
		        destino = noone;
				nav_cancelado = false;
				bateu = false;
		        estado = inimigo_procurando_local;
		        exit;
		    }

			nav_cancelado = false;
			bateu = false;
		    estado = inimigo_andando;
		}
		else
		{
			nav_cancelado = false;
			bateu = false;
		    estado = inimigo_procurando_local;
		}
    }
}

inimigo_procurando_local = function()
{
    var _qtd = instance_number(obj_local_inimigo);

    if (_qtd <= 0)
        exit;

    repeat(_qtd)
    {
        var _local = instance_find(
            obj_local_inimigo,
            irandom(_qtd - 1)
        );

        if (!instance_exists(_local))
            continue;

        destino = _local;

        nav.goto(destino.x, destino.y);

        estado = inimigo_andando;
        exit;
    }
}

estado = inimigo_procurando_local;

//----------------------------
// EXPLOSÃO
//----------------------------

explodindo = false;


//----------------------------
// VISUAL
//----------------------------

sprite_index = spr_inimigo_especial_bomba;


// Squash

inicia_squash();


// Direção visual

imagescale = 1;


// Estado visual

bomba_rolando = false;


// Callback parede

especial_02_bateu_parede = function(){

	if(explodindo)
	{
		return;
	}
	
	if(instance_exists(obj_destrutivel_pai)){
		var _obj = instance_nearest(x, y, obj_destrutivel_pai);
	
		if(distance_to_object(_obj) <= 15)
		{
			efeito_squash(1.8, 0.4);
			explodindo = true;
			alarm[0] = 5;
			return;
		}
	}

	// Parede comum
	efeito_squash(1.8, 0.4);
	
	if(distance_to_object(obj_player) <= DIST_PADRAO){
		if(!bateu){
			bateu = true;
			camera_shake(3);
			var _qtd = irandom_range(30, 35);
			particle_burst(PARTICLE.KNOCK_BOMBA, x + irandom_range(-3, 3), y, _qtd);
		}
	}
}


// Callback knockback

knockback_on_collision = especial_02_bateu_parede;

especial_02_tonto = function()
{
    if (explodindo)
        exit;

    delay_bomba = delay_bomba_base;

    nav.stop();

	if(!audio_is_playing(sfx_inimigo_hit_parede)){
		aud_play_sfx(sfx_inimigo_hit_parede);
	}
    estado = inimigo_tonto;
}

knockback_on_end = especial_02_tonto;

hitstop_ativo = false;
hitstop_tinha_nav = false;