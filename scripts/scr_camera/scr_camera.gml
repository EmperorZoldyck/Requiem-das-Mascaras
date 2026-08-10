/// ENUMS DA CÂMERA
enum CAMERA_MODE
{
    PLAYER,
    FOCUS
}

/// @function camera_set_target(_target)
/// @description Define quem a câmera deve seguir
function camera_set_target(_target)
{
    with (obj_camera)
    {
        alvo_camera = _target;
    }
}

/// @function camera_shake(_valor)
/// @description Aplica tremor na câmera
function camera_shake(_valor)
{
    with (obj_camera)
    {
        // Mantém sempre o maior valor
        shake = max(shake, _valor);
    }
}

/// @function camera_zoom(_zoom)
/// @description Define o zoom desejado
function camera_zoom(_zoom)
{
    with (obj_camera)
    {
        zoom_effect = _zoom;
    }
}

/// @function camera_mouse_look(_valor)
/// @description Altera intensidade do mouse look
function camera_mouse_look(_valor)
{
    with (obj_camera)
    {
        mouse_look_target = _valor;
    }
}

/// @function camera_pulse(_zoom, _shake)
/// @description Efeito rápido de impacto
function camera_pulse(_zoom, _shake)
{
    camera_zoom(_zoom);
    camera_shake(_shake);

    with (obj_camera)
    {
        alarm[0] = 10;
    }
}

/// @function camera_focus_between(_alvo_a, _alvo_b)
/// @description Faz a câmera enquadrar dois alvos
function camera_focus_between(_alvo_a, _alvo_b)
{
    with (obj_camera)
    {
        camera_mode = CAMERA_MODE.FOCUS;

        focus_a = _alvo_a;
        focus_b = _alvo_b;

        // reduz um pouco o mouse look
        mouse_look_target = 6;
    }
}

/// @function camera_focus_clear()
/// @description Retorna ao modo padrão
function camera_focus_clear()
{
    with (obj_camera)
    {
        camera_mode = CAMERA_MODE.PLAYER;

        focus_a = noone;
        focus_b = noone;

        mouse_look_target = 12;
    }
}

/// @function camera_use_bounds(_valor)
/// @description Liga ou desliga os limites da room
function camera_use_bounds(_valor)
{
    with(obj_camera)
    {
        camera_use_room_bounds = _valor;
    }
}

/// @function camera_debug()
/// @description Comandos de debug da câmera
function camera_debug()
{
    // Sai imediatamente se debug estiver desligado
    if (!DEBUG_MODE)
        return;

    //---------------------------------
    // SHAKE
    //---------------------------------

    if (keyboard_check_pressed(ord("E")))
    {
        camera_shake(8);
    }

    //---------------------------------
    // PULSE
    //---------------------------------

    if (keyboard_check_pressed(ord("J")))
    {
        camera_pulse(0.85, 8);
    }

    //---------------------------------
    // ZOOM OUT
    //---------------------------------

    if (keyboard_check_pressed(ord("K")))
    {
        camera_zoom(0.7);
    }

    //---------------------------------
    // ZOOM NORMAL
    //---------------------------------

    if (keyboard_check_pressed(ord("L")))
    {
        camera_zoom(1);
    }

    //---------------------------------
    // TESTE DE FULLSCREEN
    //---------------------------------

    
}

