///==================================================
/// Module_ParticleManager
/// Core
///==================================================

function scr_particle_init()
{
    //------------------------------------------------
    // Evita criar dois sistemas
    //------------------------------------------------

    if (variable_global_exists("particle_system"))
    {
        if (global.particle_system != -1)
            return;
    }

    //------------------------------------------------
    // Sistema principal
    //------------------------------------------------

    global.particle_system = part_system_create(ps_game);

    //------------------------------------------------
    // Depth padrão
    //------------------------------------------------

    part_system_depth(global.particle_system, 750);

    //------------------------------------------------
    // Flags internas
    //------------------------------------------------

    global.particle_debug = false;
	
	//------------------------------------------------
	/// Configurações padrão
	//------------------------------------------------

	global.particle_debug = false;

	// Máximo permitido em um Burst
	global.particle_max_burst = 200;

	// Máximo permitido para Stream
	global.particle_max_stream = 25;
}



function scr_particle_shutdown()
{
    if (!variable_global_exists("particle_system"))
        return;

    if (global.particle_system != -1)
    {
        part_system_destroy(global.particle_system);
        global.particle_system = -1;
    }
}