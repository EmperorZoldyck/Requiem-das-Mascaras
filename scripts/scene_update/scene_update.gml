enum SCENE_STATE
{
	OPENING,
	IDLE,
	CHANGING,
	CLOSING
}

enum SCENE_TRANSITION
{
	FADE
}

/// @function scene_create(id)
///
/// Cria uma sequência de cenas.
function scene_create(_id)
{
	if (instance_exists(obj_scene))
	{
		with (obj_scene)
		{
			instance_destroy();
		}
	}

	with (instance_create_depth(0, 0, -10000, obj_scene))
	{
		scene_id = _id;

		scr_scene(scene_id);

		if (scene_total > 0)
		{
			scene_draw_x = scene_target_x[0];
			scene_draw_y = scene_target_y[0];

			scene_draw_scale_x = scene_target_scale_x[0];
			scene_draw_scale_y = scene_target_scale_y[0];

			scene_draw_angle = scene_angle[0];
		}
	}
}
/// @function scene_add(sprite,x,y)
/// @function scene_add(sprite,x,y,scale_x,scale_y,angle,alpha)

function scene_add(
	_sprite,
	_x,
	_y,
	_scale_x = 1,
	_scale_y = 1,
	_angle = 0,
	_alpha = 1
)
{
	if (_sprite == -1)
		return;

	scene_sprite[scene_total] = _sprite;

	scene_target_x[scene_total] = _x;
	scene_target_y[scene_total] = _y;

	scene_target_scale_x[scene_total] = _scale_x;
	scene_target_scale_y[scene_total] = _scale_y;

	scene_angle[scene_total] = _angle;

	scene_alpha_max[scene_total] = clamp(_alpha, 0, 1);

	scene_total++;
}

/// @function scene_next()
/// @returns {bool}

function scene_next()
{
	if (!scene_exists())
		return false;

	with (obj_scene)
	{
		if (scene_busy)
			return false;

		if (scene_total <= 0)
			return false;

		if (scene_index >= scene_total - 1)
			return false;

		scene_target_index = scene_index + 1;

		scene_busy = true;

		scene_ready = false;

		state = SCENE_STATE.CHANGING;

		scene_alpha_target = 0;
	}

	return true;
}

function scene_close()
{
	var _scene = instance_find(obj_scene,0);

	if(_scene == noone)
		return false;

	if(_scene.scene_busy)
		return false;

	if(_scene.state == SCENE_STATE.CLOSING)
		return false;

	_scene.scene_busy = true;

	_scene.scene_ready = false;

	_scene.scene_alpha_target = 0;

	_scene.state = SCENE_STATE.CLOSING;

	return true;
}

function scene_on_finish(_callback)
{
	if (!scene_exists())
		return;

	with (obj_scene)
	{
		scene_finish_callback = _callback;
	}
}

function scr_scene_update_transform()
{
	if (scene_total <= 0)
	return;

	if (scene_index < 0)
		return;

	if (scene_index >= scene_total)
		return;
	
	scene_draw_x = scr_ease(
		scene_draw_x,
		scene_target_x[scene_index],
		0.12
	);

	scene_draw_y = scr_ease(
		scene_draw_y,
		scene_target_y[scene_index],
		0.12
	);

	scene_draw_scale_x = scr_ease(
		scene_draw_scale_x,
		scene_target_scale_x[scene_index],
		0.12
	);

	scene_draw_scale_y = scr_ease(
		scene_draw_scale_y,
		scene_target_scale_y[scene_index],
		0.12
	);

	scene_draw_angle = scr_ease(
		scene_draw_angle,
		scene_angle[scene_index],
		0.12
	);
}


