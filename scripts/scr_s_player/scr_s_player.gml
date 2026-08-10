enum PLAYER_MOVE_STATE
{
    IDLE,
    WALK
}

/// @function scr_player_setup()
/// @description Inicializa uma entidade como Player.
function scr_player_setup()
{
    //--------------------------------
    // INPUT
    //--------------------------------

    move_input_x = 0;
    move_input_y = 0;

    //--------------------------------
    // MOVIMENTO
    //--------------------------------

    move_x = 0;
    move_y = 0;

    move_target_x = 0;
    move_target_y = 0;

	move_speed_multiplier = 1;
    move_speed_base = 2.2;
	move_speed = move_speed_base * move_speed_multiplier;
    move_accel = 0.18;
    move_friction = 0.22;
	move_turn_accel  = 0.60;
	
	move_facing = 1;
	
	move_state = PLAYER_MOVE_STATE.IDLE;

    //--------------------------------
    // DIREÇÃO
    //--------------------------------

    move_dir = 0;
	
	//--------------------------------
	// COLISÃO
	//--------------------------------

	move_collisions = [];

	//--------------------------------
	// SPRITES
	//--------------------------------

	player_sprite_idle = noone;
	player_sprite_walk = noone;
	player_sprite_dying = noone;
	player_sprite_dead = noone;

    //--------------------------------
    // ESTADO
    //--------------------------------

    estado = scr_player_parado;
}

#region COLISÃO

function scr_player_collision_x()
{
    if(move_x == 0)
    {
        return;
    }

    var _next = x + move_x;

    if(place_meeting(_next, y, move_collisions))
    {
        while(!place_meeting(
            x + sign(move_x),
            y,
            move_collisions))
        {
            x += sign(move_x);
        }

        move_x = 0;
    }
    else
    {
        x = _next;
    }
}

function scr_player_collision_y()
{
    if(move_y == 0)
    {
        return;
    }

    var _next = y + move_y;

    if(place_meeting(x, _next, move_collisions))
    {
        while(!place_meeting(
            x,
            y + sign(move_y),
            move_collisions))
        {
            y += sign(move_y);
        }

        move_y = 0;
    }
    else
    {
        y = _next;
    }
}

#endregion

/// @function scr_player_input()
/// @description Atualiza o vetor de input de movimento do Player.
function scr_player_input()
{
    move_input_x =
        input_check(INPUT.RIGHT)
        - input_check(INPUT.LEFT);

    move_input_y =
        input_check(INPUT.DOWN)
        - input_check(INPUT.UP);

    //--------------------------------
    // NORMALIZAÇÃO DIAGONAL
    //--------------------------------

    var _length = point_distance(
        0,
        0,
        move_input_x,
        move_input_y
    );

    if(_length > 1)
    {
        move_input_x /= _length;
        move_input_y /= _length;
    }
}

/// @function scr_player_move()
/// @description Atualiza e aplica a movimentação do Player.
function scr_player_move()
{
	if vida <= 0 exit;
	
    //--------------------------------
    // VELOCIDADE ALVO
    //--------------------------------

    move_target_x = move_input_x * move_speed;
    move_target_y = move_input_y * move_speed;
	
	if(move_input_x > 0)
	{
	    move_facing = 1;
		efeito_tilt(4);
	}

	if(move_input_x < 0)
	{
	    move_facing = -1;
		efeito_tilt(-4);
	}

    //--------------------------------
    // ACELERAÇÃO / FRICÇÃO
    //--------------------------------

    var _amount_x;
    var _amount_y;

    if(move_input_x != 0)
    {
        _amount_x = move_accel;
		
		 // Está tentando inverter o sentido?
	    if(move_x != 0 && sign(move_x) != sign(move_target_x))
	    {
	        _amount_x = move_turn_accel;
	    }
		
    }
    else
    {
        _amount_x = move_friction;
    }

    if(move_input_y != 0)
    {
        _amount_y = move_accel;
		
		 // Está tentando inverter o sentido?
	    if(move_y != 0 && sign(move_y) != sign(move_target_y))
	    {
	        _amount_y = move_turn_accel;
	    }
    }
    else
    {
        _amount_y = move_friction;
    }

    move_x = scr_approach(
        move_x,
        move_target_x,
        _amount_x
    );

    move_y = scr_approach(
        move_y,
        move_target_y,
        _amount_y
    );

    //--------------------------------
    // DIREÇÃO
    //--------------------------------

    if(move_x != 0 || move_y != 0)
    {
        move_dir = point_direction(
            0,
            0,
            move_x,
            move_y
        );
    }

    //--------------------------------
    // APLICAR MOVIMENTO
    //--------------------------------

    //x += move_x;
    //y += move_y;
	scr_move();
}

#region ESTADOS

function scr_player_verificando_vida(){
	if(vida <= 0){
		vida = 0;
		scr_trocar_sprite(player_sprite_dead, 0);
		camera_pulse(0.8, 8);
		STATS.add_morte_player();
		estado = scr_player_morreu;
	}
}

function scr_player_morreu(){
	move_x = 0;
	move_y = 0;
	
	if resetou exit;
	
	var _qtd = irandom_range(30, 40);
	particle_burst(PARTICLE.EXP_P, x, y, _qtd);
	
	alarm[0] = FPS * 3;
	resetou = true;
	
}

/// @function scr_player_parado()
/// @description Estado parado do Player.
function scr_player_parado()
{
	scr_player_verificando_vida();
	
	scr_player_atacar();
	
	if estado == scr_player_atk exit;
	
    if(move_input_x != 0 || move_input_y != 0)
    {
        estado = scr_player_andando;
    }
}

/// @function scr_player_andando()
/// @description Estado de movimento do Player.
function scr_player_andando()
{
	scr_player_verificando_vida();
	
	scr_player_atacar();
	
	if estado == scr_player_atk exit;
	
    if(move_input_x == 0 && move_input_y == 0)
    {
        estado = scr_player_parado;
    }
}

function scr_player_atk(){
	sprite_index = spr_p_p;
	move_x = 0;
	move_y = 0;
	if(!instance_exists(obj_atk_p)){
		atacar = true;
		estado = scr_player_parado;
	}
}

#endregion

/// @function scr_player_step()
/// @description Atualiza os sistemas base do Player.
function scr_player_step()
{
    //--------------------------------
    // INPUT
    //--------------------------------

	if(estado != scr_player_atk){
		scr_player_input();
	}

    //--------------------------------
    // ESTADO
    //--------------------------------

    script_execute(estado);
	
	if estado == scr_player_atk exit;

    //--------------------------------
    // MOVIMENTO
    //--------------------------------
	
    scr_player_move();
	
	//--------------------------------
    // ANIMAÇÃO
    //--------------------------------
	
	scr_player_animation();
}

#region ANIMAÇÃO

function scr_player_animation()
{
	if vida <= 0 exit;
	
    //--------------------------------
    // MOVIMENTO
    //--------------------------------

	var _movement_threshold = 0.01;

    var _moving =
    (
        abs(move_x) > _movement_threshold ||
		abs(move_y) > _movement_threshold
    );

    //--------------------------------
    // SPRITE
    //--------------------------------

	move_state = _moving
    ? PLAYER_MOVE_STATE.WALK
    : PLAYER_MOVE_STATE.IDLE;
	
	switch(move_state)
	{
	    case PLAYER_MOVE_STATE.IDLE:
	        _sprite = player_sprite_idle;
	        break;

	    case PLAYER_MOVE_STATE.WALK:
	        _sprite = player_sprite_walk;
	    break;
			
		default:
			_sprite = player_sprite_idle;
		break;
	}

    //--------------------------------
    // TROCA
    //--------------------------------

    if(sprite_index != _sprite)
    {
        sprite_index = _sprite;
        image_index = 0;
    }
}

#endregion

#region MODIFICAR VALORES

function scr_player_set_sprites(_idle, _walk, _dying, _dead)
{
    player_sprite_idle = _idle;
    player_sprite_walk = _walk;
	player_sprite_dying = _dying;
	player_sprite_dead = _dead;
}

function scr_player_set_collisions(_collisions){
	move_collisions = _collisions;
}

#endregion

#region APIs

function scr_player_stop(){
	move_input_x = 0;
	move_input_y = 0;

	move_target_x = 0;
	move_target_y = 0;	
}

function scr_player_face(_dir){
	move_facing = sign(_dir);
}

function scr_player_is_moving(){
	return move_state == PLAYER_MOVE_STATE.WALK;	
}

#endregion