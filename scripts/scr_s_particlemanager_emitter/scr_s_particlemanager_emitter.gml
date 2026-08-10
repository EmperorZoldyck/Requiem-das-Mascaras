///==================================================
/// Module_ParticleManager
/// Emitters
///==================================================

///==================================================
/// Cria um emitter
///==================================================

function particle_emitter_create()
{
    if (!particle_system_exists())
        return -1;

    return part_emitter_create(
        particle_system_get()
    );
}

///==================================================
/// Destrói um emitter
///==================================================

function particle_emitter_destroy(_emitter)
{
    if (!particle_system_exists())
        return;

	if (!particle_emitter_valid(_emitter))
        return;

    part_emitter_clear(
        particle_system_get(),
        _emitter
    );

    part_emitter_destroy(
        particle_system_get(),
        _emitter
    );
}

///==================================================
/// Ativa ou desativa
///==================================================

function particle_emitter_enable(
    _emitter,
    _enable)
{
    if (!particle_system_exists())
        return;

    part_emitter_enable(
        particle_system_get(),
        _emitter,
        _enable
    );
}

///==================================================
/// Região retangular
///==================================================

function particle_emitter_region(
    _emitter,
    _left,
    _top,
    _right,
    _bottom,
    _shape = ps_shape_rectangle,
    _distribution = ps_distr_linear)
{
    if (!particle_system_exists())
        return;

    part_emitter_region(
        particle_system_get(),
        _emitter,
        _left,
        _right,
        _top,
        _bottom,
        _shape,
        _distribution
    );
}

///==================================================
/// Região baseada em um centro
///==================================================

function particle_emitter_region_center(
    _emitter,
    _x,
    _y,
    _width,
    _height,
    _shape = ps_shape_rectangle,
    _distribution = ps_distr_linear)
{
    var _hw = _width * 0.5;
    var _hh = _height * 0.5;

    particle_emitter_region(
        _emitter,
        _x - _hw,
        _y - _hh,
        _x + _hw,
        _y + _hh,
        _shape,
        _distribution
    );
}

///==================================================
/// Burst usando emitter
///==================================================

function particle_emitter_burst(
    _emitter,
    _particle,
    _amount)
{
    if (!particle_system_exists())
        return;

    part_emitter_burst(
        particle_system_get(),
        _emitter,
        particle_get_index(_particle),
        _amount
    );
}

