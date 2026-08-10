
function scr_nav_grid_create(_x1, _y1, _x2, _y2, _cell_w, _cell_h)
{
	scr_navigator_require();

    if (_cell_w <= 0 || _cell_h <= 0)
    {
        show_debug_message("[Navigator] scr_nav_grid_create: cell_w/cell_h devem ser maiores que 0. Abortado.");
        global.Navigator.nav_stats.nav_errors_caught += 1;
        return false;
    }

    if (_x2 <= _x1 || _y2 <= _y1)
    {
        show_debug_message("[Navigator] scr_nav_grid_create: área navegável inválida (x2/y2 <= x1/y1). Abortado.");
        global.Navigator.nav_stats.nav_errors_caught += 1;
        return false;
    }

    if (scr_nav_grid_exists()
        && global.Navigator.nav_navigator_instance != noone
        && global.Navigator.nav_navigator_instance != id
        && instance_exists(global.Navigator.nav_navigator_instance))
    {
       
    }

    scr_nav_grid_destroy();

    var _cols = ceil((_x2 - _x1) / _cell_w);
    var _rows = ceil((_y2 - _y1) / _cell_h);

    global.Navigator.nav_grid        = mp_grid_create(_x1, _y1, _cols, _rows, _cell_w, _cell_h);
    global.Navigator.nav_grid_x      = _x1;
    global.Navigator.nav_grid_y      = _y1;
    global.Navigator.nav_grid_width  = _cols;
    global.Navigator.nav_grid_height = _rows;
    global.Navigator.nav_grid_cell_w = _cell_w;
    global.Navigator.nav_grid_cell_h = _cell_h;
    global.Navigator.nav_grid_state  = NAV_GRID_STATE.NAV_GRID_CLEAN;

    global.Navigator.nav_grid_ready       = true;
    global.Navigator.nav_navigator_instance = id;

    ds_list_clear(global.Navigator.nav_grid_objects);
    ds_list_clear(global.Navigator.nav_grid_tilemaps);

    show_debug_message(
        "[Navigator] Grid criada: " + string(_cols) + "x" + string(_rows) + " células (" +
        string(_cell_w) + "x" + string(_cell_h) + "px cada), origem (" + string(_x1) + ", " + string(_y1) + ")."
    );

	show_debug_message(
	    "CHECK CREATE GRID: "
	    + string(global.Navigator.nav_grid)
	);

    return true;
}


function scr_nav_grid_destroy()
{
	scr_navigator_require();
	
    if (global.Navigator.nav_grid != noone && ds_exists(global.Navigator.nav_grid, ds_type_grid))
    {
        mp_grid_destroy(global.Navigator.nav_grid);
    }

    global.Navigator.nav_grid         = noone;
    global.Navigator.nav_grid_ready   = false; // CORRIGIDO v1.1.2: ver nota em scr_nav_grid_create.
}


function scr_nav_grid_exists()
{
    scr_navigator_require();

    if (global.Navigator.nav_grid == noone) return false;
    if (!global.Navigator.nav_grid_ready) return false;

    return true;
}


function scr_nav_grid_rebuild()
{
	scr_navigator_require();
	
    if (!scr_nav_grid_exists()) return;

    try
    {
        mp_grid_clear_all(global.Navigator.nav_grid);

        // Readiciona todos os objetos registrados.
        var _obj_count = ds_list_size(global.Navigator.nav_grid_objects);
        for (var i = 0; i < _obj_count; i++)
        {
            mp_grid_add_instances(global.Navigator.nav_grid, global.Navigator.nav_grid_objects[| i], false);
        }

        // Readiciona todos os tilemaps registrados.
        var _tile_count = ds_list_size(global.Navigator.nav_grid_tilemaps);
        for (var j = 0; j < _tile_count; j++)
        {
            scr_nav_grid_add_tilemap(global.Navigator.nav_grid_tilemaps[| j]);
        }

        global.Navigator.nav_grid_state = NAV_GRID_STATE.NAV_GRID_CLEAN;
        global.Navigator.nav_stats.nav_grid_rebuilds += 1;
    }
    catch (_err)
    {
        // Nunca deixa uma falha de rebuild derrubar o jogo.
        show_debug_message("[Navigator] Erro ao reconstruir a grid: " + string(_err.message));
        global.Navigator.nav_stats.nav_errors_caught += 1;
    }
}


function scr_nav_grid_add_object(_obj)
{
	scr_navigator_require();
	
	show_debug_message(
	    "CHECK ADD GRID: "
	    + string(global.Navigator.nav_grid)
	);
	
    if (!scr_nav_grid_exists())
    {
        show_debug_message("[Navigator] scr_nav_grid_add_object chamado antes da grid existir.");
        return;
    }

    // Evita duplicar o mesmo objeto na lista de fontes.
    if (ds_list_find_index(global.Navigator.nav_grid_objects, _obj) == -1)
    {
        ds_list_add(global.Navigator.nav_grid_objects, _obj);
    }

    mp_grid_add_instances(global.Navigator.nav_grid, _obj, false);
}


function scr_nav_grid_remove_object(_obj)
{
	scr_navigator_require();
	
    var _index = ds_list_find_index(global.Navigator.nav_grid_objects, _obj);
    if (_index != -1)
    {
        ds_list_delete(global.Navigator.nav_grid_objects, _index);
    }

    scr_nav_grid_rebuild();
}

function scr_nav_grid_add_tilemap(_tilemap_id)
{
	scr_navigator_require();
	
    if (!scr_nav_grid_exists()) return;
    if (!tilemap_exists(_tilemap_id)) return;

    if (ds_list_find_index(global.Navigator.nav_grid_tilemaps, _tilemap_id) == -1)
    {
        ds_list_add(global.Navigator.nav_grid_tilemaps, _tilemap_id);
    }

    var _tw   = tilemap_get_tile_width(_tilemap_id);
    var _th   = tilemap_get_tile_height(_tilemap_id);
    var _cols = tilemap_get_width(_tilemap_id);
    var _rows = tilemap_get_height(_tilemap_id);

    for (var _ty = 0; _ty < _rows; _ty++)
    {
        for (var _tx = 0; _tx < _cols; _tx++)
        {
            var _tile = tilemap_get(_tilemap_id, _tx, _ty);

            if (tile_get_index(_tile) != 0)
            {
                var _wx = tilemap_get_x(_tilemap_id) + (_tx * _tw);
                var _wy = tilemap_get_y(_tilemap_id) + (_ty * _th);

                var _gx = floor((_wx - global.Navigator.nav_grid_x) / global.Navigator.nav_grid_cell_w);
                var _gy = floor((_wy - global.Navigator.nav_grid_y) / global.Navigator.nav_grid_cell_h);

                mp_grid_add_cell(global.Navigator.nav_grid, _gx, _gy);
            }
        }
    }
}


function scr_nav_grid_remove_tilemap(_tilemap_id)
{
	scr_navigator_require();
	
    var _index = ds_list_find_index(global.Navigator.nav_grid_tilemaps, _tilemap_id);
    if (_index != -1)
    {
        ds_list_delete(global.Navigator.nav_grid_tilemaps, _index);
    }

    scr_nav_grid_rebuild();
}

function scr_nav_grid_mark_dirty()
{
	scr_navigator_require();
	
    global.Navigator.nav_grid_state = NAV_GRID_STATE.NAV_GRID_DIRTY;
}
