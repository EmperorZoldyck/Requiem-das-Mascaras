///==================================================
/// Module_ParticleManager
/// Streams
///==================================================

///==================================================
/// Inicia um Stream
///==================================================

function particle_stream_start(
    _emitter,
    _particle,
    _amount)
{
    if (!particle_system_exists())
        return;

	if (_amount > global.particle_max_stream)
	{
	    particle_debug_message(
	        "Stream acima do limite (" +
	        string(_amount) + ")."
	    );

	    _amount = global.particle_max_stream;
	}

    part_emitter_stream(
        particle_system_get(),
        _emitter,
        particle_get_index(_particle),
        _amount
    );
}

///==================================================
/// Para de emitir
///==================================================

function particle_stream_stop(
    _emitter,
    _particle)
{
    if (!particle_system_exists())
        return;

    part_emitter_stream(
        particle_system_get(),
        _emitter,
        particle_get_index(_particle),
        0
    );
}

///==================================================
/// Pausa um Stream
///==================================================

function particle_stream_pause(
    _emitter,
    _particle)
{
    particle_stream_stop(
        _emitter,
        _particle
    );
}

///==================================================
/// Continua um Stream
///==================================================

function particle_stream_resume(
    _emitter,
    _particle,
    _amount)
{
    particle_stream_start(
        _emitter,
        _particle,
        _amount
    );
}

///==================================================
/// Altera a taxa
///==================================================

function particle_stream_set_rate(
    _emitter,
    _particle,
    _amount)
{
    if (!particle_system_exists())
        return;

	if (_amount > global.particle_max_stream)
	{
	    particle_debug_message(
	        "Stream acima do limite (" +
	        string(_amount) + ")."
	    );

	    _amount = global.particle_max_stream;
	}

    part_emitter_stream(
        particle_system_get(),
        _emitter,
        particle_get_index(_particle),
        _amount
    );
}

