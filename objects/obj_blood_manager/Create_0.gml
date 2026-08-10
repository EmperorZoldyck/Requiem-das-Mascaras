///==================================================
/// Module_Blood
/// Manager
///==================================================

persistent = false;

///==================================================
/// Surface
///=========================s=========================

surface_blood = -1;

///==================================================
/// Escala da Surface
///==================================================

surface_scale = 1;

///==================================================
/// Configurações
///==================================================

blood_enabled = true;

max_particles = 250;

max_stamps_per_step = 64;

max_buffer_size = 1024;

debug_enabled = false;

///==================================================
/// Buffer de comandos
///==================================================

stamp_buffer = [];

///==================================================
/// Cria Surface
///==================================================

blood_surface_create = function()
{
    if (surface_exists(surface_blood))
    {
        surface_free(surface_blood);
    }

    surface_blood = surface_create(
	    room_width * surface_scale,
	    room_height * surface_scale
	);

    surface_set_target(surface_blood);

    draw_clear_alpha(c_black, 0);

    surface_reset_target();
};

blood_surface_create();

process_stamp_buffer = function()
{
    if (!surface_exists(surface_blood))
        exit;

    if (array_length(stamp_buffer) == 0)
        exit;

    surface_set_target(surface_blood);

	var _count =
	min(
	    array_length(stamp_buffer),
	    max_stamps_per_step
	);

    for (var i = 0; i < _count; i++)
    {
        var s = stamp_buffer[i];

        draw_sprite_ext(
            s.sprite,
            0,
            s.x,
            s.y,
            s.scale_x,
            s.scale_y,
            s.angle,
            s.color,
            s.alpha
        );
    }

    surface_reset_target();

    array_delete(
	    stamp_buffer,
	    0,
	    _count
	);
}

quality = BLOOD_QUALITY.HIGH;

blood_apply_quality = function()
{
    switch(quality)
    {
        case BLOOD_QUALITY.LOW:

            max_particles = 50;
            max_stamps_per_step = 16;

        break;

        case BLOOD_QUALITY.MEDIUM:

            max_particles = 120;
            max_stamps_per_step = 32;

        break;

        case BLOOD_QUALITY.HIGH:

            max_particles = 250;
            max_stamps_per_step = 64;

        break;

        case BLOOD_QUALITY.ULTRA:

            max_particles = 500;
            max_stamps_per_step = 128;

        break;
    }
}

blood_apply_quality();

// Estatísticas
stats_particles = 0;
stats_buffer = 0;
