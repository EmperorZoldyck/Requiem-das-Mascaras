function scr_nav_agent_create(_owner)
{
	scr_navigator_require();

    // NOVO v1.1: guard clause defensivo.
    if (!instance_exists(_owner))
    {
        show_debug_message("[Navigator] scr_nav_agent_create chamado com uma instância inexistente.");
        return undefined;
    }

    if (scr_nav_validate(_owner))
    {
        show_debug_message(
            "[Navigator] scr_nav_agent_create chamado novamente para o mesmo owner (id " + string(_owner) +
            ", objeto " + object_get_name(object_index) + ", sala " + room_get_name(room) +
            "); agente anterior será substituído. Se isso for inesperado, veja o comentário acima desta linha no código."
        );
        scr_nav_agent_destroy(_owner);
    }

    var _agent = {
        nav_owner            : _owner,
        nav_path             : noone,
        nav_state            : NAV_STATE.NAV_STATE_NONE,
        nav_current_node     : 0,
        nav_node_count       : 0,
        nav_dest_x           : 0,
        nav_dest_y           : 0,
        nav_loop_mode        : NAV_LOOP_MODE.NAV_LOOP_NONE,
        nav_loop_dir         : 1,
        nav_paused           : false,
        nav_speed            : 4,
        nav_arrival_dist     : 4,
        nav_callbacks        : {},

        // ----- NOVO v1.1: política de atualização -----
        nav_update_policy    : NAV_UPDATE_POLICY.NAV_UPDATE_ALWAYS,
        nav_update_interval  : 1,
        nav_update_counter   : 0,

        // ----- NOVO v1.1: facade preenchida logo abaixo -----
        nav_facade           : undefined
    };

    global.Navigator.nav_agents[? _owner] = _agent;

    // Monta a facade de API orientada ao usuário (ver BLOCO 13).
    var _facade = scr_nav_build_facade(_owner);
    _agent.nav_facade = _facade;

    return _facade;
}


function scr_nav_agent_destroy(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    scr_nav_path_clear(_owner);

    // NOVO v1.1: garante que o owner não fique "preso" na fila do
    // scheduler depois de destruído.
    if (ds_exists(global.Navigator.nav_scheduler_pending, ds_type_map)
        && ds_map_exists(global.Navigator.nav_scheduler_pending, _owner))
    {
        ds_map_delete(global.Navigator.nav_scheduler_pending, _owner);
    }

    ds_map_delete(global.Navigator.nav_agents, _owner);
}


function scr_nav_agent_set_speed(_owner, _speed)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;
    if (_speed <= 0)
    {
        show_debug_message("[Navigator] scr_nav_agent_set_speed: velocidade deve ser maior que 0. Ignorado.");
        return;
    }

    var _agent = global.Navigator.nav_agents[? _owner];
    _agent.nav_speed = _speed;
}


function scr_nav_agent_set_arrival_distance(_owner, _distance)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;
    if (_distance < 0)
    {
        show_debug_message("[Navigator] scr_nav_agent_set_arrival_distance: distância não pode ser negativa. Ignorado.");
        return;
    }

    var _agent = global.Navigator.nav_agents[? _owner];
    _agent.nav_arrival_dist = _distance;
}

function scr_nav_agent_set_update_policy(_owner, _policy, _interval = 1)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    var _agent = global.Navigator.nav_agents[? _owner];
    _agent.nav_update_policy   = _policy;
    _agent.nav_update_interval = max(1, _interval);
    _agent.nav_update_counter  = 0;
}


function scr_nav_agent_update_manual(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    var _agent = global.Navigator.nav_agents[? _owner];
    if (_agent.nav_state != NAV_STATE.NAV_STATE_FOLLOWING) return;
    if (_agent.nav_paused) return;

    scr_nav_follow_path(_owner);
}
