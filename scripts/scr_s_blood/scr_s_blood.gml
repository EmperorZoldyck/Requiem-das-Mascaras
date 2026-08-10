// Tipos de partículas de sangue
enum BLOOD_PARTICLE
{
    DEFAULT
}

// Escala da particula 
enum BLOOD_STAMP_SCALE
{
    CURRENT,
    CUSTOM,
    RANDOM
}

// Qualidade do sangue, vulgo quantidade
enum BLOOD_QUALITY
{
    LOW,
    MEDIUM,
    HIGH,
    ULTRA
}

///==================================================
/// scr_blood_init()
/// Inicializa o Module_Blood
///==================================================

function scr_blood_init()
{
    if (!instance_exists(obj_blood_manager))
    {
        instance_create_layer(
            0,
            0,
            "Blood_Surface",
            obj_blood_manager
        );
    }
}

///==================================================
/// scr_blood_surface_rebuild()
///==================================================

function scr_blood_surface_rebuild()
{
    if (instance_exists(obj_blood_manager))
    {
        with (obj_blood_manager)
        {
            blood_surface_create();
        }
    }
}

///==================================================
/// Adiciona um decal permanente na fila
///
/// @param x
/// @param y
/// @param sprite
/// @param scale_x
/// @param scale_y
/// @param angle
/// @param alpha
/// @param color
///==================================================

function scr_blood_stamp(
    _x,
    _y,
    _sprite,
    _scale_x = 1,
	_scale_y = 1,
    _angle = 0,
    _alpha = 1,
    _color = c_white
)
{
    if (!instance_exists(obj_blood_manager))
        exit;

    with (obj_blood_manager)
    {
		
		// Limite do buffer
		if (array_length(stamp_buffer) >= max_buffer_size)
		{
		    exit;
		}
		
        array_push(
            stamp_buffer,
            {
                x : _x,
                y : _y,
                sprite : _sprite,
                scale_x : _scale_x,
				scale_y : _scale_y,
                angle : _angle,
                alpha : _alpha,
                color : _color
            }
        );
    }
}

#region Particula de sangue

///==================================================
/// Transforma uma partícula em uma decal permanente
///==================================================

function scr_blood_particle_stamp(_part)
{
    with (_part)
    {
        var _sx = image_xscale;
        var _sy = image_yscale;

        switch (stamp_mode)
        {
            case BLOOD_STAMP_SCALE.CUSTOM:

                _sx = stamp_scale_x;
                _sy = stamp_scale_y;

            break;

            case BLOOD_STAMP_SCALE.RANDOM:

                _sx = random_range(0.8, 1.4);
                _sy = random_range(0.8, 1.4);

            break;
        }
		
		//==================================================
		// Splash Automático
		//==================================================

		if (speed > 8)
		{
		    _sx *= 1.8;
		    _sy *= 0.8;
		}

        scr_blood_stamp(
            x,
            y,
            stamp_sprite,
            _sx,
            _sy,
            image_angle,
            stamp_alpha,
            stamp_color
        );
    }
}

#endregion

