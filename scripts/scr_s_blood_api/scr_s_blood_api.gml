///==================================================
/// Configura uma partícula recém criada
///
/// @param particle
/// @param direction
/// @param spread
/// @param speed_min
/// @param speed_max
///==================================================

function scr_blood_particle_setup(
    _particle,
    _direction,
    _spread,
    _speed_min,
    _speed_max
)
{
    with (_particle)
    {
        base_direction = _direction;

        spread = _spread;

        direction =
            base_direction +
            random_range(
                -spread * 0.5,
                 spread * 0.5
            );

        speed = random_range(
            _speed_min,
            _speed_max
        );
    }
}

///==================================================
/// Emite partículas de sangue
///==================================================

function blood_emit(
    _x,
    _y,
    _amount,
    _direction = 0,
    _spread = 360,
    _speed_min = 4,
    _speed_max = 10
)
{
	if (!instance_exists(obj_blood_manager)) return;
	
	var _free =
	obj_blood_manager.max_particles -
	instance_number(obj_part_blood);

	_amount = min(_amount, _free);

	// Limite de partículas
	if (_amount <= 0)
	    return;
	
    repeat (_amount)
    {
        var p = instance_create_layer(
            _x,
            _y,
            "Blood_Particles",
            obj_part_blood
        );

        scr_blood_particle_setup(
            p,
            _direction,
            _spread,
            _speed_min,
            _speed_max
        );
    }
}

///==================================================
/// Sangue ao receber dano
///==================================================

function blood_hit(
    _x,
    _y
)
{
    blood_emit(
        _x,
        _y,
        irandom_range(6,10),
        random(360),
        120,
        3,
        7
    );
}

///==================================================
/// Sangue de um golpe
///==================================================

function blood_slash(
    _x,
    _y,
    _direction
)
{
    blood_emit(
        _x,
        _y,
        irandom_range(12,18),
        _direction,
        50,
        6,
        12
    );
}

///==================================================
/// Explosão
///==================================================

function blood_explosion(
    _x,
    _y
)
{
    blood_emit(
        _x,
        _y,
        40,
        random(360),
        360,
        8,
        18
    );
}

///==================================================
/// Gota de sangue
///==================================================

function blood_drop(
    _x,
    _y
)
{
    blood_emit(
        _x,
        _y,
        1,
        270,
        15,
        2,
        4
    );
}

///==================================================
/// Poça de sangue
///==================================================

function blood_pool(
    _x,
    _y
)
{
    repeat (30)
    {
        scr_blood_stamp(
            _x + random_range(-18,18),
            _y + random_range(-18,18),
            spr_part_blood_01,
            random_range(0.60,1.10),
            random_range(0.60,1.10),
            random(360),
            random_range(0.80,1.00),
            c_white
        );
    }
}

///==================================================
/// Limpa toda a Surface
///==================================================

function blood_clear()
{
    if (!instance_exists(obj_blood_manager))
        exit;

    with (obj_blood_manager)
    {
        if (surface_exists(surface_blood))
        {
            surface_set_target(surface_blood);

            draw_clear_alpha(c_black,0);

            surface_reset_target();
        }
    }
}

