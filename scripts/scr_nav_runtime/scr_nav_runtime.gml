
function scr_nav_runtime_step()
{
    scr_nav_runtime_scheduler();

    var _key = ds_map_find_first(global.Navigator.nav_agents);
    while (!is_undefined(_key))
    {
        var _agent = global.Navigator.nav_agents[? _key];

        // Se a instância dona não existe mais, o dono deveria ter
        // chamado scr_nav_agent_destroy; isso é uma rede de segurança.
        if (is_undefined(_agent) || !instance_exists(_agent.nav_owner))
        {
            var _next_safe = ds_map_find_next(global.Navigator.nav_agents, _key);
            scr_nav_agent_destroy(_key);
            _key = _next_safe;
            continue;
        }

        scr_nav_runtime_update(_agent);
        _key = ds_map_find_next(global.Navigator.nav_agents, _key);
    }
}

function scr_nav_runtime_scheduler()
{
    var _processed = 0;

    while (_processed < global.Navigator.nav_scheduler_throttle
        && !ds_queue_empty(global.Navigator.nav_scheduler_queue))
    {
        var _owner = ds_queue_dequeue(global.Navigator.nav_scheduler_queue);

        // Libera o "cadeado" de dedupe assim que sai da fila.
        if (ds_map_exists(global.Navigator.nav_scheduler_pending, _owner))
        {
            ds_map_delete(global.Navigator.nav_scheduler_pending, _owner);
        }

        if (scr_nav_validate(_owner))
        {
            scr_nav_path_build(_owner);
        }

        _processed++;
    }
}


function scr_nav_runtime_repath(_owner)
{
	scr_navigator_require();
	
    if (!scr_nav_validate(_owner)) return;

    if (global.Navigator.nav_grid_state == NAV_GRID_STATE.NAV_GRID_DIRTY)
    {
        scr_nav_grid_rebuild();
    }

    if (ds_map_exists(global.Navigator.nav_scheduler_pending, _owner))
    {
        return; // já está na fila, não duplica
    }

    ds_map_add(global.Navigator.nav_scheduler_pending, _owner, true);
    ds_queue_enqueue(global.Navigator.nav_scheduler_queue, _owner);
}

function scr_nav_runtime_update(_agent)
{
    if (_agent.nav_state != NAV_STATE.NAV_STATE_FOLLOWING) return;
    if (_agent.nav_paused) return;

    switch (_agent.nav_update_policy)
    {
        case NAV_UPDATE_POLICY.NAV_UPDATE_NEVER:
            return;

        case NAV_UPDATE_POLICY.NAV_UPDATE_MANUAL:
            return; // o usuário chama scr_nav_agent_update_manual

        case NAV_UPDATE_POLICY.NAV_UPDATE_TIMER:
            _agent.nav_update_counter += 1;
            if (_agent.nav_update_counter < _agent.nav_update_interval) return;
            _agent.nav_update_counter = 0;
            break;

        case NAV_UPDATE_POLICY.NAV_UPDATE_ALWAYS:
        default:
            break;
    }

    scr_nav_follow_path(_agent.nav_owner);
}

