var _c = make_color_rgb(117,187,187);

if(sprite_index != noone){
	gpu_set_fog(true, _c, 0, 0);
	draw_self();
	gpu_set_fog(false, c_white, 0, 0);
}
