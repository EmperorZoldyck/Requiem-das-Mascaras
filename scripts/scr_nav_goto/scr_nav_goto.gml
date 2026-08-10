
function scr_nav_goto(_owner, _x, _y, _loop_mode = NAV_LOOP_MODE.NAV_LOOP_NONE)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    if (!scr_nav_grid_exists())
    {
        show_debug_message("[Navigator] scr_nav_goto chamado antes de scr_nav_grid_create (ou após scr_nav_grid_destroy). Pedido ignorado.");
        return;
    }

    var _agent = global.Navigator.nav_agents[? _owner];
    _agent.nav_loop_mode = _loop_mode;

    scr_nav_destination_set(_owner, _x, _y);
    scr_nav_runtime_repath(_owner);
}

function scr_nav_recalculate(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;
    scr_nav_runtime_repath(_owner);
}

function scr_nav_stop(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;
    scr_nav_path_cancel(_owner);
}

function scr_nav_pause(_owner)
{
	scr_navigator_require();
	
    scr_nav_path_pause(_owner);
}


function scr_nav_resume(_owner)
{
	scr_navigator_require();
	
    scr_nav_path_resume(_owner);
}

function scr_nav_has_path(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return false;

    var _agent = global.Navigator.nav_agents[? _owner];
    return path_exists(_agent.nav_path);
}

function scr_nav_has_destination(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return false;

    var _agent = global.Navigator.nav_agents[? _owner];
    return (_agent.nav_state != NAV_STATE.NAV_STATE_NONE
         && _agent.nav_state != NAV_STATE.NAV_STATE_CANCELLED);
}

function scr_nav_is_arrived(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return false;

    var _agent = global.Navigator.nav_agents[? _owner];
    return (_agent.nav_state == NAV_STATE.NAV_STATE_ARRIVED);
}

function scr_nav_is_following(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return false;

    var _agent = global.Navigator.nav_agents[? _owner];
    return (_agent.nav_state == NAV_STATE.NAV_STATE_FOLLOWING);
}

function scr_nav_state(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return NAV_STATE.NAV_STATE_NONE;

    var _agent = global.Navigator.nav_agents[? _owner];
    return _agent.nav_state;
}
