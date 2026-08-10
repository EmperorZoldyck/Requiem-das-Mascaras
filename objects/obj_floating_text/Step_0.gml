life--;

if(life <= 0){

	instance_destroy();

}

scale = scr_damp(
	scale,
	1,
	0.20
);

var t = 1 - (life / life_max);

t = clamp(t,0,1);

x = scr_smoothstep(
	start_x,
	target_x,
	t
);

y = scr_ease_out(
	start_y,
	target_y,
	t
);

var _progress = 1 - (life / life_max);

if (_progress < 0.7)
{
	alpha = 1;
}
else
{
	alpha = 1 - ((_progress - 0.7) / 0.3);
}