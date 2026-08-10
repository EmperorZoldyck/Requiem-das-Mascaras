
function scr_navigator_init()
{
	if (variable_global_exists("Navigator"))
    {
        if (!is_undefined(global.Navigator))
        {
            return;
        }
    }
	
    // Estrutura central única do Package.
    global.Navigator = {

        // ----- Grid -----
        nav_grid                : noone,
        nav_grid_ready           : false, // NOVO v1.1.2: única fonte de verdade — ver scr_nav_grid_exists()
        nav_navigator_instance   : noone, // NOVO v1.1.2: id do obj_navigator dono da grid atual (detecta duplicatas)
        nav_grid_x          : 0,
        nav_grid_y          : 0,
        nav_grid_width      : 0,
        nav_grid_height     : 0,
        nav_grid_cell_w     : 32,
        nav_grid_cell_h     : 32,
        nav_grid_state      : NAV_GRID_STATE.NAV_GRID_CLEAN,
        nav_grid_objects    : ds_list_create(),   // objetos registrados na grid
        nav_grid_tilemaps   : ds_list_create(),   // tilemaps registrados na grid

        // ----- Agentes -----
        nav_agents          : ds_map_create(),    // owner_id -> struct do agente

        // ----- Scheduler -----
        nav_scheduler_queue     : ds_queue_create(),
        nav_scheduler_pending   : ds_map_create(), // NOVO v1.1: dedupe (owner -> true) enquanto está na fila
        nav_scheduler_throttle  : 4, // máximo de path builds processados por step

        // ----- Debug / Telemetria -----
        nav_debug_enabled   : false,

        // NOVO v1.1.2: último erro de path + última origem/destino
        // calculados, usados pelo overlay de debug (ver BLOCO scr_nav_debug).
        nav_last_path_error      : "(nenhum ainda)",
        nav_last_path_origin_x   : 0,
        nav_last_path_origin_y   : 0,
        nav_last_path_dest_x     : 0,
        nav_last_path_dest_y     : 0,

        nav_stats : {
            nav_paths_built       : 0,
            nav_paths_failed      : 0,
            nav_total_calc_time   : 0,
            nav_avg_calc_time     : 0,
            nav_grid_rebuilds     : 0,  // NOVO v1.1
            nav_errors_caught     : 0   // NOVO v1.1
        }
    };

    show_debug_message("[Navigator] global.Navigator inicializado.");
}

function scr_navigator_shutdown()
{
    if (is_undefined(global.Navigator)) return;

    // Destroi todos os paths ativos dos agentes.
    var _key = ds_map_find_first(global.Navigator.nav_agents);
    while (!is_undefined(_key))
    {
        var _agent = global.Navigator.nav_agents[? _key];
        if (!is_undefined(_agent) && path_exists(_agent.nav_path))
        {
            path_delete(_agent.nav_path);
        }
        _key = ds_map_find_next(global.Navigator.nav_agents, _key);
    }

    // Libera estruturas de dados. Cada ds_exists protege contra
    // chamadas de shutdown duplicadas ou fora de ordem.
    if (ds_exists(global.Navigator.nav_agents, ds_type_map))           ds_map_destroy(global.Navigator.nav_agents);
    if (ds_exists(global.Navigator.nav_grid_objects, ds_type_list))     ds_list_destroy(global.Navigator.nav_grid_objects);
    if (ds_exists(global.Navigator.nav_grid_tilemaps, ds_type_list))    ds_list_destroy(global.Navigator.nav_grid_tilemaps);
    if (ds_exists(global.Navigator.nav_scheduler_queue, ds_type_queue)) ds_queue_destroy(global.Navigator.nav_scheduler_queue);
    if (ds_exists(global.Navigator.nav_scheduler_pending, ds_type_map)) ds_map_destroy(global.Navigator.nav_scheduler_pending);

    // Destroi a grid, se existir.
    if (ds_exists(global.Navigator.nav_grid, ds_type_grid))
    {
        mp_grid_destroy(global.Navigator.nav_grid);
    }

    global.Navigator = undefined;
}