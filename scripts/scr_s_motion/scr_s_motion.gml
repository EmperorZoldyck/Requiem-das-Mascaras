//Funções de squash and stretch
#region Efeito Squash and Stretch

//No evento create
function inicia_squash(){
	squash_x = 1;
	squash_y = 1;

	squash_target_x = 1;
	squash_target_y = 1;

	squash_speed = 0.25;
}

//Adicionar quando levar o dano
function efeito_squash(_x = 1, _y = 1){
	squash_target_x = _x;
	squash_target_y = _y;
}

//Geralmente fica no step
function atualiza_squash(_target = 1){
	squash_x = scr_damp(squash_x, squash_target_x, squash_speed);
	squash_y = scr_damp(squash_y, squash_target_y, squash_speed);

	squash_target_x = scr_damp(squash_target_x, _target, squash_speed);
	squash_target_y = scr_damp(squash_target_y, _target, squash_speed);
}

//No evento draw
function desenha_squash(_face = 1){
	
	draw_sprite_ext(
	    sprite_index,
	    image_index,
	    x,
	    y,
	    image_xscale * squash_x * _face,
	    image_yscale * squash_y,
	    image_angle,
	    image_blend,
	    image_alpha
	);
	
}

#endregion

//==================================================
// BOUNCE
//==================================================
#region Bounce

/// @description Inicializa as variáveis do bounce.
/// Chame no Create.
function inicia_bounce(){

	//--------------------------------------
	// Movimento XY
	//--------------------------------------

	bounce_start_x = x;
	bounce_start_y = y;

	bounce_target_x = x;
	bounce_target_y = y;

	bounce_progress = 1;
	bounce_duration = 1;

	//--------------------------------------
	// Movimento Z
	//--------------------------------------

	bounce_z = 0;

	bounce_zspeed = 0;
	bounce_gravity = .35;

	//--------------------------------------
	// Quicadas
	//--------------------------------------

	bounce_bounces = 0;
	bounce_loss = .55;

	//--------------------------------------
	// Evento
	//--------------------------------------

	bounce_ground = false;

}

/// @description Cria um efeito de bounce.
/// @param direction
/// @param distance
/// @param height
/// @param bounces
/// @param duration
function efeito_bounce(
	_direction,
	_distance,
	_height = 10,
	_bounces = 1,
	_duration = 20
){

	//--------------------------------------
	// Origem
	//--------------------------------------

	bounce_start_x = x;
	bounce_start_y = y;

	//--------------------------------------
	// Destino
	//--------------------------------------

	bounce_target_x = x + lengthdir_x(_distance, _direction);
	bounce_target_y = y + lengthdir_y(_distance, _direction);

	//--------------------------------------
	// Movimento XY
	//--------------------------------------

	bounce_progress = 0;
	bounce_duration = max(1, _duration);

	//--------------------------------------
	// Movimento Z
	//--------------------------------------

	bounce_z = 0;
	bounce_zspeed = _height;

	//--------------------------------------
	// Quicadas
	//--------------------------------------

	bounce_bounces = max(0, _bounces);

}

/// @description Atualiza o bounce.
/// Chame no Step.
function atualiza_bounce(){

	//--------------------------------------
	// Detecta contato com o chão
	//--------------------------------------

	bounce_ground = false;

	//--------------------------------------
	// Movimento horizontal (XY)
	//--------------------------------------

	if (bounce_progress < 1){

		bounce_progress += 1 / bounce_duration;
		bounce_progress = clamp(bounce_progress, 0, 1);

		var _t = scr_smoothstep(
			0,
			1,
			bounce_progress
		);

		x = lerp(
			bounce_start_x,
			bounce_target_x,
			_t
		);

		y = lerp(
			bounce_start_y,
			bounce_target_y,
			_t
		);

	}

	//--------------------------------------
	// Movimento vertical (Z)
	//--------------------------------------

	if (bounce_z > 0 || bounce_zspeed > 0){

		bounce_z += bounce_zspeed;
		bounce_zspeed -= bounce_gravity;

		if (bounce_z <= 0){

			bounce_z = 0;

			bounce_ground = true;

			//----------------------------------
			// Faz outra quicada
			//----------------------------------

			if (bounce_bounces > 0){

				bounce_zspeed = abs(bounce_zspeed) * bounce_loss;

				bounce_bounces--;

				// Dá uma leve esmagada quando toca o chão
				efeito_squash(1.18, .82);

			}
			else{

				bounce_zspeed = 0;

			}

		}

	}

}

#endregion

//==================================================
// DRAW MOTION
//==================================================
#region Draw Motion

/// @description Desenha todos os efeitos visuais do Module_Motion.
/// Chame no Draw.
/// @param face
function desenha_motion(_face = 1){

	draw_sprite_ext(

		sprite_index,
		image_index,

		x,

		y - bounce_z,

		image_xscale * squash_x * _face,

		image_yscale * squash_y,

		image_angle,

		image_blend,

		image_alpha

	);

}

#endregion

//==================================================
// HOVER
//==================================================
#region Hover

function inicia_hover(){

	hover_height = 3;
	hover_speed = .08;

	hover_time = random(1000);

	hover_y = 0;

}

function atualiza_hover(){

	hover_time += hover_speed;

	hover_y = sin(hover_time) * hover_height;

}

function desenha_hover(_face = 1){

	draw_sprite_ext(

		sprite_index,
		image_index,

		x,

		y - hover_y,

		image_xscale * _face,

		image_yscale,

		image_angle,

		image_blend,

		image_alpha

	);

}

#endregion

//==================================================
// TILT
//==================================================
#region Tilt

function inicia_tilt(){

	tilt = 0;

	tilt_target = 0;

	tilt_speed = .20;

}

function efeito_tilt(_angle){

	tilt_target = _angle;

}

function atualiza_tilt(){

	tilt = scr_damp(
		tilt,
		tilt_target,
		tilt_speed
	);

	tilt_target = scr_damp(
		tilt_target,
		0,
		tilt_speed
	);

}

function desenha_tilt(_face = 1){

	draw_sprite_ext(

		sprite_index,
		image_index,

		x,

		y,

		image_xscale * _face,

		image_yscale,

		image_angle + tilt,

		image_blend,

		image_alpha

	);

}

#endregion