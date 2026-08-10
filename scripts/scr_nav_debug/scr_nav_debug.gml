
function scr_nav_debug()
{
	scr_navigator_require();
	
    if (!global.Navigator.nav_debug_enabled) return;

    var _grid_ok = scr_nav_grid_exists();

    if (_grid_ok)
    {
        // ----- Overlay da grid -----
        draw_set_alpha(0.35);
        mp_grid_draw(global.Navigator.nav_grid);
        draw_set_alpha(1);

        // ----- Nós, destino e informações por agente -----
        var _key = ds_map_find_first(global.Navigator.nav_agents);
        while (!is_undefined(_key))
        {
            var _agent = global.Navigator.nav_agents[? _key];

            if (!is_undefined(_agent) && instance_exists(_agent.nav_owner))
            {
                if (path_exists(_agent.nav_path))
                {
                    draw_set_color(c_yellow);
                    for (var i = _agent.nav_current_node; i < _agent.nav_node_count; i++)
                    {
                        draw_circle(path_get_point_x(_agent.nav_path, i), path_get_point_y(_agent.nav_path, i), 3, false);
                    }

                    // NOVO v1.1: destaca o próximo nó em destaque diferente.
                    draw_set_color(c_orange);
                    draw_circle(
                        path_get_point_x(_agent.nav_path, _agent.nav_current_node),
                        path_get_point_y(_agent.nav_path, _agent.nav_current_node),
                        5, true
                    );

                    draw_set_color(c_lime);
                    draw_circle(_agent.nav_dest_x, _agent.nav_dest_y, 5, true);
                }

                // NOVO v1.1: texto de estado e telemetria por agente.
                draw_set_color(c_white);
                draw_text(
                    _agent.nav_owner.x + 8, _agent.nav_owner.y - 24,
                    scr_nav_state_name(_agent.nav_state) + " | " + string(floor(scr_nav_remaining_distance(_agent.nav_owner))) + "px"
                );
            }

            _key = ds_map_find_next(global.Navigator.nav_agents, _key);
        }
    }

    draw_set_color(c_white);

    // ----- Painel de estatísticas -----
    var _s = global.Navigator.nav_stats;
    var _panel_x = 16;
    var _panel_y = 16;
    var _line    = 16;
    var _row     = 0;

    draw_text(_panel_x, _panel_y + (_line * _row++), "NAVIGATOR DEBUG (v1.1.2)");
    draw_text(_panel_x, _panel_y + (_line * _row++), "Navigator inicializado: SIM");

    draw_text(_panel_x, _panel_y + (_line * _row++), "Grid existe: " + (_grid_ok ? "SIM" : "NAO"));
    if (_grid_ok)
    {
        draw_text(_panel_x, _panel_y + (_line * _row++),
            "Tamanho da grid: " + string(global.Navigator.nav_grid_width) + "x" + string(global.Navigator.nav_grid_height) +
            " celulas (" + string(global.Navigator.nav_grid_width * global.Navigator.nav_grid_cell_w) + "x" +
            string(global.Navigator.nav_grid_height * global.Navigator.nav_grid_cell_h) + "px)"
        );
    }
    draw_text(_panel_x, _panel_y + (_line * _row++), "Agentes ativos: " + string(ds_map_size(global.Navigator.nav_agents)));
    draw_text(_panel_x, _panel_y + (_line * _row++), "Paths calculados: " + string(_s.nav_paths_built));
    draw_text(_panel_x, _panel_y + (_line * _row++), "Paths falhos: " + string(_s.nav_paths_failed));
    draw_text(_panel_x, _panel_y + (_line * _row++), "Tempo medio de calculo: " + string(_s.nav_avg_calc_time) + " microsegundos");
    draw_text(_panel_x, _panel_y + (_line * _row++), "Fila do scheduler: " + string(ds_queue_size(global.Navigator.nav_scheduler_queue)));
    draw_text(_panel_x, _panel_y + (_line * _row++), "Grid rebuilds: " + string(_s.nav_grid_rebuilds));
    draw_text(_panel_x, _panel_y + (_line * _row++), "Erros capturados: " + string(_s.nav_errors_caught));

    draw_text(_panel_x, _panel_y + (_line * _row++), "Ultimo erro de path: " + global.Navigator.nav_last_path_error);
    draw_text(_panel_x, _panel_y + (_line * _row++),
        "Ultima origem/destino: (" + string(global.Navigator.nav_last_path_origin_x) + ", " + string(global.Navigator.nav_last_path_origin_y) +
        ") -> (" + string(global.Navigator.nav_last_path_dest_x) + ", " + string(global.Navigator.nav_last_path_dest_y) + ")"
    );
}
