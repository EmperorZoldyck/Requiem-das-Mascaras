//----------------------------
// HITSTOP
//----------------------------

if(scr_hitstop())
{
    image_speed = 0;
    exit;
}
else
{
    image_speed = 1;
}

scr_knockback_step();

vida--;

if(vida <= 0)
{
	instance_destroy();
}

if (knockback_active)
{
    //==========================================================
    // Posição intermediária (preenche o espaço entre os frames)
    //==========================================================

    var _mx = (x + xprevious) * 0.5;
    var _my = (y + yprevious) * 0.5;

    // Pequena variação para quebrar o padrão
    var _rx = random_range(-1, 1);
    var _ry = random_range(-1, 1);

    //==========================================================
    // PEDRA
    //==========================================================

    if (sprite_index == spr_destroco_pedra)
    {
        part_type_orientation(
            global.rastro_pedra,
            knockback_dir - 8,
            knockback_dir + 8,
            0,
            0,
            false
        );

        // Partícula principal
        part_particles_create(
            global._ps_rastros,
            x + _rx,
            y + _ry,
            global.rastro_pedra,
            1
        );

        // Partícula intermediária
        part_particles_create(
            global._ps_rastros,
            _mx,
            _my,
            global.rastro_pedra,
            1
        );
    }


    //==========================================================
    // FOGO
    //==========================================================

    if (sprite_index == spr_destroco_bomba)
    {
        part_type_orientation(
            global.rastro_fogo,
            knockback_dir - 12,
            knockback_dir + 12,
            0,
            0,
            false
        );

        part_particles_create(
            global._ps_rastros,
            x + _rx,
            y + _ry,
            global.rastro_fogo,
            1
        );

        part_particles_create(
            global._ps_rastros,
            _mx,
            _my,
            global.rastro_fogo,
            1
        );
    }


    //==========================================================
    // TIRO (RAÍZES)
    //==========================================================

    if (sprite_index == spr_destroco_tiro)
    {
        part_type_orientation(
            global.rastro_tiro,
            knockback_dir - 5,
            knockback_dir + 5,
            0,
            0,
            false
        );

        part_particles_create(
            global._ps_rastros,
            x + _rx,
            y + _ry,
            global.rastro_tiro,
            1
        );

        part_particles_create(
            global._ps_rastros,
            _mx,
            _my,
            global.rastro_tiro,
            1
        );
    }
}
atualiza_squash();

if(knockback_active)
{
	var _forca = clamp(
		knockback_speed / knockback_force,
		0,
		1
	);

	efeito_squash(
		1 + _forca * 0.5,
		1 - _forca * 0.3
	);
}

var _bomba = instance_place(
	x,
	y,
	obj_bomba
);


if(_bomba != noone)
{
	if(sprite_index != spr_destroco_tiro){
		colidir_bomba(_bomba);

		instance_destroy();
	}
}

var _i = instance_place(x, y, obj_inimigo_especial_01);

if (_i != noone)
{
    if (!_i.enterrado && !_i.queimado && sprite_index == spr_destroco_bomba)
    {
        with (_i)
        {
            queimado = true;
            estado = inimigo_queimado;
        }
    }
}

if(sprite_index == spr_destroco_bomba){
	
	var _inimigo = instance_place(
	    x,
	    y,
	    obj_inimigo_pai
	);


	if(_inimigo != noone)
	{

	    // Evita acertar o mesmo inimigo novamente

	    if(ds_list_find_index(
	        lista_inimigos_acertados,
	        _inimigo
	    ) == -1)
	    {

	        ds_list_add(
	            lista_inimigos_acertados,
	            _inimigo
	        );


	        with(_inimigo)
	        {

	            // Ignora inimigos sem personalidade

	            if(personalidade == PERSONALIDADE.NENHUMA)
	                exit;


	            //--------------------------------
	            // DANO
	            //--------------------------------

	            vida -= other.dano;
				
				efeito_floating_text(x + irandom_range(-3, 3), y - 20, "-"+string(other.dano), COR_POP_VERMELHO);

				if(distance_to_object(obj_player) <= DIST_PADRAO){
					camera_shake(3);
				}

	            vida = clamp(
	                vida,
	                0,
	                vida_max
	            );
				
				efeito_hitflash(COR_POP_AMARELO, 0.7);
				
				if(distance_to_object(obj_player) <= DIST_PADRAO){
					aud_play_sfx(sfx_hit_inimigo_padrao);
				}

	            //--------------------------------
	            // KNOCKBACK
	            //--------------------------------

	            if(!knockback_active)
	            {
	                scr_knockback_start(
	                    other.direction + 180,
	                    other.forca_knockback
	                );
	            }

	        }

	    }

	}
	
}

if(instance_exists(obj_player)){
	
	var _p = obj_player;
	
	if sprite_index != spr_destroco_tiro exit;
	
	var _p = instance_place(x, y, _p);
	
	if(_p){
		
		if _p.tomar_dano == false exit
		
		if _p.dash_active == true exit
		
		with(_p){
			
			var _dir_blood = irandom(359);
			var _cor = c_red;
			var _qtd_blood = irandom_range(10, 15);
			var _dano = irandom_range(3, 5);
			var _empurrao = 5;
			
			if(personalidade == PERSONALIDADE.VINGANCA)
			{
			    mascara_vinganca_stack++;

			    mascara_vinganca_delay = mascara_vinganca_delay_base;
			}
			
			vida = max(0, vida - _dano);
			
			efeito_hitflash(COR_POP_AMARELO, 0.7);
		
			blood_emit(x, y, _qtd_blood, _dir_blood);
			efeito_floating_text(
		        x + irandom_range(-3, 3),
		        y - 30,
		        "-" + string(_dano),
		        COR_POP_VERMELHO
		    );
		
			scr_knockback_from(
				other.x,
				other.y,
				_empurrao
			);
			
			camera_pulse(0.92,6);
			
			aud_play_sfx(sfx_hit_player);
			
			tomar_dano = false;
			
		}
		
	}
	
}