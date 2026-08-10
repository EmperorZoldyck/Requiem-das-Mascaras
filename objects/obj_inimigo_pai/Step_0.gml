/// @description Insert description here
// You can write your code in this editor

//----------------------------
// HITSTOP
//----------------------------

if (scr_hitstop() || instance_exists(obj_dialogue_box))
{
    image_speed = 0;

    // primeira frame do hitstop
    if (!hitstop_ativo)
    {
        hitstop_ativo = true;

        // guarda se tinha caminho ativo
        var _agent = global.Navigator.nav_agents[? id];

        if (_agent != undefined)
        {
            hitstop_tinha_nav = (_agent.nav_path != -1);

            if (hitstop_tinha_nav)
            {
                nav.pause();
            }
        }
    }

    exit;
}
else
{
    // voltou ao normal
    if (hitstop_ativo)
    {
        hitstop_ativo = false;

        image_speed = 1;

        // só continua se ainda fizer sentido
        if (hitstop_tinha_nav)
        {
            var _agent = global.Navigator.nav_agents[? id];

            if (_agent != undefined && _agent.nav_path != -1)
            {
                nav.resume();
            }
        }

        hitstop_tinha_nav = false;
    }
}

atualiza_hitflash();

if(vida <= 0){
	instance_destroy(id);
}

image_speed = 1;

if(vida <= 0 && !inimigo_morto)
{
    inimigo_morto = true;

    nav.stop();
}

// Knockback step
scr_knockback_step();

atualiza_squash();

// Ajustes da máscara da misericórdia
if(personalidade == PERSONALIDADE.MISERICORDIA){
	if(vida <= vida_max / 2){
		if(mascara_cura_delay > 0){
			mascara_cura_delay --;
		}else{
			
			var _cura = irandom_range(1, 3);
			vida += _cura;
			
			efeito_floating_text(x  + irandom_range(-3, 3), y - 20, "+"+string(_cura), COR_POP_VERDE);
			
			mascara_cura_delay = mascara_cura_delay_base;
			
		}
	}
}

// Ajustes da máscara da vingança
if(personalidade == PERSONALIDADE.VINGANCA){
	if(mascara_vinganca_delay > 0){
		mascara_vinganca_delay --;
		dano_final = dano_base + mascara_vinganca_stack
	}else{
		dano_final = dano_base;	
		mascara_vinganca_stack = 0;
	}
}else{
	dano_final = dano_base;
}

scr_ataque_inimigo_comum();

if(personalidade != PERSONALIDADE.NENHUMA){
	if(is_callable(estado)){
		script_execute(estado);
	}
}

/*
if(mouse_check_button_released(mb_left)){
	scr_knockback_from(
	    obj_player.x,
	    obj_player.y,
	    10
	);
}

//script_execute(estado);