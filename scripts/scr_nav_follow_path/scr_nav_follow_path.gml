
function scr_nav_follow_path(_owner)
{
    var _agent = global.Navigator.nav_agents[? _owner];
    if (is_undefined(_agent)) return;
    if (!path_exists(_agent.nav_path)) return;
    if (!instance_exists(_agent.nav_owner)) return;

    // NOVO v1.1: clamp defensivo do índice do nó.
    _agent.nav_current_node = clamp(_agent.nav_current_node, 0, max(0, _agent.nav_node_count - 1));

    var _target_x = path_get_point_x(_agent.nav_path, _agent.nav_current_node);
    var _target_y = path_get_point_y(_agent.nav_path, _agent.nav_current_node);

    var _nav_dir  = point_direction(_agent.nav_owner.x, _agent.nav_owner.y, _target_x, _target_y);
    var _nav_dist = point_distance(_agent.nav_owner.x, _agent.nav_owner.y, _target_x, _target_y);
    var _nav_step = min(_agent.nav_speed, _nav_dist);

    _agent.nav_owner.x += lengthdir_x(_nav_step, _nav_dir);
    _agent.nav_owner.y += lengthdir_y(_nav_step, _nav_dir);

    if (scr_nav_arrival(_owner, _target_x, _target_y))
    {
        scr_nav_next_node(_owner);
    }
}


function scr_nav_next_node(_owner)
{
    var _agent = global.Navigator.nav_agents[? _owner];
    if (is_undefined(_agent)) return;

    var _last_node = _agent.nav_node_count - 1;

    // NOVO v1.1: notifica que um nó intermediário foi alcançado
    // (antes de decidir se o path terminou ou não).
    scr_nav_trigger_callback(_agent, "on_node_reached");

    _agent.nav_current_node += _agent.nav_loop_dir;

    // Chegou no fim do path (na direção em que estava andando).
    if (_agent.nav_current_node > _last_node || _agent.nav_current_node < 1)
    {
        switch (_agent.nav_loop_mode)
        {
            case NAV_LOOP_MODE.NAV_LOOP_LOOP:
                _agent.nav_current_node = 1;
                break;

            case NAV_LOOP_MODE.NAV_LOOP_PINGPONG:
                _agent.nav_loop_dir *= -1;
                _agent.nav_current_node += (_agent.nav_loop_dir * 2);
                _agent.nav_current_node = clamp(_agent.nav_current_node, 1, max(1, _last_node));
                break;

            case NAV_LOOP_MODE.NAV_LOOP_REVERSE:
                if (_agent.nav_loop_dir == 1)
                {
                    _agent.nav_loop_dir = -1;
                    _agent.nav_current_node = clamp(_last_node - 1, 1, max(1, _last_node));
                }
                else
                {
                    _agent.nav_current_node = clamp(_agent.nav_current_node, 1, max(1, _last_node));
                    _agent.nav_state = NAV_STATE.NAV_STATE_ARRIVED;
                    scr_nav_trigger_callback(_agent, "on_arrival");               // v1.0 (mantido)
                    scr_nav_trigger_callback(_agent, "on_destination_reached");   // NOVO v1.1
                }
                break;

            case NAV_LOOP_MODE.NAV_LOOP_NONE:
            default:
                _agent.nav_current_node = max(1, _last_node);
                _agent.nav_state = NAV_STATE.NAV_STATE_ARRIVED;
                scr_nav_trigger_callback(_agent, "on_arrival");               // v1.0 (mantido)
                scr_nav_trigger_callback(_agent, "on_destination_reached");   // NOVO v1.1
                break;
        }
    }
}

function scr_nav_arrival(_owner, _x, _y)
{
    var _agent = global.Navigator.nav_agents[? _owner];
    if (is_undefined(_agent)) return false;

    var _nav_dist = point_distance(_agent.nav_owner.x, _agent.nav_owner.y, _x, _y);
    return (_nav_dist <= _agent.nav_arrival_dist);
}


function scr_nav_remaining_distance(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return 0;

    var _agent = global.Navigator.nav_agents[? _owner];
    if (!path_exists(_agent.nav_path)) return 0;

    var _total = point_distance(
        _agent.nav_owner.x, _agent.nav_owner.y,
        path_get_point_x(_agent.nav_path, _agent.nav_current_node),
        path_get_point_y(_agent.nav_path, _agent.nav_current_node)
    );

    for (var i = _agent.nav_current_node; i < _agent.nav_node_count - 1; i++)
    {
        _total += point_distance(
            path_get_point_x(_agent.nav_path, i),     path_get_point_y(_agent.nav_path, i),
            path_get_point_x(_agent.nav_path, i + 1),  path_get_point_y(_agent.nav_path, i + 1)
        );
    }

    return _total;
}


function scr_nav_remaining_nodes(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return 0;

    var _agent = global.Navigator.nav_agents[? _owner];
    if (!path_exists(_agent.nav_path)) return 0;

    return max(0, (_agent.nav_node_count - 1) - _agent.nav_current_node);
}