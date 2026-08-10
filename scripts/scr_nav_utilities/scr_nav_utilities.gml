
function scr_nav_validate(_owner)
{
	if (is_undefined(global.Navigator)) return false;
    if (!variable_global_exists("Navigator")) return false;
    if (!ds_exists(global.Navigator.nav_agents, ds_type_map)) return false;
    return ds_map_exists(global.Navigator.nav_agents, _owner);
}

function scr_nav_world_to_grid_x(_world_x)
{
    return floor((_world_x - global.Navigator.nav_grid_x) / global.Navigator.nav_grid_cell_w);
}

function scr_nav_world_to_grid_y(_world_y)
{
    return floor((_world_y - global.Navigator.nav_grid_y) / global.Navigator.nav_grid_cell_h);
}

function scr_nav_grid_to_world_x(_grid_x)
{
    return global.Navigator.nav_grid_x + (_grid_x * global.Navigator.nav_grid_cell_w) + (global.Navigator.nav_grid_cell_w / 2);
}

function scr_nav_grid_to_world_y(_grid_y)
{
    return global.Navigator.nav_grid_y + (_grid_y * global.Navigator.nav_grid_cell_h) + (global.Navigator.nav_grid_cell_h / 2);
}

function scr_nav_lerp_point(_x1, _y1, _x2, _y2, _amount)
{
    return {
        nav_x : lerp(_x1, _x2, _amount),
        nav_y : lerp(_y1, _y2, _amount)
    };
}

function scr_nav_trigger_callback(_agent, _callback_name)
{
    if (is_undefined(_agent)) return;
    if (!variable_struct_exists(_agent.nav_callbacks, _callback_name)) return;

    var _fn = _agent.nav_callbacks[$ _callback_name];
    if (!is_method(_fn) && !is_callable(_fn)) return;

    try
    {
        _fn(_agent.nav_owner);
    }
    catch (_err)
    {
        show_debug_message("[Navigator] Erro dentro do callback '" + _callback_name + "': " + string(_err.message));
        global.Navigator.nav_stats.nav_errors_caught += 1;
    }
}


function scr_nav_callback_set(_owner, _callback_name, _method)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    var _agent = global.Navigator.nav_agents[? _owner];
    _agent.nav_callbacks[$ _callback_name] = _method;
}

function scr_nav_state_name(_state)
{
	scr_navigator_require();
	
    switch (_state)
    {
        case NAV_STATE.NAV_STATE_NONE:         return "NONE";
        case NAV_STATE.NAV_STATE_IDLE:         return "IDLE";
        case NAV_STATE.NAV_STATE_CALCULATING:  return "CALCULATING";
        case NAV_STATE.NAV_STATE_FOLLOWING:    return "FOLLOWING";
        case NAV_STATE.NAV_STATE_PAUSED:       return "PAUSED";
        case NAV_STATE.NAV_STATE_ARRIVED:      return "ARRIVED";
        case NAV_STATE.NAV_STATE_FAILED:       return "FAILED";
        case NAV_STATE.NAV_STATE_CANCELLED:    return "CANCELLED";
        default:                               return "UNKNOWN";
    }
}

function scr_navigator_require()
{
    if (!variable_global_exists("Navigator") || is_undefined(global.Navigator))
    {
        scr_navigator_init();
    }
}