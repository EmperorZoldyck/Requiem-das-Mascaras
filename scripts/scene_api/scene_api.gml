/// @function scene_exists()
/// @returns {bool}

function scene_exists()
{
	return instance_exists(obj_scene);
}


/// @function scene_is_busy()
/// @returns {bool}

function scene_is_busy()
{
	if (!scene_exists())
		return false;

	return obj_scene.scene_busy;
}

/// @function scene_is_ready()
/// @returns {bool}
///
/// Retorna se a Scene está pronta.
/// Caso não exista nenhuma Scene ativa, considera pronta.

function scene_is_ready()
{
	if (!scene_exists())
	{
		return true;
	}

	return obj_scene.scene_ready;
}

/// @function scene_finish_transition()
///
/// Finaliza imediatamente a transição atual.

/// @function scene_finish_transition()
///
/// Finaliza imediatamente a transição atual.

function scene_finish_transition()
{
	if (!scene_exists())
		return;

	with (obj_scene)
	{
		switch (state)
		{
			case SCENE_STATE.OPENING:

				scene_alpha = 1;
				scene_alpha_target = 1;

				scene_ready = true;
				scene_busy = false;

				state = SCENE_STATE.IDLE;

			break;

			case SCENE_STATE.CHANGING:

				scene_index = scene_target_index;

				scene_alpha = 1;
				scene_alpha_target = 1;

				scene_ready = true;
				scene_busy = false;

				state = SCENE_STATE.IDLE;

			break;

			case SCENE_STATE.CLOSING:

				scene_alpha = 0;

				if (is_callable(scene_finish_callback))
				{
					scene_finish_callback();
				}

				instance_destroy();

			break;
		}
	}
}

/// @function scene_get_index()

function scene_get_index()
{
	if (!scene_exists())
		return -1;

	return obj_scene.scene_index;
}

/// @function scene_get_total()

function scene_get_total()
{
	if (!scene_exists())
		return 0;

	return obj_scene.scene_total;
}

/// @function scene_get_sprite()

function scene_get_sprite()
{
	if (!scene_exists())
		return -1;

	return obj_scene.scene_sprite[obj_scene.scene_index];
}

function scene_previous()
{
	if (!scene_exists())
		return false;

	with (obj_scene)
	{
		if (scene_busy)
			return false;

		if (scene_index <= 0)
			return false;

		scene_target_index = scene_index - 1;

		scene_busy = true;

		scene_ready = false;

		scene_alpha_target = 0;

		state = SCENE_STATE.CHANGING;
	}

	return true;
}

function scene_goto(_index)
{
	var _scene = instance_find(obj_scene,0);

	if(_scene == noone)
		return false;

	if(_scene.scene_busy)
		return false;

	if(_scene.scene_total <= 0)
		return false;

	if(_index < 0)
		return false;

	if(_index >= _scene.scene_total)
		return false;

	if(_index == _scene.scene_index)
		return false;

	_scene.scene_target_index = _index;

	_scene.scene_busy = true;

	_scene.scene_ready = false;

	_scene.scene_alpha_target = 0;

	_scene.state = SCENE_STATE.CHANGING;

	return true;
}

function scene_restart()
{
	return scene_goto(0);
}

function scene_get_progress()
{
	if (!scene_exists())
		return 0;

	with (obj_scene)
	{
		if (scene_total <= 1)
			return 1;

		return scene_index / (scene_total - 1);
	}
}

