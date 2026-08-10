#region Hitstop

//Função para criar o efeito de hitstop
///@param solo?
///@param tempo[frames]
///@param speed
function efeito_hitstop(_solo = true, _tempo = 2, _speed = 20){
	if(_solo){
		if(!instance_exists(obj_hitstop)){
			//var _hitstop = instance_create_depth(0, 0, 0, obj_hitstop);
			var _hitstop = cria_fx(0, 0, obj_hitstop);
			_hitstop.tempo = _tempo;
			_hitstop.spd = _speed;
		}
	}else{
		//var _hitstop = instance_create_depth(0, 0, 0, obj_hitstop);
		var _hitstop = cria_fx(0, 0, obj_hitstop);
		_hitstop.tempo = _tempo;
		_hitstop.spd = _speed;
	}
}

//Função para verificar se existe hitstop. Se sim, só chamar no step e usar exit depois
function scr_hitstop(){
	return instance_exists(obj_hitstop);
}

#endregion

#region Hit flash

//Iniciar o hitflash
function inicia_hitflash(){
	flash_color = c_white;
	flash_alpha = 0;
}

/// @param cor
/// @param alpha
function efeito_hitflash(_cor = c_white, _alpha = .65){
	flash_color = _cor;
	flash_alpha = _alpha;
}

//Atualizar hitflash
function atualiza_hitflash(){
	if(flash_alpha > 0){
		flash_alpha = scr_ease_out(flash_alpha,0,.25);
	}
}

//Desenha o hitflash
function desenha_hitflash(_face = 1, _blend = bm_add, _player = true){
	if(flash_alpha > .01){
	
		//gpu_set_blendmode(_blend);
		gpu_set_fog(true, COR_POP_AMARELO, 0, 0);
		
		if(_player){
			draw_sprite_ext(
			    sprite_index,
			    image_index,
			    x,
			    y,
			    image_xscale * squash_x * _face,
			    image_yscale * squash_y,
			    image_angle + tilt,
			    image_blend,
			    flash_alpha
			);
		}else{
			draw_sprite_ext(
			    sprite_index,
			    image_index,
			    x,
			    y,
			    image_xscale * squash_x * _face,
			    image_yscale * squash_y,
			    image_angle,
			    image_blend,
			    flash_alpha
			);
		}
		
		gpu_set_fog(false, c_white, 0, 0);
		
		//gpu_set_blendmode(bm_normal);

	}
}

/*

Como usar?
efeito_hitflash();
efeito_hitflash(c_red);
efeito_hitflash(c_yellow,.9);
efeito_hitflash(make_color_rgb(50,255,255),.4);

No step do objeto
flash_alpha = scr_ease_out(flash_alpha,0,.45);

No draw normal
if(flash_alpha > .01){

	draw_sprite_ext(
		sprite_index,
		image_index,
		x,
		y,
		image_xscale,
		image_yscale,
		image_angle,
		flash_color,
		flash_alpha
	);

}

*/

#endregion

#region Screen flash

/// @param cor
/// @param alpha
function efeito_screen_flash(_cor = c_white,_alpha = .6){

	if(!instance_exists(obj_screen_flash)){
		//instance_create_depth(0,0,-999999,obj_screen_flash);
		cria_fx(0, 0, obj_screen_flash);
		//instance_create_layer(0, 0, "Player", obj_screen_flash);
	}

	with(obj_screen_flash){
		cor = _cor;
		alpha = _alpha;
	}

}

#endregion

//Helper

/// @param x
/// @param y
/// @param objeto
function cria_fx(_x, _y, _object){

    return instance_create_layer(
        _x,
        _y,
        "Player",
        _object
    );

}