function scr_scene_update()
{
	if (scene_total <= 0)
	{
		instance_destroy();
		return;
	}
	
	switch(state)
	{
		case SCENE_STATE.OPENING:

			scene_alpha = scr_ease(
				scene_alpha,
				scene_alpha_target,
				scene_alpha_speed
			);

			if(abs(scene_alpha-scene_alpha_target)<0.01)
			{
				scene_alpha=1;

				scene_ready=true;

				scene_busy=false;
				
				scene_alpha_target = 1;

				state=SCENE_STATE.IDLE;
			}

		break;

		case SCENE_STATE.CHANGING:

			scene_alpha=scr_ease(
				scene_alpha,
				scene_alpha_target,
				scene_alpha_speed
			);

			if(scene_alpha<0.02)
			{
				scene_alpha=0;

				scene_index = scene_target_index;

				scene_alpha_target=1;

				state=SCENE_STATE.OPENING;
			}

		break;

		case SCENE_STATE.CLOSING:

			scene_alpha=scr_ease(
				scene_alpha,
				scene_alpha_target,
				scene_alpha_speed
			);

			if(scene_alpha<0.02)
			{
				if(is_callable(scene_finish_callback))
				{
					scene_finish_callback();
				}

				instance_destroy();
			}

		break;
	}
}

function scr_scene_draw()
{
	if (scene_total <= 0)
	return;

	if (scene_index < 0)
		return;

	if (scene_index >= scene_total)
		return;
		
	if (scene_sprite[scene_index] == -1)
		return;

	var _sprite = scene_sprite[scene_index];

	if (_sprite == -1)
		return;

	draw_sprite_ext(

		_sprite,

		0,

		scene_draw_x
		-
		sprite_get_width(scene_sprite[scene_index]) * .5,

		scene_draw_y
		-
		sprite_get_height(scene_sprite[scene_index]) * .5,

		scene_draw_scale_x,

		scene_draw_scale_y,

		scene_draw_angle,

		c_white,

		scene_alpha * scene_alpha_max[scene_index]

	);
}