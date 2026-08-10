
function scr_nav_path_build(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return false;
    if (!scr_nav_grid_exists()) return false;

    var _agent = global.Navigator.nav_agents[? _owner];

    // NOVO v1.1: se o owner foi destruído entre o pedido e o
    // processamento pelo Scheduler, aborta com segurança.
    if (!instance_exists(_agent.nav_owner))
    {
        scr_nav_agent_destroy(_owner);
        return false;
    }

    var _ox = _agent.nav_owner.x;
    var _oy = _agent.nav_owner.y;
    var _dx = _agent.nav_dest_x;
    var _dy = _agent.nav_dest_y;

    global.Navigator.nav_last_path_origin_x = _ox;
    global.Navigator.nav_last_path_origin_y = _oy;
    global.Navigator.nav_last_path_dest_x   = _dx;
    global.Navigator.nav_last_path_dest_y   = _dy;

    var _gx0 = scr_nav_world_to_grid_x(_ox);
    var _gy0 = scr_nav_world_to_grid_y(_oy);
    var _gx1 = scr_nav_world_to_grid_x(_dx);
    var _gy1 = scr_nav_world_to_grid_y(_dy);

    var _origin_in_grid = (_gx0 >= 0 && _gx0 < global.Navigator.nav_grid_width && _gy0 >= 0 && _gy0 < global.Navigator.nav_grid_height);
    var _dest_in_grid    = (_gx1 >= 0 && _gx1 < global.Navigator.nav_grid_width && _gy1 >= 0 && _gy1 < global.Navigator.nav_grid_height);

    if (!_origin_in_grid || !_dest_in_grid)
    {
        var _msg = "[Navigator] scr_nav_path_build: " +
            (!_origin_in_grid ? "origem " : "destino ") +
            "(" + string(!_origin_in_grid ? _ox : _dx) + ", " + string(!_origin_in_grid ? _oy : _dy) + ") " +
            "está fora da grid (0,0)-(" + string(global.Navigator.nav_grid_width * global.Navigator.nav_grid_cell_w) + "," +
            string(global.Navigator.nav_grid_height * global.Navigator.nav_grid_cell_h) + "). Path abortado.";

        show_debug_message(_msg);
        global.Navigator.nav_last_path_error = _msg;
        global.Navigator.nav_stats.nav_paths_failed += 1;

        _agent.nav_path  = noone;
        _agent.nav_state = NAV_STATE.NAV_STATE_FAILED;
        scr_nav_trigger_callback(_agent, "on_path_failed");

        return false;
    }

    // Descarta o path anterior antes de calcular um novo.
    if (path_exists(_agent.nav_path)) path_delete(_agent.nav_path);

    _agent.nav_state = NAV_STATE.NAV_STATE_CALCULATING;

    var _found     = false;
    var _new_path  = path_add();
    var _t_start   = get_timer();

    try
    {
        _found = mp_grid_path(
            global.Navigator.nav_grid,
            _new_path,
            _ox, _oy,
            _dx, _dy,
            true
        );
    }
    catch (_err)
    {
        var _catch_msg = "[Navigator] Erro ao calcular path: " + string(_err.message);
        show_debug_message(_catch_msg);
        global.Navigator.nav_last_path_error = _catch_msg;
        global.Navigator.nav_stats.nav_errors_caught += 1;
        _found = false;
    }

    var _t_elapsed = get_timer() - _t_start;
    global.Navigator.nav_stats.nav_total_calc_time += _t_elapsed;
    global.Navigator.nav_stats.nav_paths_built      += 1;
    global.Navigator.nav_stats.nav_avg_calc_time     = global.Navigator.nav_stats.nav_total_calc_time / global.Navigator.nav_stats.nav_paths_built;

    if (_found && path_get_number(_new_path) > 1)
    {
        _agent.nav_path         = _new_path;
        _agent.nav_node_count   = path_get_number(_new_path);
        _agent.nav_current_node = 1; // nó 0 é a posição de origem
        _agent.nav_state        = NAV_STATE.NAV_STATE_FOLLOWING;
        _agent.nav_loop_dir     = 1;
        _agent.nav_update_counter = 0;

        global.Navigator.nav_last_path_error = "(nenhum — último path OK)";
        scr_nav_trigger_callback(_agent, "on_path_started"); // NOVO v1.1

        return true;
    }
    else
    {
        path_delete(_new_path);
        _agent.nav_path  = noone;
        _agent.nav_state = NAV_STATE.NAV_STATE_FAILED;
        global.Navigator.nav_stats.nav_paths_failed += 1;

        global.Navigator.nav_last_path_error =
            "[Navigator] mp_grid_path não encontrou rota entre (" + string(_ox) + "," + string(_oy) +
            ") e (" + string(_dx) + "," + string(_dy) + "). Verifique se o destino não está numa célula bloqueada.";

        scr_nav_trigger_callback(_agent, "on_path_failed"); // NOVO v1.1

        return false;
    }
}

function scr_nav_path_clear(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    var _agent = global.Navigator.nav_agents[? _owner];

    if (path_exists(_agent.nav_path))
    {
        path_delete(_agent.nav_path);
    }

    _agent.nav_path         = noone;
    _agent.nav_current_node = 0;
    _agent.nav_node_count   = 0;
    _agent.nav_state        = NAV_STATE.NAV_STATE_NONE;
    _agent.nav_paused       = false;
}

function scr_nav_path_cancel(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    var _agent = global.Navigator.nav_agents[? _owner];

    if (path_exists(_agent.nav_path)) path_delete(_agent.nav_path);

    _agent.nav_path         = noone;
    _agent.nav_current_node = 0;
    _agent.nav_node_count   = 0;
    _agent.nav_paused       = false;
    _agent.nav_state        = NAV_STATE.NAV_STATE_CANCELLED;

    scr_nav_trigger_callback(_agent, "on_cancel");           // v1.0 (mantido)
    scr_nav_trigger_callback(_agent, "on_path_cancelled");   // NOVO v1.1
}


function scr_nav_path_pause(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    var _agent = global.Navigator.nav_agents[? _owner];
    if (_agent.nav_state != NAV_STATE.NAV_STATE_FOLLOWING) return;

    _agent.nav_paused = true;
    _agent.nav_state  = NAV_STATE.NAV_STATE_PAUSED;
}


function scr_nav_path_resume(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    var _agent = global.Navigator.nav_agents[? _owner];
    if (_agent.nav_state != NAV_STATE.NAV_STATE_PAUSED) return;

    _agent.nav_paused = false;
    _agent.nav_state  = NAV_STATE.NAV_STATE_FOLLOWING;
}


function scr_nav_path_restart(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    var _agent = global.Navigator.nav_agents[? _owner];
    if (!path_exists(_agent.nav_path)) return;

    _agent.nav_current_node   = 1;
    _agent.nav_loop_dir       = 1;
    _agent.nav_paused         = false;
    _agent.nav_update_counter = 0;
    _agent.nav_state          = NAV_STATE.NAV_STATE_FOLLOWING;
}

