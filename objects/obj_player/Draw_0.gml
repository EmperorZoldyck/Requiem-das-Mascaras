/// @description Insert description here
// You can write your code in this editor

if(vida > 0){
	draw_sprite_ext(spr_p_sombra, 0, x, y, image_xscale * squash_x * move_facing, 1, image_angle, image_blend, image_alpha);
}

draw_sprite_ext(
    sprite_index,
    image_index,
    x,
    y,
    image_xscale * squash_x * move_facing,
    image_yscale * squash_y,
    image_angle + tilt,
    image_blend,
    image_alpha
);

desenha_hitflash(move_facing);

//draw_text(x, y + 25, "Delay: "+string(mascara_vinganca_delay));
//draw_text(x, y + 30, "Stack: "+string(mascara_vinganca_stack));

var _sprite_mask = sprite_mask;

if(_sprite_mask != noone){
	draw_sprite_ext(
	    sprite_mask,
	    image_index,
	    x,
	    y,
	    image_xscale * squash_x * move_facing,
	    image_yscale * squash_y,
	    image_angle + tilt,
	    image_blend,
	    image_alpha
	);
}
