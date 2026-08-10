
function scr_nav_destination_set(_owner, _x, _y)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    if (!is_real(_x) || !is_real(_y))
    {
        show_debug_message("[Navigator] scr_nav_destination_set: coordenadas inválidas. Ignorado.");
        global.Navigator.nav_stats.nav_errors_caught += 1;
        return;
    }

    var _agent = global.Navigator.nav_agents[? _owner];
    _agent.nav_dest_x = _x;
    _agent.nav_dest_y = _y;
    _agent.nav_state  = NAV_STATE.NAV_STATE_IDLE;
}

function scr_nav_destination_clear(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    scr_nav_path_clear(_owner);

    var _agent = global.Navigator.nav_agents[? _owner];
    _agent.nav_state = NAV_STATE.NAV_STATE_NONE;
}