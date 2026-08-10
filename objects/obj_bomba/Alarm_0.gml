// Efeito visual

particle_burst(
	PARTICLE.EXP_INIMIGO_BOMBA,
	x,
	y,
	irandom_range(20, 30)
);

particle_burst(
	PARTICLE.SMOKER_P,
	x,
	y,
	irandom_range(20, 30)
);

if(distance_to_object(obj_player) <= DIST_PADRAO){
	camera_shake(8);
}

// Criar 4 estilhaços
var _direcoes = [
	0,
	90,
	180,
	270
];


for(var i = 0; i < 4; i++)
{
	var _destroco = instance_create_layer(
		x,
		y,
		"Inimigos",
		obj_destroco
	);

	with(_destroco){
		scr_knockback_start(
			_direcoes[i],
			10
		)
	}
	
	_destroco.sprite_index = spr_destroco_bomba;
	var _indice = sprite_get_number(spr_destroco_bomba);
	_destroco.image_index = irandom(_indice - 1);
	_destroco.image_angle = _direcoes[i];
}

if(instance_exists(obj_player)){
	if(distance_to_object(obj_player) <= DIST_PADRAO){
		var _cor = make_colour_rgb(227, 221, 231);
		efeito_screen_flash(_cor);
	}
}

instance_destroy();