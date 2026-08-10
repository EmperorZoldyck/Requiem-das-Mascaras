draw_set_alpha(alpha);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_font(fnt_floating);

draw_set_color(cor);

if (shadow){
	draw_set_alpha(alpha * 0.5);
	draw_set_color(COR_POP_SOMBRA);

	draw_text_transformed(
		x + 1,
		y + 1,
		texto,
		scale,
		scale,
		0
	);
	
	draw_set_alpha(alpha);
	draw_set_color(cor);
}

draw_text_transformed(
	x,
	y,
	texto,
	scale,
	scale,
	0
);

draw_set_alpha(1);

draw_set_color(c_white);

draw_set_font(-1);

draw_set_halign(fa_left);

draw_set_valign(fa_top);