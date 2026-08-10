///==================================================
/// Movimento por contato
///==================================================

if(instance_exists(obj_inimigo_especial_02)){
	if(place_meeting(x, y, obj_inimigo_especial_02)){
		particle_burst(PARTICLE.KNOCK_BOMBA, x + irandom_range(3, -3), y, irandom_range(8,12));
		instance_destroy(id);
	}
}

target_touch_offset = 0;

if (is_array(global.foliage_affectors))
{
    var _count = array_length(global.foliage_affectors);

    for (var i = 0; i < _count; i++)
    {
        var _affector = global.foliage_affectors[i];

        //------------------------------------------------
        // Limpeza automática
        //------------------------------------------------

        if (!instance_exists(_affector))
        {
            array_delete(global.foliage_affectors, i, 1);

            i--;
            _count--;

            continue;
        }

        //------------------------------------------------
        // Região ativa
        //------------------------------------------------

        var _left = bbox_left;
        var _right = bbox_right;

        var _top = bbox_bottom - collision_height;

        var _bottom = bbox_bottom;

        var _px = clamp(_affector.x, _left, _right);

        var _py = clamp(_affector.y, _top, _bottom);

        var _dist = point_distance(
            _affector.x,
            _affector.y,
            _px,
            _py
        );

        if (_dist > affect_radius)
            continue;

        //------------------------------------------------
        // Intensidade
        //------------------------------------------------

        var _strength = 1 - (_dist / affect_radius);

        _strength = power(
            _strength,
            touch_falloff
        );

        //------------------------------------------------
        // Direção
        //------------------------------------------------

        var _dir = sign(
            x - _affector.x
        );

        //------------------------------------------------
        // Offset
        //------------------------------------------------

        target_touch_offset +=
        (
            _dir
            *
            touch_strength
            *
            _strength
        )
        /
        max(0.001, foliage_weight);
    }
}

///==================================================
/// Limites
///==================================================

target_touch_offset =
clamp(
    target_touch_offset,
    -max_bend,
    max_bend
);

///==================================================
/// Suavização
///==================================================

touch_offset =
scr_damp(
    touch_offset,
    target_touch_offset,
    return_speed
);

///==================================================
/// Movimento do vento
///==================================================

if (instance_exists(obj_foliage_manager))
{
    var _manager = instance_find(obj_foliage_manager, 0);

    var _target =

    sin(
        (_manager.wind_time * wind_speed_random)
        +
        wind_phase
    )

    *

    _manager.wind_final_strength

    *

    wind_multiplier

    *

    wind_amount

    *

    _manager.wind_direction;

    wind_offset =
    scr_damp(
        wind_offset,
        _target,
        0.18
    );
}

///==================================================
/// Resultado final
///==================================================

final_offset =
touch_offset
+
wind_offset;