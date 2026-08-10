function scr_player_atacar(){
	if (!atacar || instance_exists(obj_atk_p) || personalidade == PERSONALIDADE.NENHUMA) exit;
	
	if(timer_combate < timer_combate_max){
		timer_combate ++;
	}else{
		timer_combate = timer_combate_max;
		
		if (input_check(INPUT.ATTACK)){
		    timmer_combate = 0;
		    atacar = false;
			
			efeito_squash(
			    0.85,
			    1.20
			);

		    var _layer = "Player";
		    var _dir = point_direction(x, y, global.x_cursor, global.y_cursor);
		    var _dist = 5;

		    var _x = x + lengthdir_x(_dist, _dir);
		    var _y = y + lengthdir_y(_dist, _dir); // atenção ao Y

		    var _ataque = instance_create_layer(_x, _y, _layer, obj_atk_p);

		    if (_dir >= 45 && _dir < 135)
		    {
		        // Cima
		        _ataque.sprite_index = spr_p_atk_c;
		        _ataque.mask_index   = spr_p_atk_c_colisao;
		    }
		    else if (_dir >= 135 && _dir < 225)
		    {
		        // Esquerda
		        _ataque.sprite_index = spr_p_atk_e;
		        _ataque.mask_index   = spr_p_atk_e_colisao;
		    }
		    else if (_dir >= 225 && _dir < 315)
		    {
		        // Baixo
		        _ataque.sprite_index = spr_p_atk_b;
		        _ataque.mask_index   = spr_p_atk_b_colisao;
		    }
		    else
		    {
		        // Direita
		        _ataque.sprite_index = spr_p_atk_d;
		        _ataque.mask_index   = spr_p_atk_d_colisao;
		    }
			
			_ataque.dono = id;
			_ataque.offx = _x - x;
			_ataque.offy = _y - y;

		    estado = scr_player_atk;
			
			exit;
		}
		
	}
	
}

#region Ataque do jogador

function scr_verificar_colisao_inimigos(){
	// Garante que a lista existe
	if (!ds_exists(lista_inimigos, ds_type_list))
	{
	    lista_inimigos = ds_list_create();
	}

	// Limpa a lista
	ds_list_clear(lista_inimigos);

	// Pegando a quantidade de inimigos
	var _qtd_inimigos = instance_place_list(
	    x, y,
	    obj_inimigo_pai,
	    lista_inimigos,
	    false
	);

	// Verificando cada inimigo
	for (var i = 0; i < _qtd_inimigos; i++)
	{
	    var _inimigo = lista_inimigos[| i];

		// Se o inimigo não existe mais
	    if (!instance_exists(_inimigo))
	        continue;

		// Se ele já foi atingido
	    if (ds_list_find_index(colisao_inimigos, _inimigo) != -1)
	        continue;

		// Caso ele passe das duas verificações, vai entrar na lista de atingidos
	    ds_list_add(colisao_inimigos, _inimigo);

		// O que vou fazer com ele?
	    with (_inimigo)
	    {
	        
			//Se ele é vazio
			if(personalidade == PERSONALIDADE.NENHUMA){
				
				var _qtd_particulas = irandom_range(15, 20);
				
				var _inimigo_novo = noone;
				
				switch(other.mascara_p){
					case PERSONALIDADE.IRA:
						_inimigo_novo = instance_create_layer(x, y,"Inimigos", obj_inimigo_ira);
						particle_burst(PARTICLE.EXP_IRA, x, y, _qtd_particulas);
					break;
					
					case PERSONALIDADE.MISERICORDIA:
						_inimigo_novo = instance_create_layer(x, y,"Inimigos", obj_inimigo_misericordia);
						particle_burst(PARTICLE.EXP_MISERICORDIA, x, y, _qtd_particulas);
					break;
					
					case PERSONALIDADE.OBSESSAO:
						_inimigo_novo = instance_create_layer(x, y,"Inimigos", obj_inimigo_obsessao);
						particle_burst(PARTICLE.EXP_OBSESSAO, x, y, _qtd_particulas);
					break;
					
					case PERSONALIDADE.VINGANCA:
						_inimigo_novo = instance_create_layer(x, y,"Inimigos", obj_inimigo_vinganca);
						particle_burst(PARTICLE.EXP_VINGANCA, x, y, _qtd_particulas);
						
					break;
				}
				
				if _inimigo_novo == noone continue;
				
				var _empurrao = other.forca_empurrao;
				
				with(_inimigo_novo){
					
					var _dir = point_direction(obj_player.x, obj_player.y, global.x_cursor, global.y_cursor);
					scr_knockback_start(
						_dir,
						_empurrao * mascara_knockback_resistencia
					);
					
					efeito_hitflash(COR_POP_AMARELO, 0.7);
					
				}
				
				/*efeito_floating_text(
				    x,
				    y - 20,
				    choose("JUSTIÇA!", "SUBJULGADO", "SENTENÇA!!!"),
				    COR_POP_VERMELHO
				);*/
				
				camera_shake(5);
				
				scr_aplicar_dano(other, false);
				
				efeito_hitstop(true, 6, 2);
				
				aud_play_sfx(sfx_hit_inimigo_padrao);
				
				instance_destroy();
				
			}else{
				
				var _empurrao = other.forca_empurrao;
				
				/*efeito_floating_text(
				    x,
				    y - 20,
				    choose("MORRA!", "SENTENCIADO!", "HAHAHA"),
				    choose(c_red, c_purple)
				);*/
				
				camera_shake(5);
				
				var _dir = point_direction(obj_player.x, obj_player.y, global.x_cursor, global.y_cursor);
				scr_knockback_start(
					_dir,
					_empurrao * mascara_knockback_resistencia
				);
				
				if(personalidade == PERSONALIDADE.VINGANCA)
				{
				    mascara_vinganca_stack++;

				    mascara_vinganca_delay = mascara_vinganca_delay_base;
				}
				
				if(other.mascara_p == PERSONALIDADE.VINGANCA)
				{

				    obj_player.mascara_vinganca_delay = obj_player.mascara_vinganca_delay_base;
				}
				
				scr_aplicar_dano(other);
				
				efeito_hitflash(COR_POP_AMARELO, 0.7);
				
				efeito_hitstop(true, 6, 2);
				
			}
	    }
	}
	
	var _ie = instance_place(x, y, obj_inimigo_especial_02);
	
	if(_ie){
	var _inimigo_especial = _ie;
	
		//if(place_meeting(x, y, _inimigo_especial)){
			with(_inimigo_especial){
				var _empurrao = other.forca_empurrao;
			
				if(!knockback_active){
					var _dir = point_direction(obj_player.x, obj_player.y, global.x_cursor, global.y_cursor);
					scr_knockback_start(
						_dir,
						_empurrao
					);
					
					if(estado != inimigo_tonto){
						if(!audio_is_playing(sfx_hit_inimigo_fogo)){
							aud_play_sfx(sfx_hit_inimigo_fogo);
						}
					}
					
					efeito_hitflash(COR_POP_AMARELO, 0.7);
				}
			}
		//}
	}
	
}

function scr_aplicar_dano(_atacante, _pop = true)
{
    //--------------------------------
    // Cura (Misericórdia)
    //--------------------------------

    if (_atacante.misericordia)
    {
        if (_atacante.dono.vida > 0 && _atacante.dono.vida < _atacante.dono.vida_max)
        {
            var _cura = irandom_range(
                2,
                _atacante.dono.mascara_cura_hit
            );

            _atacante.dono.vida += _cura;
            _atacante.dono.vida = clamp(
                _atacante.dono.vida,
                0,
                _atacante.dono.vida_max
            );

            efeito_floating_text(
                _atacante.x +irandom_range(-3, 3),
                _atacante.y - 20,
                "+" + string(_cura),
                COR_POP_VERDE
            );
        }
    }

    //--------------------------------
    // Dano
    //--------------------------------

    var _dano = _atacante.dano;

    vida -= _dano;
    vida = clamp(vida, 0, vida_max);

    //--------------------------------
    // Sangue
    //--------------------------------

    blood_emit(
        x,
        y,
        irandom_range(15,20),
        irandom_range(1,360)
    );
	
	aud_play_sfx(sfx_hit_inimigo_padrao);

    //--------------------------------
    // Texto
    //--------------------------------

	if(_pop){
	    efeito_floating_text(
	        x + irandom_range(-3, 3),
	        y - 20,
	        "-" + string(_dano),
	        COR_POP_VERMELHO
	    );
	}
}

#endregion