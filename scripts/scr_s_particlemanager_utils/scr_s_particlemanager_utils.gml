///==================================================
/// Module_ParticleManager
/// Utils
///==================================================

function particle_system_get()
{
    return global.particle_system;
}



function particle_system_exists()
{
    return (
        variable_global_exists("particle_system")
        && global.particle_system != -1
    );
}



function particle_debug_enable(_enable)
{
    global.particle_debug = _enable;
}

///==================================================
/// Ativa Debug
///==================================================

function particle_set_debug(_enable)
{
    global.particle_debug = _enable;
}

///==================================================
/// Limites
///==================================================

function particle_set_limits(
    _burst,
    _stream)
{
    global.particle_max_burst = _burst;
    global.particle_max_stream = _stream;
}

///==================================================
/// Mensagens de Debug
///==================================================

function particle_debug_message(_text)
{
    if (!global.particle_debug)
        return;

    show_debug_message(
        "[ParticleManager] " + string(_text)
    );
}

///==================================================
/// Verifica Emitter
///==================================================

function particle_emitter_valid(_emitter)
{
    return (_emitter != -1);
}

