#region Contextos do Cursor (enum)

// Contextos do cursor
enum CURSOR_CONTEXT
{
    DEFAULT,

    ATTACK,

    PICKUP,

    TEXT,

    DISABLED,

    LOADING,
	
	INFO
}

#endregion

#region Núcleo do Cursor

/// @function cursor_get()
/// @description Retorna a instância do cursor.
function cursor_get()
{
    return instance_find(obj_cursor, 0);
}

//Mostrar
function cursor_show()
{
    var cursor = cursor_get();

    if (cursor != noone)
    {
        cursor.visible = true;
    }
}

//Esconder
function cursor_hide()
{
    var cursor = cursor_get();

    if (cursor != noone)
    {
        cursor.visible = false;
    }
}

//Trocar sprite
function cursor_set_sprite(_sprite)
{
    var cursor = cursor_get();

    if (cursor == noone)
    {
        return;
    }

    if (cursor.target_sprite == _sprite)
    {
        return;
    }

    cursor.target_sprite = _sprite;

    cursor.sprite_index = _sprite;
    cursor.image_index = 0;
}

#endregion

#region Visual Básico (scale / angle / alpha / blend)

//Mudar escala
function cursor_set_scale(_scale)
{
    var cursor = cursor_get();

    if(cursor == noone)
        return;

    cursor.target_scale = _scale;
}

//Rotacionar
function cursor_set_angle(_angle)
{
    var cursor = cursor_get();

    if(cursor == noone)
        return;

    cursor.target_angle = _angle;
}

//Transparência
function cursor_set_alpha(_alpha)
{
    var cursor = cursor_get();

    if(cursor == noone)
        return;

    cursor.target_alpha = clamp(_alpha,0,1);
}

//Cor
function cursor_set_blend(_color)
{
    var cursor = cursor_get();

    if(cursor == noone)
        return;

    cursor.target_color = _color;
}

//Resetar visual
function cursor_reset_visual()
{
    var cursor = cursor_get();

    if(cursor == noone)
        return;

    cursor.target_scale = 1;

    cursor.target_angle = 0;

    cursor.target_alpha = 1;

    cursor.target_color = c_white;
}

#endregion

#region API de efeitos

function cursor_effects_init()
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    cursor.effects_enabled = true;

    cursor.hover_float_enabled = false;
    cursor.hover_float = 0;

    cursor.bounce_enabled = false;
    cursor.bounce = 0;

    cursor.shake_enabled = false;
    cursor.shake = 0;

    cursor.flash_enabled = false;
    cursor.flash = 0;

    cursor.trail_enabled = true;
    cursor.trail = [];

    cursor.pulse_enabled = false;
    cursor.pulse_speed = 0.25;
    cursor.pulse_strength = 0.15;
    cursor.pulse_time = 0;

    cursor.spin_enabled = false;
    cursor.spin_speed = 6;

}

#region Instantâneos

/// @function cursor_pop(_force)
function cursor_pop(_force = 0.20)
{
    var cursor = cursor_get();

    if (cursor == noone) return;
    if (!cursor.effects_enabled) return;
    if (!cursor.bounce_enabled) return;

    cursor.bounce = max(
        cursor.bounce,
        _force
    );
}

/// @function cursor_shake(_force)
function cursor_shake(_force = 4)
{
    var cursor = cursor_get();

    if (cursor == noone) return;
    if (!cursor.effects_enabled) return;
    if (!cursor.shake_enabled) return;

    cursor.shake = max(
        cursor.shake,
        _force
    );
}

/// @function cursor_flash(_strength)
function cursor_flash(_strength = 1)
{
    var cursor = cursor_get();

    if (cursor == noone) return;
    if (!cursor.effects_enabled) return;
    if (!cursor.flash_enabled) return;

    cursor.flash = max(
        cursor.flash,
        _strength
    );
}

#endregion

#region Contínuos

/// @function cursor_set_hover_float(_enabled)
function cursor_set_hover_float(_enabled)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    cursor.hover_float_enabled = _enabled;
}

/// @function cursor_set_trail(_enabled)
function cursor_set_trail(_enabled)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    cursor.trail_enabled = _enabled;
}

/// @function cursor_set_bounce(_enabled)
function cursor_set_bounce(_enabled)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    cursor.bounce_enabled = _enabled;
}

/// @function cursor_set_shake(_enabled)
function cursor_set_shake(_enabled)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    cursor.shake_enabled = _enabled;
}

/// @function cursor_set_flash(_enabled)
function cursor_set_flash(_enabled)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    cursor.flash_enabled = _enabled;
}

#endregion

/// @function cursor_enable_all_effects(_enabled)
function cursor_enable_all_effects(_enabled)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    cursor.effects_enabled = _enabled;

    cursor.hover_float_enabled = _enabled;
    cursor.bounce_enabled = _enabled;
    cursor.shake_enabled = _enabled;
    cursor.flash_enabled = _enabled;
    cursor.trail_enabled = _enabled;

    cursor.pulse_enabled = _enabled;
    cursor.spin_enabled = _enabled;
}

#endregion

#region Motor Interno dos Efeitos

// @function cursor_effects_update()

function cursor_effects_update()
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    if (!cursor.effects_enabled)
        return;

    //----------------------------------------
    // Pulse
    //----------------------------------------

    if (cursor.pulse_enabled)
    {
        cursor.pulse_time += cursor.pulse_speed;

        cursor.target_scale =
            1 +
            sin(cursor.pulse_time) *
            cursor.pulse_strength;
    }
    else
    {
        cursor.target_scale = 1;
    }

    //----------------------------------------
    // Spin
    //----------------------------------------

    if (cursor.spin_enabled)
    {
        cursor.target_angle += cursor.spin_speed;
    }

    //----------------------------------------
    // Hover Float
    //----------------------------------------

    if (cursor.hover_float_enabled)
    {
        cursor.hover_float += 0.20;

        if (cursor.hover_float >= 360)
        {
            cursor.hover_float -= 360;
        }
    }

    //----------------------------------------
    // Bounce
    //----------------------------------------

    if (cursor.bounce_enabled)
    {
        cursor.bounce = scr_damp(
            cursor.bounce,
            0,
            0.20
        );

        if (abs(cursor.bounce) < 0.001)
        {
            cursor.bounce = 0;
        }
    }

    //----------------------------------------
    // Shake
    //----------------------------------------

    if (cursor.shake_enabled)
    {
        cursor.shake = scr_damp(
            cursor.shake,
            0,
            0.18
        );

        if (cursor.shake < 0.05)
        {
            cursor.shake = 0;
        }
    }

    //----------------------------------------
    // Flash
    //----------------------------------------

    if (cursor.flash_enabled)
    {
        cursor.flash = scr_damp(
            cursor.flash,
            0,
            0.15
        );

        if (cursor.flash < 0.01)
        {
            cursor.flash = 0;
        }
    }

    //----------------------------------------
    // Trail
    //----------------------------------------

    if (cursor.trail_enabled)
    {
        array_push(
            cursor.trail,
            {
                x : cursor.x,
                y : cursor.y,
                alpha : cursor.draw_alpha
            }
        );

        if (array_length(cursor.trail) > 8)
        {
            array_delete(cursor.trail, 0, 1);
        }
    }

    //----------------------------------------
    // Suavização
    //----------------------------------------

    cursor.draw_scale = scr_damp(
        cursor.draw_scale,
        cursor.target_scale,
        cursor.smooth_scale
    );

    cursor.draw_alpha = scr_damp(
        cursor.draw_alpha,
        cursor.target_alpha,
        cursor.smooth_alpha
    );

    cursor.draw_angle = scr_damp(
        cursor.draw_angle,
        cursor.target_angle,
        cursor.smooth_angle
    );
}

/// @function cursor_effects_get_draw_data()

function cursor_effects_get_draw_data()
{
    var cursor = cursor_get();

    if (cursor == noone)
        return undefined;

    var data = {};

    //--------------------------------

    var xx = cursor.x;

    var yy = cursor.y;

    //--------------------------------

    if(cursor.hover_float_enabled)
    {
        yy += sin(cursor.hover_float) * 2;
    }

    //--------------------------------

    if(cursor.shake > 0)
    {
        xx += random_range(-cursor.shake,cursor.shake);
        yy += random_range(-cursor.shake,cursor.shake);
    }

    //--------------------------------

    data.x = xx;

    data.y = yy;

    data.scale = cursor.draw_scale + cursor.bounce;

    data.angle = cursor.draw_angle;

    data.alpha = cursor.draw_alpha;

    data.color = merge_color(
        cursor.target_color,
        c_white,
        cursor.flash
    );

    return data;
}

#endregion

#region Desenho dos efeitos

/// @function cursor_effects_draw()

function cursor_effects_draw()
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    //----------------------------------------
    // Dados preparados pelo motor
    //----------------------------------------

    var data =
        cursor_effects_get_draw_data();

    if (is_undefined(data))
        return;

    //----------------------------------------
    // Trail
    //----------------------------------------

    if (cursor.trail_enabled)
    {
        cursor_draw_trail();
    }

    //----------------------------------------
    // Cursor principal
    //----------------------------------------

    draw_sprite_ext(

        cursor.sprite_index,

        cursor.image_index,

        data.x,

        data.y,

        data.scale,

        data.scale,

        data.angle,

        data.color,

        data.alpha

    );
}

/// @function cursor_draw_trail()

function cursor_draw_trail()
{
    var cursor = cursor_get();

    if(cursor == noone)
        return;

    var len = array_length(cursor.trail);

    if(len <= 0)
        return;

    for(var i = 0; i < len; i++)
    {
        var t = cursor.trail[i];

        var alpha =
            (i / len) * 0.35;

        draw_sprite_ext(

            cursor.sprite_index,

            cursor.image_index,

            t.x,

            t.y,

            cursor.draw_scale,

            cursor.draw_scale,

            cursor.draw_angle,

            cursor.target_color,

            alpha

        );
    }
}

#endregion

#region Contextos

///==================================================
/// INTERNA DO PACKAGE
/// Não utilizar diretamente.
///==================================================
function cursor_set_context(_context)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    if (cursor.cursor_context == _context)
        return;

    cursor.cursor_previous_context = cursor.cursor_context;
    cursor.cursor_context = _context;

    var data = cursor_get_context_data(_context);

    if (is_undefined(data))
        return;

    //------------------------------------------------
    // Sprite
    //------------------------------------------------

    cursor_set_sprite(data.sprite);

    //------------------------------------------------
    // Escala
    //------------------------------------------------

    cursor_set_scale(data.scale);

    //------------------------------------------------
    // Rotação
    //------------------------------------------------

    cursor_set_angle(data.angle);

    //------------------------------------------------
    // Alpha
    //------------------------------------------------

    cursor_set_alpha(data.alpha);

    //------------------------------------------------
    // Cor
    //------------------------------------------------

    cursor_set_blend(data.blend);

    //------------------------------------------------
    // Pulse
    //------------------------------------------------

    cursor_set_pulse(
        data.pulse,
        data.pulse_speed,
        data.pulse_strength
    );

    //------------------------------------------------
    // Spin
    //------------------------------------------------

    cursor_set_spin(
        data.spin,
        data.spin_speed
    );
}

/// @function cursor_set_pulse(_enabled,_speed,_strength)
function cursor_set_pulse(
    _enabled,
    _speed = 0.25,
    _strength = 0.15
)
{
    var cursor = cursor_get();

    if(cursor == noone)
        return;

    cursor.pulse_enabled = _enabled;

    if(!_enabled)
    {
        cursor.pulse_time = 0;
        return;
    }

    cursor.pulse_speed = _speed;
    cursor.pulse_strength = _strength;
}

/// @function cursor_set_spin(_enabled,_speed)
function cursor_set_spin(
    _enabled,
    _speed = 4
)
{
    var cursor = cursor_get();

    if(cursor == noone)
        return;

    cursor.spin_enabled = _enabled;

    if(!_enabled)
        return;

    cursor.spin_speed = _speed;
}

/// @function cursor_get_context()
function cursor_get_context()
{
    var cursor = cursor_get();

    if (cursor == noone)
        return CURSOR_CONTEXT.DEFAULT;

    return cursor.cursor_context;
}

/// @function cursor_reset_context()
function cursor_reset_context()
{
    cursor_set_context(CURSOR_CONTEXT.DEFAULT);
}

/// @function cursor_register_context(_context, _data)
function cursor_register_context(_context, _data)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    var key = string(_context);

    cursor.context_registry[$ key] = _data;
}

/// @function cursor_get_context_data(_context)
function cursor_get_context_data(_context)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return undefined;

    var key = string(_context);

    if (!variable_struct_exists(cursor.context_registry, key))
        return undefined;

    return cursor.context_registry[$ key];
}

/// @function cursor_get_context_sprite(_context)
function cursor_get_context_sprite(_context)
{
    var data = cursor_get_context_data(_context);

    if (is_undefined(data))
        return spr_cursor_padrao;

    return data.sprite;
}

/// @function cursor_register_defaults()
function cursor_register_defaults()
{
	cursor_register_context(
	CURSOR_CONTEXT.DEFAULT,
	{
	    sprite : spr_cursor_padrao,

	    priority : 0,

	    scale : 1,

	    angle : 0,

	    alpha : 1,

	    blend : c_white,

	    pulse : false,
	    pulse_speed : 0.25,
	    pulse_strength : 0.15,

	    spin : true,
	    spin_speed : 4
	});

	cursor_register_context(
	CURSOR_CONTEXT.PICKUP,
	{
	    sprite : spr_cursor_pegar,

	    priority : 20,

	    scale : 1.08,

	    angle : 0,

	    alpha : 1,

	    blend : c_white,

	    pulse : false,

	    pulse_speed : 0.25,

	    pulse_strength : 0.15,

	    spin : false,

	    spin_speed : 0
	});

	cursor_register_context(
	CURSOR_CONTEXT.ATTACK,
	{
	    sprite : spr_cursor_ataque,

	    priority : 50,

	    scale : 1.15,

	    angle : 0,

	    alpha : 1,

	    blend : c_white,

	    pulse : true,

	    pulse_speed : 0.40,

	    pulse_strength : 0.12,

	    spin : false,

	    spin_speed : 0
	});

	cursor_register_context(
	CURSOR_CONTEXT.TEXT,
	{
	    sprite : spr_cursor_texto,

	    priority : 30,

	    scale : 1,

	    angle : 0,

	    alpha : 1,

	    blend : c_white,

	    pulse : true,

	    pulse_speed : 0.18,

	    pulse_strength : 0.05,

	    spin : false,

	    spin_speed : 0
	});
	
	cursor_register_context(
	CURSOR_CONTEXT.DISABLED,
	{
	    sprite : spr_cursor_proibido,

	    priority : 100,

	    scale : 1,

	    angle : 0,

	    alpha : 0.75,

	    blend : c_gray,

	    pulse : false,

	    pulse_speed : 0.25,

	    pulse_strength : 0.15,

	    spin : false,

	    spin_speed : 0
	});

	cursor_register_context(
	CURSOR_CONTEXT.LOADING,
	{
	    sprite : spr_cursor_loading,

	    priority : 200,

	    scale : 1,

	    angle : 0,

	    alpha : 1,

	    blend : c_white,

	    pulse : false,

	    pulse_speed : 0,

	    pulse_strength : 0,

	    spin : true,

	    spin_speed : 8
	});
	
	cursor_register_context(
	CURSOR_CONTEXT.INFO,
	{
	    sprite : spr_cursor_info,

	    priority : 30,

	    scale : 1,

	    angle : 0,

	    alpha : 1,

	    blend : c_white,

	    pulse : true,

	    pulse_speed : 0.18,

	    pulse_strength : 0.05,

	    spin : false,

	    spin_speed : 0
	});
}

// Ativando um contexto
/// @function cursor_push_context(_context)
function cursor_push_context(_context)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    if (array_contains(cursor.active_contexts, _context))
        return;

    array_push(cursor.active_contexts, _context);

    cursor_update_context();
}

// Removendo um contexto
/// @function cursor_pop_context(_context)
function cursor_pop_context(_context)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    var len = array_length(cursor.active_contexts);

    for (var i = len - 1; i >= 0; i--)
    {
        if (cursor.active_contexts[i] == _context)
        {
            array_delete(cursor.active_contexts, i, 1);
            break;
        }
    }

    if (array_length(cursor.active_contexts) <= 0)
    {
        array_push(cursor.active_contexts, CURSOR_CONTEXT.DEFAULT);
    }

    cursor_update_context();
}

// Limpando tudo
/// @function cursor_clear_contexts()
function cursor_clear_contexts()
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    cursor.active_contexts = [];

    array_push(
        cursor.active_contexts,
        CURSOR_CONTEXT.DEFAULT
    );

    cursor_update_context();
}

// Descobrindo qual contexto vence
/// @function cursor_update_context()
function cursor_update_context()
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    var best_context = CURSOR_CONTEXT.DEFAULT;
    var best_priority = -999999;

    // Contextos permanentes
    var len = array_length(cursor.active_contexts);

    for (var i = 0; i < len; i++)
    {
        var context = cursor.active_contexts[i];

        var data = cursor_get_context_data(context);

        if (is_undefined(data))
            continue;

        if (data.priority > best_priority)
        {
            best_priority = data.priority;
            best_context = context;
        }
    }

    // Hover
    var hover_data =
        cursor_get_context_data(cursor.hover_context);

    if (!is_undefined(hover_data))
    {
        if (hover_data.priority > best_priority)
        {
            best_context = cursor.hover_context;
        }
    }

    cursor_set_context(best_context);
	
}

#endregion

#region Hover

function cursor_update_hover()
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    cursor.cursor_previous_target = cursor.cursor_target;
    cursor.cursor_target = noone;
    cursor.hover_context = CURSOR_CONTEXT.DEFAULT;

    var best_priority = -999999;

    var len = array_length(cursor.interactive_objects);

    for (var i = 0; i < len; i++)
    {
        var inst = cursor.interactive_objects[i];

        if (!instance_exists(inst))
            continue;

        if (!cursor_place_meeting(inst))
            continue;

        var data = cursor_get_context_data(inst.cursor_context);

        if (is_undefined(data))
            continue;

        if (data.priority > best_priority)
        {
            best_priority = data.priority;

            cursor.cursor_target = inst;
            cursor.hover_context = inst.cursor_context;
        }
    }

    cursor_update_context();
	
	cursor_dispatch_hover();
}

// Consultando o alvo
/// @function cursor_get_target()
function cursor_get_target()
{
    var cursor = cursor_get();

    if (cursor == noone)
        return noone;

    return cursor.cursor_target;
}

// Verificando hover
/// @function cursor_is_hovering()
function cursor_is_hovering()
{
    return cursor_get_target() != noone;
}

// Hover de um objeto específico
/// @function cursor_is_hovering_instance(_instance)
function cursor_is_hovering_instance(_instance)
{
    return cursor_get_target() == _instance;
}

/// @function cursor_set_interaction(_context)
function cursor_set_interaction(_context)
{
    cursor_context = _context;

	if (!variable_instance_exists(id, "cursor_on_enter"))
    cursor_on_enter = function(_cursor){};

	if (!variable_instance_exists(id, "cursor_on_exit"))
	    cursor_on_exit = function(_cursor){};

	if (!variable_instance_exists(id, "cursor_on_hover"))
	    cursor_on_hover = function(_cursor){};
		
	if (!variable_instance_exists(id, "cursor_on_left_click"))
	    cursor_on_left_click = function(_cursor){};

	if (!variable_instance_exists(id, "cursor_on_right_click"))
	    cursor_on_right_click = function(_cursor){};

    cursor_register_instance(id);
}

/// @function cursor_clear_hover()
/// @description Remove o contexto de hover desta instância.
function cursor_clear_hover()
{
    if (variable_instance_exists(id, "cursor_context"))
    {
        variable_instance_remove(id, "cursor_context");
    }
}

/// @function cursor_place_meeting(_object)
function cursor_place_meeting(_object)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return false;
	
	/*
	var _zoom_effect = 1;
	
	if(instance_exists(obj_camera)){
		_zoom_effect = obj_camera.zoom_effect;
	}

    var xx = cursor.x * _zoom_effect + camera_get_view_x(view_camera[0]);
    var yy = cursor.y * _zoom_effect + camera_get_view_y(view_camera[0]);
	*/
	
	var xx = global.x_cursor;
	var yy = global.y_cursor;

    return place_meeting(xx, yy, _object);
}

/// @function cursor_register_instance(_instance)
function cursor_register_instance(_instance)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    if (array_contains(cursor.interactive_objects, _instance))
        return;

    array_push(cursor.interactive_objects, _instance);
}

/// @function cursor_unregister_instance(_instance)
function cursor_unregister_instance(_instance)
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    var len = array_length(cursor.interactive_objects);

    for (var i = len - 1; i >= 0; i--)
    {
        if (cursor.interactive_objects[i] == _instance)
        {
            array_delete(cursor.interactive_objects, i, 1);
            break;
        }
    }
}

/// @function cursor_dispatch_hover()
function cursor_dispatch_hover()
{
    var cursor = cursor_get();

    if (cursor == noone)
        return;

    //---------------------------------------
    // Saiu de um objeto
    //---------------------------------------

    if (cursor.cursor_previous_target != cursor.cursor_target)
    {
        if (instance_exists(cursor.cursor_previous_target))
        {
            var previous = cursor.cursor_previous_target;

            with (previous)
            {
                if (is_callable(cursor_on_exit))
                {
                    cursor_on_exit(cursor);
                }
            }
        }
    }

    //---------------------------------------
    // Entrou em um objeto
    //---------------------------------------

    if (cursor.cursor_previous_target != cursor.cursor_target)
    {
        if (instance_exists(cursor.cursor_target))
        {
            var target = cursor.cursor_target;

            with (target)
            {
                if (is_callable(cursor_on_enter))
                {
                    cursor_on_enter(cursor);
                }
            }
        }
    }

    //---------------------------------------
    // Hover contínuo
    //---------------------------------------

    if (instance_exists(cursor.cursor_target))
    {
        var target = cursor.cursor_target;

        with (target)
        {
            if (is_callable(cursor_on_hover))
            {
                cursor_on_hover(cursor);
            }
        }
    }
}

#endregion