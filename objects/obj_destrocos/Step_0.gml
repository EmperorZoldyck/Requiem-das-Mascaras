if(cooldown > 0)
{
	cooldown--;
}else{
	if !instance_exists(obj_atk_p) exit;
	
	if(place_meeting(x, y, obj_atk_p)){
		cooldown = cooldown_max;
		// Direção do ataque

		var _dir = point_direction(
			obj_player.x,
			obj_player.y,
			global.x_cursor,
			global.y_cursor
		);

		// Cria destroço
		var _destroco = instance_create_layer(
			x,
			y,
			"Inimigos",
			obj_destroco
		);
		
		_destroco.sprite_index = spr_destroco_pedra;
		var _indice = sprite_get_number(spr_destroco_pedra);
		_destroco.image_index = irandom(_indice - 1);
		_destroco.image_angle = _dir;
		
		aud_play_sfx(sfx_jogando_pedra);

		// Lança para longe do golpe
		with(_destroco){
			scr_knockback_start(
				_dir,
				irandom_range(8, 12)
			)
			
			/*scr_knockback_from(
			obj_player.x,
			obj_player.y,
			irandom_range(8, 12)
			);*/
		}
		
	}
}