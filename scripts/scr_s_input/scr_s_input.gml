#region INPUT

//Função para saber onde o mouse está. A origem precisa estar no canto superior, direito ou esquerdo
///@param _x1
///@param _x2
///@param _y1
///@param _y2
///@param gui
///@param origem_esquerda
function scr_mouse_em_cima(_x1, _x2, _y1, _y2, _gui = false){

	// Verificação dos parâmetros
	if (!is_numeric(_x1) || !is_numeric(_x2) ||
		!is_numeric(_y1) || !is_numeric(_y2))
	{
		show_debug_message("scr_mouse_em_cima(): parâmetros inválidos.");
		return false;
	}

	// Mouse na room ou GUI
	var _mouse_x;
	var _mouse_y;

	if(_gui){
		_mouse_x = device_mouse_x_to_gui(0);
		_mouse_y = device_mouse_y_to_gui(0);
	}else{
		_mouse_x = mouse_x;
		_mouse_y = mouse_y;
	}

	// Ajusta automaticamente a ordem dos pontos
	var _left   = min(_x1, _x2);
	var _right  = max(_x1, _x2);
	var _top    = min(_y1, _y2);
	var _bottom = max(_y1, _y2);

	return (
		_mouse_x >= _left &&
		_mouse_x <= _right &&
		_mouse_y >= _top &&
		_mouse_y <= _bottom
	);

}

#endregion