#region Floating Text

/// @param x
/// @param y
/// @param texto
/// @param cor
/// @param direção
/// @param distância
/// @param tempo

function efeito_floating_text(_x, _y, _text,  _color = c_white, _direction = 90,
_distance = 18, _time = 30, _spread = 15){

	/*var _fx = instance_create_depth(
		_x,
		_y,
		-1000,
		obj_floating_text
	);*/
	
	var _fx = cria_fx(_x, _y, obj_floating_text);
	
	_fx.depth -= 1000;

	_fx.texto = string(_text);

	_fx.cor = _color;

	_fx.life = _time;
	_fx.life_max = _time;

	_fx.start_x = _x;
	_fx.start_y = _y;

	_direction += random_range(-_spread, _spread);

	_fx.target_x = _x + lengthdir_x(_distance,_direction);
	_fx.target_y = _y + lengthdir_y(_distance,_direction);

}

#endregion

#region HP Delay

function inicia_hp_delay(){

	// Valor mostrado pela barra atrasada
	hp_delay = 0;

	// Velocidade da animação
	hp_delay_speed = .12;

}

/// @param value
function atualiza_hp_delay(_value){

	// Cura acontece imediatamente
	if(hp_delay < _value){

		hp_delay = _value;

		return;

	}

	// Dano possui atraso
	hp_delay = scr_damp(
		hp_delay,
		_value,
		hp_delay_speed
	);

}

/// @param x
/// @param y
/// @param width
/// @param height
/// @param value
/// @param max
/// @param sprite_back
/// @param sprite_delay
/// @param sprite_front
/// @param color_front
/// @param color_delay
function desenha_hp_delay(
	_x,
	_y,

	_width,
	_height,

	_value,
	_max,

	_sprite_back,
	_sprite_delay,
	_sprite_front,

	_color_front = c_red,
	_color_delay = c_white

){

	//----------------------------------
	// Segurança
	//----------------------------------

	_max = max(_max,1);

	//----------------------------------
	// Percentuais
	//----------------------------------

	var _real_percent =
		clamp(_value / _max,0,1);

	var _delay_percent =
		clamp(hp_delay / _max,0,1);

	//----------------------------------
	// Barra de fundo
	//----------------------------------

	draw_sprite_stretched(
		_sprite_back,
		0,
		_x,
		_y,
		_width,
		_height
	);

	//----------------------------------
	// Barra atrasada
	//----------------------------------

	draw_sprite_stretched_ext(

		_sprite_delay,
		0,

		_x,
		_y,

		_width * _delay_percent,
		_height,

		_color_delay,
		1

	);

	//----------------------------------
	// Barra principal
	//----------------------------------

	draw_sprite_stretched_ext(

		_sprite_front,
		0,

		_x,
		_y,

		_width * _real_percent,
		_height,

		_color_front,
		1

	);

}

#endregion

#region HUD Inertia

//--------------------------------------------------
// CREATE
//--------------------------------------------------

function inicia_hud_inertia(){

	hud_x = 0;
	hud_y = 0;

	hud_hspeed = 0;
	hud_vspeed = 0;

	hud_friction = .18;

}

//--------------------------------------------------
// ADICIONAR IMPULSO
//--------------------------------------------------

/// @param força_x
/// @param força_y
function efeito_hud_impulse(_x,_y){

	hud_hspeed += _x;
	hud_vspeed += _y;

}

//--------------------------------------------------
// STEP
//--------------------------------------------------

function atualiza_hud_inertia(){

	//----------------------------------
	// Movimento
	//----------------------------------

	hud_x += hud_hspeed;
	hud_y += hud_vspeed;

	//----------------------------------
	// Atrito
	//----------------------------------

	hud_hspeed = scr_damp(
		hud_hspeed,
		0,
		hud_friction
	);

	hud_vspeed = scr_damp(
		hud_vspeed,
		0,
		hud_friction
	);

	//----------------------------------
	// Retorno
	//----------------------------------

	hud_x = scr_damp(
		hud_x,
		0,
		.30
	);

	hud_y = scr_damp(
		hud_y,
		0,
		.30
	);

}

//--------------------------------------------------
// DRAW
//--------------------------------------------------

function desenha_hud_inertia(){

	return {

		x_hud : hud_x,
		y_hud : hud_y

	};

}

//Opcional
function desenha_hud(_x,_y){

	var hud = desenha_hud_inertia();

	return {

		pos_x : _x + hud.x_hud,
		pos_y : _y + hud.y_hud

	};

}

#endregion

#region Pop up

/// @param texto
/// @param tempo
/// @param cor

/// @param texto
/// @param tempo
/// @param cor
/// @param x
/// @param y

function efeito_popup(
    _text,
    _time = 90,
    _color = c_white,
    _x = -1,
    _y = 70
){

    if(instance_exists(obj_popup)){
        with(obj_popup){
            instance_destroy();
        }
    }

   /* var p = instance_create_depth(
        0,
        0,
        -99999,
        obj_popup
    );*/
	
	//var p = instance_create_layer(0, 0, "Player", obj_popup);
	
	var p = cria_fx(0, 0, obj_popup);

    p.texto = string(_text);

    p.life = _time;
    p.life_max = _time;

    p.cor = _color;

    p.popup_x = _x;
    p.popup_y = _y;

}

#endregion