//Seguindo o mouse

if (cursor_follow_mouse)
{
    x = device_mouse_x_to_gui(0);
    y = device_mouse_y_to_gui(0);
}

var _zoom_effect = 1;

// Verificando se tem câmera para mover o cursor para a posição correta com base no zoom
if(instance_exists(obj_camera)){
	_zoom_effect = obj_camera.zoom_effect;
}

// Transfromando os valores de mundo em gui
var xx = (x * _zoom_effect) + camera_get_view_x(view_camera[0]);
var yy = (y * _zoom_effect) + camera_get_view_y(view_camera[0]);

global.x_cursor = xx;
global.y_cursor = yy;