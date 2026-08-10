/// ================================================
/// END STEP
/// ================================================


//================================
// SEM ALVO
//================================

if (!instance_exists(alvo_camera))
{
	exit;
}


//================================
// TARGET
//================================

var tx = alvo_camera.x;
var ty = alvo_camera.y;


//================================
// MODO FOCUS
//================================

if (camera_mode == CAMERA_MODE.FOCUS)
{
	if (
		instance_exists(focus_a)
		&&
		instance_exists(focus_b)
	)
	{
		var ax = focus_a.x;
		var ay = focus_a.y;

		var bx = focus_b.x;
		var by = focus_b.y;

		//--------------------------------
		// PRIORIDADE DE FOCO
		//--------------------------------
		//
		// A câmera favorece o alvo A
		// (normalmente o player)
		//

		tx = lerp(
			bx,
			ax,
			focus_priority
		);

		ty = lerp(
			by,
			ay,
			focus_priority
		);

		//--------------------------------
		// DISTÂNCIA ENTRE ALVOS
		//--------------------------------

		var dist = point_distance(
			ax, ay,
			bx, by
		);

		//--------------------------------
		// LIMITE MÁXIMO
		//--------------------------------

		dist = min(
			dist,
			focus_max_distance
		);

		//--------------------------------
		// ZOOM AUTOMÁTICO
		//--------------------------------

		if (focus_zoom_enabled)
		{
			var z = 1 + (
				dist / focus_zoom_distance
			);

			zoom_auto = clamp(
				z,
				camera_zoom_min,
				camera_zoom_max
			);
		}
		else
		{
			zoom_auto = 1;
		}
	}
	else
	{
		zoom_auto = 1;
	}
}
else
{
	zoom_auto = 1;
}


//================================
// MOUSE LOOK
//================================

mouse_look = lerp(
	mouse_look,
	mouse_look_target,
	mouse_look_smooth
);

var mx = 0;
var my = 0;

if (mouse_look_enabled)
{
	var ang = point_direction(
		tx,
		ty,
		mouse_x,
		mouse_y
	);

	var dist_mouse = point_distance(
		tx,
		ty,
		mouse_x,
		mouse_y
	);

	dist_mouse = clamp(
		dist_mouse / dist_max_mira,
		0,
		1
	);

	mx = lengthdir_x(
		dist_mouse * mouse_look,
		ang
	);

	my = lengthdir_y(
		dist_mouse * mouse_look,
		ang
	);
}


//================================
// ZOOM FINAL
//================================

var final_zoom = zoom_auto * zoom_effect;

var zoom_lerp = camera_zoom_speed / FPS;

zoom = lerp(
    zoom,
    final_zoom,
    zoom_lerp
);

//================================
// VIEW SIZE
//================================

var cam_w = global.largura_camera * zoom;
var cam_h = global.altura_camera * zoom;

camera_set_view_size(
	view_camera[0],
	cam_w,
	cam_h
);


//================================
// POSIÇÃO DESEJADA
//================================

var target_x = (tx + mx) - cam_w * 0.5;
var target_y = (ty + my) - cam_h * 0.5;


//================================
// LIMITES DA ROOM
//================================

if (camera_use_room_bounds)
{
    target_x = clamp(
        target_x,
        0,
        room_width - cam_w
    );

    target_y = clamp(
        target_y,
        0,
        room_height - cam_h
    );
}


//================================
// SMOOTH
//================================

var follow_lerp = camera_follow_speed / FPS;

cam_x = lerp(
    cam_x,
    target_x,
    follow_lerp
);

cam_y = lerp(
    cam_y,
    target_y,
    follow_lerp
);


//================================
// SHAKE
//================================

var sx = random_range(
	-shake,
	shake
);

var sy = random_range(
	-shake,
	shake
);

shake = lerp(
	shake,
	0,
	shake_decay / FPS
);

if (shake < 0.05)
{
	shake = 0;
}


//================================
// APPLY
//================================

var final_x = cam_x + sx;
var final_y = cam_y + sy;

if (camera_use_room_bounds)
{
    final_x = clamp(
        final_x,
        0,
        room_width - cam_w
    );

    final_y = clamp(
        final_y,
        0,
        room_height - cam_h
    );
}

camera_set_view_pos(
    view_camera[0],
    final_x,
    final_y
);

/*
camera_set_view_pos(
	view_camera[0],
	cam_x + sx,
	cam_y + sy
);
*/