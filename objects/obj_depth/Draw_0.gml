/// @description PACKAGE_DEPTH - DRAW

//------------------------------------------------
// Sistema desativado
//------------------------------------------------

if (!global.depth_enabled)
{
	exit;
}

//------------------------------------------------
// Referência rápida
//------------------------------------------------

var _grid = global.depth_grid;

//------------------------------------------------
// Quantidade de entidades
//------------------------------------------------

var _count = instance_number(obj_depth_entity);

//------------------------------------------------
// Sem entidades
//------------------------------------------------

if (_count <= 0)
{
	exit;
}

//------------------------------------------------
// Ajusta tamanho da grid
//------------------------------------------------

ds_grid_resize(_grid, 2, _count);

//------------------------------------------------
// Preenche a grid
//------------------------------------------------

var _i = 0;

with (obj_depth_entity)
{
	if (depth_enabled)
	{
		_grid[# 0, _i] = id;
		_grid[# 1, _i] = depth_sort;

		_i++;
	}
}

//------------------------------------------------
// Ordena por depth_y
//------------------------------------------------

ds_grid_sort(_grid, 1, true);

//------------------------------------------------
// Desenha na ordem correta
//------------------------------------------------

for (var i = 0; i < _i; i++)
{
	var _inst = _grid[# 0, i];

	if (instance_exists(_inst))
	{
		with (_inst)
		{
			event_perform(ev_draw, 0);
		}
		
		//------------------------------------------------
		// Debug visual
		//------------------------------------------------

		if (global.depth_debug)
		{
			with (_inst)
			{
				//------------------------------------------------
				// Ponto de ordenação
				//------------------------------------------------
		
				draw_circle(
					x,
					depth_y,
					2,
					false
				);
		
				//------------------------------------------------
				// Texto
				//------------------------------------------------
		
				var _txt =
				"Y: " + string(depth_y)
				+ "\nP: " + string(depth_priority)
				+ "\nO: " + string(depth_offset)
				+ "\nF: " + string(depth_flying);
		
				draw_text(
					x + 16,
					y - 32,
					_txt
				);
				
				draw_line(
					x - 4,
					depth_y,
					x + 4,
					depth_y
				);

				draw_line(
					x,
					depth_y - 4,
					x,
					depth_y + 4
				);
			}
		}
	}
}