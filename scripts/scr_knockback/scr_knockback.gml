/// @function scr_knockback_setup()
/// @description Inicializa uma entidade com o sistema de Knockback.
function scr_knockback_setup()
{
	//--------------------------------
	// ESTADO
	//--------------------------------

	//Sistema habilitado?
	knockback_enabled = true;

	//Está sofrendo knockback?
	knockback_active = false;

	//--------------------------------
	// MOVIMENTO
	//--------------------------------

	//Direção atual
	knockback_dir = 0;

	//Força aplicada ao iniciar
	knockback_force = 8;

	//Velocidade atual
	knockback_speed = 0;
	
	//Velocidade mínima
	knockback_min_speed = 0.05;

	//Peso do objeto
	knockback_weight = 1;

	//Quanto perde por frame
	knockback_friction = 0.35;

	//--------------------------------
	// DISTÂNCIA
	//--------------------------------

	//Percorrida até agora
	knockback_distance = 0;

	//Percorrida ao finalizar
	knockback_distance_max = 0;

	//--------------------------------
	// MOVIMENTO
	//--------------------------------

	knockback_x = 0;
	knockback_y = 0;

	//--------------------------------
	// COLISÃO
	//--------------------------------

	knockback_collisions = [];

	//--------------------------------
	// CALLBACKS
	//--------------------------------

	knockback_on_start = undefined;
	
	knockback_on_step = undefined;

	knockback_on_end = undefined;

	knockback_on_collision = undefined;

	//--------------------------------
	// DEBUG
	//--------------------------------

	knockback_debug = false;
}

/// @function scr_knockback_step()
/// @description Atualiza o sistema de Knockback.
function scr_knockback_step()
{
    //--------------------------------
    // ATIVO?
    //--------------------------------

    if(!knockback_active)
    {
        return;
    }

	//--------------------------------
	// CALLBACK
	//--------------------------------

	if(is_callable(knockback_on_step))
	{
		script_execute(knockback_on_step);
	}

    //--------------------------------
    // MOVIMENTO
    //--------------------------------

    scr_knockback_move();
}

/// @function scr_knockback_start(_dir, _force)
/// @description Inicia um Knockback.
function scr_knockback_start(_dir, _force)
{
	//--------------------------------
	// HABILITADO?
	//--------------------------------

	if(!knockback_enabled)
	{
		return false;
	}

	//--------------------------------
	// MOVIMENTO
	//--------------------------------

	knockback_active = true;

	knockback_dir = _dir;

	knockback_force = _force;

	knockback_speed = _force;

	//--------------------------------
	// DISTÂNCIA
	//--------------------------------

	knockback_distance = 0;

	knockback_distance_max = 0;

	//--------------------------------
	// CALLBACK
	//--------------------------------

	if(is_callable(knockback_on_start))
	{
		script_execute(knockback_on_start);
	}

	return true;
}

/// @function scr_knockback_stop()
/// @description Finaliza o Knockback.
function scr_knockback_stop()
{
	if(!knockback_active)
	{
	    return;
	}
	
	//--------------------------------
	// CALLBACK
	//--------------------------------

	if(is_callable(knockback_on_end))
	{
		script_execute(knockback_on_end);
	}

	//--------------------------------
	// ESTADO
	//--------------------------------

	knockback_active = false;

	//--------------------------------
	// MOVIMENTO
	//--------------------------------

	knockback_speed = 0;

	knockback_x = 0;

	knockback_y = 0;

	//--------------------------------
	// DISTÂNCIA
	//--------------------------------

	knockback_distance_max = knockback_distance;
}

#region Movimento/Colisão

/// @function scr_knockback_move()
/// @description Atualiza o deslocamento do Knockback.
function scr_knockback_move()
{
    //--------------------------------
    // VETOR
    //--------------------------------

    knockback_x = lengthdir_x(
        knockback_speed,
        knockback_dir
    );

    knockback_y = lengthdir_y(
        knockback_speed,
        knockback_dir
    );

    //--------------------------------
    // MOVIMENTO
    //--------------------------------

    scr_knockback_apply();
	
	if(!knockback_active)
	{
	    return;
	}

    //--------------------------------
    // DISTÂNCIA
    //--------------------------------

    knockback_distance += knockback_speed;

    //--------------------------------
    // DESACELERAÇÃO
    //--------------------------------

    var _deceleration =
	knockback_friction * knockback_weight;

	knockback_speed -= _deceleration;

    knockback_speed =
        max(0, knockback_speed);

    //--------------------------------
    // FINALIZOU?
    //--------------------------------

    if(knockback_speed <= knockback_min_speed)
    {
        scr_knockback_stop();
    }
}

/// @function scr_knockback_apply()
/// @description Aplica o movimento do Knockback.
function scr_knockback_apply()
{
	scr_knockback_collision_x();
	
	if(!knockback_active)
    {
        return;
    }
	
	scr_knockback_collision_y();
}

/// @function scr_knockback_collision_x()
/// @description Resolve a colisão horizontal do Knockback.
function scr_knockback_collision_x()
{
	//--------------------------------
	// MOVIMENTO?
	//--------------------------------

	if(knockback_x == 0)
	{
		return;
	}

	var _next = x + knockback_x;

	//--------------------------------
	// COLISÃO
	//--------------------------------

	if(place_meeting(_next, y, knockback_collisions))
	{
		while(!place_meeting(
			x + sign(knockback_x),
			y,
			knockback_collisions))
		{
			x += sign(knockback_x);
		}

		knockback_x = 0;

		if(is_callable(knockback_on_collision))
	    {
	        script_execute(
	            knockback_on_collision,
	            knockback_dir
	        );
	    }

		scr_knockback_stop();
	}
	else
	{
		x = _next;
	}
}

/// @function scr_knockback_collision_y()
/// @description Resolve a colisão vertical do Knockback.
function scr_knockback_collision_y()
{
	//--------------------------------
	// MOVIMENTO?
	//--------------------------------

	if(knockback_y == 0)
	{
		return;
	}

	var _next = y + knockback_y;

	//--------------------------------
	// COLISÃO
	//--------------------------------

	if(place_meeting(x, _next, knockback_collisions))
	{
		while(!place_meeting(
			x,
			y + sign(knockback_y),
			knockback_collisions))
		{
			y += sign(knockback_y);
		}

		knockback_y = 0;

		if(is_callable(knockback_on_collision))
	    {
	        script_execute(
	            knockback_on_collision,
	            knockback_dir
	        );
	    }

		scr_knockback_stop();
	}
	else
	{
		y = _next;
	}
}

/// @function scr_knockback_set_collision(_collision)
/// @description Define quais objetos bloqueiam o Knockback.
function scr_knockback_set_collision(_collision)
{
	knockback_collisions = _collision;
}

#endregion

#region APIs

#region Estado

/// @function scr_knockback_is_active()
/// @description Retorna se o Knockback está ativo.
function scr_knockback_is_active()
{
	return knockback_active;
}

/// @function scr_knockback_is_enabled()
/// @description Retorna se o Knockback está habilitado.
function scr_knockback_is_enabled()
{
	return knockback_enabled;
}

/// @function scr_knockback_enable()
/// @description Habilita o sistema de Knockback.
function scr_knockback_enable()
{
	knockback_enabled = true;
}

/// @function scr_knockback_disable()
/// @description Desabilita o sistema de Knockback.
function scr_knockback_disable()
{
	knockback_enabled = false;
}

#endregion

#region Movimento

// Alterar peso
/// @function scr_knockback_set_weight(_weight)
function scr_knockback_set_weight(_weight)
{
	knockback_weight = max(0, _weight);
}

// Alterar atrito
/// @function scr_knockback_set_friction(_friction)
function scr_knockback_set_friction(_friction)
{
	knockback_friction = max(0, _friction);
}

// Alterar força padrão
/// @function scr_knockback_set_force(_force)
function scr_knockback_set_force(_force)
{
	knockback_force = max(0, _force);
}

// Alterar velocidade inicial
/// @function scr_knockback_set_speed(_speed)
function scr_knockback_set_speed(_speed)
{
	knockback_speed = max(0, _speed);
}

// Alterar direção
/// @function scr_knockback_set_direction(_dir)
function scr_knockback_set_direction(_dir)
{
	knockback_dir = _dir;
}

#endregion

#region Inicialização

/// @function scr_knockback_to(_x,_y,_force)
/// @description Aplica Knockback em direção a um ponto.
function scr_knockback_to(_x, _y, _force)
{
	return scr_knockback_start(
		point_direction(
			x,
			y,
			_x,
			_y
		),
		_force
	);
}

/// @function scr_knockback_from(_x,_y,_force)
/// @description Empurra o objeto para longe de um ponto.
function scr_knockback_from(_x, _y, _force)
{
	return scr_knockback_start(
		point_direction(
			_x,
			_y,
			x,
			y
		),
		_force
	);
}

#endregion

#region Cancelamento

/// @function scr_knockback_cancel()
/// @description Cancela imediatamente o Knockback.
function scr_knockback_cancel()
{
	knockback_active = false;

	knockback_speed = 0;

	knockback_x = 0;

	knockback_y = 0;
}

#endregion

#region Consultas

// Velocidade atual
/// @function scr_knockback_get_speed()
function scr_knockback_get_speed()
{
	return knockback_speed;
}

// Direção
/// @function scr_knockback_get_direction()
function scr_knockback_get_direction()
{
	return knockback_dir;
}

// Distância percorrida
/// @function scr_knockback_get_distance()
function scr_knockback_get_distance()
{
	return knockback_distance;
}

// Peso
/// @function scr_knockback_get_weight()
function scr_knockback_get_weight()
{
	return knockback_weight;
}

// Força inicial
/// @function scr_knockback_get_force()
function scr_knockback_get_force()
{
	return knockback_force;
}

#endregion

#endregion

#region Eventos

function player_knockback_start(_dir, _force)
{
	
	/*
	audio_play_sound(
		snd_damage,
		1,
		false
	);*/
	
	/*
	camera_shake(
		_force * .2
	);
	*/
	
	//show_message("Inicio knockback")
}

function player_hit_wall(_dir)
{
	/*
	instance_create_layer(
		x,
		y,
		"Effects",
		obj_wall_hit
	);
	*/
	
	//show_message("Bati na parede")
}

function player_knockback_end(_distance)
{
	//image_blend = c_white;
	
	//show_message("Fim do knockback")
}

#endregion

#region Debug/Testes

/// @function scr_knockback_debug()
/// @description Desenha informações de debug do Knockback.
function scr_knockback_debug()
{
	if(!knockback_debug)
	{
		return;
	}

	draw_set_color(c_lime);

	draw_line(
		x,
		y,
		x + lengthdir_x(32, knockback_dir),
		y + lengthdir_y(32, knockback_dir)
	);

	draw_circle(
		x,
		y,
		3,
		false
	);

	draw_text(
		x + 12,
		y - 36,
		"KB"
	);

	draw_text(
		x + 12,
		y - 24,
		"Speed: " + string_format(knockback_speed,1,2)
	);

	draw_text(
		x + 12,
		y - 12,
		"Force: " + string(knockback_force)
	);

	draw_text(
		x + 12,
		y,
		"Dist: " + string(round(knockback_distance))
	);
}

/// @function scr_knockback_is_idle()
/// @description Retorna se o Knockback está completamente parado.
function scr_knockback_is_idle()
{
	return !knockback_active;
}

/// @function scr_knockback_get_remaining_distance()
function scr_knockback_get_remaining_distance()
{
	return max(
		0,
		knockback_distance_max
		-
		knockback_distance
	);
}

function scr_knockback_get_info(){
	return
	{
		_active : knockback_active,

		_dir : knockback_dir,

		_speed : knockback_speed,

		_force : knockback_force,

		_distance : knockback_distance
	};	
}

#endregion