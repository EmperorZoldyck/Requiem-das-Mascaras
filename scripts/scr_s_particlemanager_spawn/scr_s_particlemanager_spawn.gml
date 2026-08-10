///==================================================
/// Module_ParticleManager
/// Burst API
///==================================================

enum PARTICLE
{
	EXP_IRA,
    EXP_MISERICORDIA,
	EXP_OBSESSAO,
	EXP_VINGANCA,
	EXP_ROCHA,
	EXP_INIMIGO_BOMBA,
	SMOKER_P,
	EXP_INIMIGO,
	EXP_INIMIGO_ESPECIAL,
	EXP_P,
	NASC_BOMBA,
	KNOCK_BOMBA
}


///==================================================
/// Module_ParticleManager
/// Spawn
///==================================================

function particle_get_index(_particle)
{
    return _particle;
}

///==================================================
/// Cria UMA partícula
///==================================================

function particle_spawn(_particle, _x, _y)
{
    if (!particle_system_exists())
        return;

    part_particles_create(
        particle_system_get(),
        _x,
        _y,
        particle_get_index(_particle),
        1
    );
}

///==================================================
/// Cria várias partículas
///==================================================

function particle_burst(
    _particle,
    _x,
    _y,
    _amount)
{
    if (!particle_system_exists())
        return;

    if (_amount <= 0)
        return;

	if (_amount > global.particle_max_burst)
	{
	    particle_debug_message(
	        "Burst acima do limite (" +
	        string(_amount) + ")."

	    );

	    _amount = global.particle_max_burst;
	}

    part_particles_create(
        particle_system_get(),
        _x,
        _y,
        particle_get_index(_particle),
        _amount
    );
}

///==================================================
/// Burst na posição de uma instância
///==================================================

function particle_burst_object(
    _particle,
    _instance,
    _amount)
{
    if (!instance_exists(_instance))
        return;

    particle_burst(
        _particle,
        _instance.x,
        _instance.y,
        _amount
    );
}

///==================================================
/// Uma partícula na posição da instância
///==================================================

function particle_spawn_object(
    _particle,
    _instance)
{
    if (!instance_exists(_instance))
        return;

    particle_spawn(
        _particle,
        _instance.x,
        _instance.y
    );
}


