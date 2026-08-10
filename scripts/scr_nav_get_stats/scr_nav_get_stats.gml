
function scr_nav_get_stats()
{
	scr_navigator_require();
	
	if (is_undefined(global.Navigator)) return undefined;
    if (!variable_global_exists("Navigator")) return undefined;

    var _s = global.Navigator.nav_stats;

    return {
        paths_built          : _s.nav_paths_built,
        paths_failed         : _s.nav_paths_failed,
        avg_calc_time         : _s.nav_avg_calc_time,
        grid_rebuilds         : _s.nav_grid_rebuilds,
        errors_caught         : _s.nav_errors_caught,
        agents_active         : ds_map_size(global.Navigator.nav_agents),
        scheduler_queue_size  : ds_queue_size(global.Navigator.nav_scheduler_queue)
    };
}
