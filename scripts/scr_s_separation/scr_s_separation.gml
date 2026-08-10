/// @function scr_separation_apply(_other)
/// @description Acumula força de separação
/// quando duas instâncias estão sobrepostas.
///
/// Requer:
/// sep_x
/// sep_y
/// separation_radius
function scr_separation_apply(_other)
{
	//------------------------------------------------
	// Distância
	//------------------------------------------------
	
	var _dx = x - _other.x;
	var _dy = y - _other.y;

	var _dist = point_distance(
		x,
		y,
		_other.x,
		_other.y
	);

	//------------------------------------------------
	// Evita divisão por zero
	//------------------------------------------------
	
	if (_dist <= 0.0001)
	{
		return;
	}

	//------------------------------------------------
	// Sobreposição
	//------------------------------------------------
	
	var _overlap = separation_radius - _dist;

	if (_overlap <= 0)
	{
		return;
	}

	//------------------------------------------------
	// Normalização
	//------------------------------------------------
	
	var _nx = _dx / _dist;
	var _ny = _dy / _dist;

	//------------------------------------------------
	// Acumulando força
	//------------------------------------------------
	
	sep_x += _nx * _overlap;
	sep_y += _ny * _overlap;
}

/// @function scr_separation_resolve(_obj_wall)
/// @description Aplica a separação acumulada.
///
/// Requer:
/// sep_x
/// sep_y
/// sep_damp
/// sep_strength
///
/// @param _obj_wall
function scr_separation_resolve(_obj_wall)
{
	//------------------------------------------------
	// Amortecimento
	//------------------------------------------------
	
	sep_x *= sep_damp;
	sep_y *= sep_damp;

	//------------------------------------------------
	// Comprimento
	//------------------------------------------------
	
	var _len = point_distance(
		0,
		0,
		sep_x,
		sep_y
	);

	if (_len > 0)
	{
		//------------------------------------------------
		// Limite máximo
		//------------------------------------------------
		
		if (_len > separation_max_force)
		{
			var _dir = point_direction(
				0,
				0,
				sep_x,
				sep_y
			);

			sep_x = lengthdir_x(
				separation_max_force,
				_dir
			);

			sep_y = lengthdir_y(
				separation_max_force,
				_dir
			);
		}

		//------------------------------------------------
		// Movimento
		//------------------------------------------------
		
		var _move_x = sep_x * sep_strength;
		var _move_y = sep_y * sep_strength;

		//------------------------------------------------
		// Horizontal
		//------------------------------------------------
		
		if (!place_meeting(
			x + _move_x,
			y,
			_obj_wall
		))
		{
			x += _move_x;
		}

		//------------------------------------------------
		// Vertical
		//------------------------------------------------
		
		if (!place_meeting(
			x,
			y + _move_y,
			_obj_wall
		))
		{
			y += _move_y;
		}
	}

	//------------------------------------------------
	// Limpa acumulador
	//------------------------------------------------
	
	sep_x = 0;
	sep_y = 0;
}