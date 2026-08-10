/// @function scr_dash_setup()
/// @description Inicializa uma entidade com o sistema de Dash.
function scr_dash_setup()
{
	//--------------------------------
	// RECURSOS
	//--------------------------------

	//Quantidade atual de dashes
	dash = 1;

	//Quantidade máxima de dashes
	dash_max = 1;

	//--------------------------------
	// RECUPERAÇÃO
	//--------------------------------

	//Tempo necessário para recuperar 1 carga
	dash_recover_time = 30;

	//Timer da recuperação
	dash_recover_timer = 0;

	//Se verdadeiro, cancela a recuperação quando usar outro dash
	dash_cancel_recovery = true;
	
	//Recuperação automática habilitada?
	dash_recover_enabled = true;

	//--------------------------------
	// MOVIMENTO
	//--------------------------------

	//Está executando um dash?
	dash_active = false;

	//Direção do dash
	dash_dir = 0;

	//Velocidade base
	dash_speed = 12;

	//Distância máxima
	dash_distance = 96;

	//Distância restante
	dash_remaining = 0;

	//Velocidade aplicada no frame
	dash_move = 0;

	//--------------------------------
	// DESTINO
	//--------------------------------

	//Usado quando o dash é feito para um ponto
	dash_target_x = 0;
	dash_target_y = 0;

	//--------------------------------
	// COLISÃO
	//--------------------------------

	//Lista de objetos sólidos
	dash_collisions = [];

	//--------------------------------
	// AFTER IMAGE
	//--------------------------------

	//Objeto utilizado para criar o rastro
	dash_afterimage_object = noone;

	//Intervalo entre rastros (frames)
	dash_afterimage_interval = 2;

	//Timer interno
	dash_afterimage_timer = 0;

	//Ativa/desativa rastros
	dash_afterimage_enabled = true;

	//--------------------------------
	// CALLBACKS
	//--------------------------------

	//Executado ao iniciar o dash
	dash_on_start = undefined;

	//Executado ao finalizar o dash
	dash_on_end = undefined;

	//--------------------------------
	// INPUT
	//--------------------------------

	//Bloqueia o movimento normal enquanto o dash está ativo
	dash_lock_movement = true;

	//--------------------------------
	// MOVIMENTO
	//--------------------------------

	dash_x = 0;
	dash_y = 0;

	//--------------------------------
	// DEBUG
	//--------------------------------

	dash_debug = false;
}

/// @function scr_dash_resources()
/// @description Atualiza a recuperação automática das cargas de Dash.
function scr_dash_resources()
{
	//--------------------------------
	// RECUPERAÇÃO HABILITADA?
	//--------------------------------

	if(!dash_recover_enabled)
	{
		return;
	}

	//--------------------------------
	// JÁ ESTÁ CHEIO?
	//--------------------------------

	if(dash >= dash_max)
	{
		dash_recover_timer = 0;
		return;
	}

	//--------------------------------
	// RECUPERAÇÃO
	//--------------------------------

	dash_recover_timer++;

	if(dash_recover_timer >= dash_recover_time)
	{
		dash_recover_timer = 0;
		dash = min(dash + 1, dash_max);
	}
}

#region APIs

// Pode usar dash?
/// @function scr_dash_can_use()
function scr_dash_can_use()
{
	return dash > 0 && !dash_active;
}

// Gastar carga
/// @function scr_dash_consume()
function scr_dash_consume()
{
	if(dash <= 0)
	{
		return false;
	}

	dash--;

	if(dash_cancel_recovery)
	{
		dash_recover_timer = 0;
	}

	return true;
}

// Ganhar uma carga
/// @function scr_dash_add()
function scr_dash_add()
{
	dash = min(dash + 1, dash_max);

	if(dash >= dash_max)
	{
		dash_recover_timer = 0;
	}
}

// Recuperar tudo
/// @function scr_dash_recover()
function scr_dash_recover()
{
	dash = dash_max;
	dash_recover_timer = 0;
}

// Alterar quantidade máxima
/// @function scr_dash_set_max(_value)
function scr_dash_set_max(_value)
{
	dash_max = max(0, _value);
	dash = clamp(dash, 0, dash_max);
}

// Alterar quantidade atual
/// @function scr_dash_set(_value)
function scr_dash_set(_value)
{
	dash = clamp(_value, 0, dash_max);

	if(dash >= dash_max)
	{
		dash_recover_timer = 0;
	}
}

// Está cheio?
/// @function scr_dash_is_full()
function scr_dash_is_full()
{
	return dash >= dash_max;
}

// Está vazio?
/// @function scr_dash_is_empty()
function scr_dash_is_empty()
{
	return dash <= 0;
}

#endregion

#region Movimento

/// @function scr_dash_step()
/// @description Atualiza o sistema de Dash.
function scr_dash_step()
{
	//--------------------------------
	// RECURSOS
	//--------------------------------

	scr_dash_resources();

	//--------------------------------
	// MOVIMENTO
	//--------------------------------

	if(dash_active)
	{
		efeito_squash(
		    0.80,
		    1.25
		);
		
		scr_dash_move();
		
		scr_dash_afterimage();
	}
}

/// @function scr_dash_start(_dir)
/// @description Inicia um Dash em uma direção.
function scr_dash_start(_dir)
{
	//--------------------------------
	// PODE USAR?
	//--------------------------------

	if(!scr_dash_can_use())
	{
		return false;
	}

	if(!scr_dash_consume())
	{
		return false;
	}

	//--------------------------------
	// MOVIMENTO
	//--------------------------------

	dash_active = true;

	dash_dir = _dir;

	dash_remaining = dash_distance;

	dash_move = dash_speed;

	//--------------------------------
	// AFTER IMAGE
	//--------------------------------

	dash_afterimage_timer = 0;
	
	//--------------------------------
	// EVENTO
	//--------------------------------

	if(is_callable(dash_on_start))
	{
		script_execute(dash_on_start);
	}

	return true;
}

/// @function scr_dash_to(_x, _y)
/// @description Inicia um Dash em direção a um ponto.
function scr_dash_to(_x, _y)
{
	return scr_dash_start(
		point_direction(
			x,
			y,
			_x,
			_y
		)
	);
}

/// @function scr_dash_move()
/// @description Atualiza o deslocamento do Dash.
function scr_dash_move()
{
	//--------------------------------
	// VELOCIDADE
	//--------------------------------

	dash_move = min(
		dash_speed,
		dash_remaining
	);

	//--------------------------------
	// VETOR
	//--------------------------------

	dash_x = lengthdir_x(
		dash_move,
		dash_dir
	);

	dash_y = lengthdir_y(
		dash_move,
		dash_dir
	);

	//--------------------------------
	// MOVIMENTO
	//--------------------------------

	scr_dash_apply_move();

	//--------------------------------
	// DISTÂNCIA
	//--------------------------------

	dash_remaining -= dash_move;

	if(dash_remaining <= 0)
	{
		scr_dash_stop();
	}
}

/// @function scr_dash_stop()
/// @description Finaliza o Dash.
function scr_dash_stop()
{
	//--------------------------------
	// EVENTO
	//--------------------------------

	if(is_callable(dash_on_end))
	{
		script_execute(dash_on_end);
	}
	
	dash_active = false;

	dash_remaining = 0;

	dash_move = 0;
}

#endregion

#region Colisão

/// @function scr_dash_apply_move()
/// @description Aplica o movimento do Dash.
function scr_dash_apply_move()
{
	scr_dash_collision_x();
	scr_dash_collision_y();
}

/// @function scr_dash_collision_x()
function scr_dash_collision_x()
{
	if(dash_x == 0)
	{
		return;
	}

	var _next = x + dash_x;

	if(place_meeting(_next, y, dash_collisions))
	{
		while(!place_meeting(
			x + sign(dash_x),
			y,
			dash_collisions))
		{
			x += sign(dash_x);
		}

		dash_x = 0;
	}
	else
	{
		x = _next;
	}
}

/// @function scr_dash_collision_y()
function scr_dash_collision_y()
{
	if(dash_y == 0)
	{
		return;
	}

	var _next = y + dash_y;

	if(place_meeting(x, _next, dash_collisions))
	{
		while(!place_meeting(
			x,
			y + sign(dash_y),
			dash_collisions))
		{
			y += sign(dash_y);
		}

		dash_y = 0;
	}
	else
	{
		y = _next;
	}
}

/// @function scr_dash_set_collision(_collision)
function scr_dash_set_collision(_collision)
{
	dash_collisions = _collision;
}

#endregion

#region Recuperação

// Alterar tempo de recuperação
/// @function scr_dash_set_recover_time(_time)
function scr_dash_set_recover_time(_time)
{
	dash_recover_time = max(1, _time);
}

// Reiniciar recuperação
/// @function scr_dash_reset_recovery()
function scr_dash_reset_recovery()
{
	dash_recover_timer = 0;
}

// Ativar recuperação automática
/// @function scr_dash_enable_recovery()
function scr_dash_enable_recovery()
{
	dash_recover_enabled = true;
}

// Desativar recuperação automática
/// @function scr_dash_disable_recovery()
function scr_dash_disable_recovery()
{
	dash_recover_enabled = false;
}

// A recuperação está habilitada?
/// @function scr_dash_is_recovery_enabled()
function scr_dash_is_recovery_enabled()
{
	return dash_recover_enabled;
}

// Recuperação em andamento?
/// @function scr_dash_is_recovering()
function scr_dash_is_recovering()
{
	return dash < dash_max;
}

// Progresso da recuperação
/// @function scr_dash_get_recovery_progress()
function scr_dash_get_recovery_progress()
{
	if(dash >= dash_max)
	{
		return 1;
	}

	return dash_recover_timer / dash_recover_time;
}

#endregion

#region Eventos

// Registrar início
/// @function scr_dash_set_on_start(_callback)
function scr_dash_set_on_start(_callback)
{
	dash_on_start = _callback;
}

//Registrar fim
/// @function scr_dash_set_on_end(_callback)
function scr_dash_set_on_end(_callback)
{
	dash_on_end = _callback;
}

/// @function scr_dash_afterimage()
/// @description Atualiza o efeito de rastro do Dash.
function scr_dash_afterimage()
{
	//--------------------------------
	// HABILITADO?
	//--------------------------------

	if(!dash_afterimage_enabled)
	{
		return;
	}

	if(dash_afterimage_object == noone)
	{
		return;
	}

	//--------------------------------
	// TIMER
	//--------------------------------

	dash_afterimage_timer++;

	if(dash_afterimage_timer < dash_afterimage_interval)
	{
		return;
	}

	dash_afterimage_timer = 0;

	//--------------------------------
	// CRIAR
	//--------------------------------

	var _ghost = instance_create_depth(
		x,
		y,
		depth,
		dash_afterimage_object
	);

	_ghost.sprite_index = sprite_index;

	_ghost.image_index = image_index;

	_ghost.image_angle = image_angle;

	_ghost.image_xscale = image_xscale;

	_ghost.image_yscale = image_yscale;

	_ghost.image_blend = image_blend;
}

#endregion

#region Efeitos do dash

// Alterar objeto
function scr_dash_set_afterimage_object(_object)
{
	dash_afterimage_object = _object;
}

// Alterar intervalo
function scr_dash_set_afterimage_interval(_frames)
{
	dash_afterimage_interval = max(1,_frames);
}

// Ativar
function scr_dash_enable_afterimage()
{
	dash_afterimage_enabled = true;
}

// Desativar
function scr_dash_disable_afterimage()
{
	dash_afterimage_enabled = false;
}

// Está ativo?
function scr_dash_is_afterimage_enabled()
{
	return dash_afterimage_enabled;
}

#endregion

#region Testes

function player_dash_start()
{
	camera_pulse(0.95,3);
	
	efeito_squash(
	    0.75,
	    1.30
	);

    instance_create_depth(
        x,
        y,
        depth,
        obj_dash_smoker
    );
}

function player_dash_end()
{
	efeito_squash(
	    1.15,
	    0.90
	);
	
    image_alpha = 1;
}

#endregion