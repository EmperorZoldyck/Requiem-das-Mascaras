/// @description Insert description here
// You can write your code in this editor

//Planta
scr_foliage_register_affector(id);

cursor_set_interaction(CURSOR_CONTEXT.ATTACK);

event_inherited();

efeito_hitflash();

// Registrando
if(!ROOM_ATUAL.comecou){
	ROOM_ATUAL.add_inimigos();
}

sep_x = 0;
sep_y = 0;

sep_damp = 0.7;

sep_strength = 1;

separation_radius = 16;

separation_max_force = 1.5;

#region Efeitos

inicia_squash();

#endregion

#region Combate

vida_max = 30;

if(room == rm_bairro01){
	vida_max = irandom_range(15, 20);
}else{
	vida_max = irandom_range(20, 25);	
}

vida = vida_max;

delay_atacar_player_base = FPS;
delay_atacar_player = delay_atacar_player_base;

#endregion

#region Características

personalidade = PERSONALIDADE.IRA;

#endregion

#region Knocoback

// Knockback
scr_knockback_setup();

// Configurando as colisões
scr_knockback_set_collision(obj_colisao);

// Mudando o peso
scr_knockback_set_weight(1);

// Lista de inimigos atingidos no knockback
lista_colisao = ds_list_create();
lista_knockback = ds_list_create();

// Resetar lista knockback
resetar_lista = function(){
	ds_list_clear(lista_knockback);	
}

// Callback ao parar
knockback_on_end = resetar_lista;

// Atingir inimigos
atingir_inimigos = function(){

    if (!ds_exists(lista_colisao, ds_type_list))
    {
        lista_colisao = ds_list_create();
    }

    if (!ds_exists(lista_knockback, ds_type_list))
    {
        lista_knockback = ds_list_create();
    }

    ds_list_clear(lista_colisao);

	var _qtd = instance_place_list(
        x,
        y,
        obj_inimigo_pai,
        lista_colisao,
        false
    );
	
	// Se atingi alguém
	var _atingiu = false;
	
	for (var i = 0; i < _qtd; i++)
    {
        var _outro = lista_colisao[| i];


        // Instância destruída
        if (!instance_exists(_outro))
            continue;


        // Ignora a si mesmo
        if (_outro == id)
            continue;


        // Já acertou durante esse knockback
        if (ds_list_find_index(lista_knockback, _outro) != -1)
            continue;


        // Marca como atingido
        ds_list_add(lista_knockback, _outro);

        with (_outro)
        {
            // Não reage se já está em knockback
            if (scr_knockback_is_active())
                exit;


            if (personalidade != PERSONALIDADE.NENHUMA)
            {
				// Também tira vida
				vida -= irandom_range(3, 7);
				
				if (vida <= 0)
				{
					
					if(distance_to_object(obj_player) <= DIST_PADRAO){
						camera_shake(5);
					}
					
					instance_destroy();
					
					_atingiu = true;
				    exit;
				}
				
                // Apenas empurra
                scr_knockback_from(
                    other.x,
                    other.y,
                    irandom_range(8, 10)
                );
				
				
				/*
				var _x = x;
				var _y = y - 20;
				var _texto = choose("CUIDADO AI...", "OH, DROGA", "##@!#&");
				var _cor = choose(c_red, c_purple);
				efeito_floating_text(_x, _y, _texto, _cor);
				*/
				
				if(distance_to_object(obj_player) <= DIST_PADRAO){
					camera_shake(5);
				}
				
				var _qtd_blood = irandom_range(15, 20);
				var _dir_blood = irandom_range(1, 360);
				blood_emit(x, y, _qtd_blood, _dir_blood);
				
				_atingiu = true;
            }
            else
            {
                var _inimigo_novo = noone;

                switch(other.personalidade)
                {
                    case PERSONALIDADE.IRA:
                        _inimigo_novo = instance_create_layer(
                            x,
                            y,
                            "Inimigos",
                            obj_inimigo_ira
                        );
                    break;


                    case PERSONALIDADE.MISERICORDIA:
                        _inimigo_novo = instance_create_layer(
                            x,
                            y,
                            "Inimigos",
                            obj_inimigo_misericordia
                        );
                    break;


                    case PERSONALIDADE.OBSESSAO:
                        _inimigo_novo = instance_create_layer(
                            x,
                            y,
                            "Inimigos",
                            obj_inimigo_obsessao
                        );
                    break;


                    case PERSONALIDADE.VINGANCA:
                        _inimigo_novo = instance_create_layer(
                            x,
                            y,
                            "Inimigos",
                            obj_inimigo_vinganca
                        );
                    break;
                }


                if (_inimigo_novo != noone)
                {
                    with (_inimigo_novo)
                    {
                        // Continua o knockback da reação
                        scr_knockback_from(
                            other.x,
                            other.y,
                            irandom_range(8, 10)
                        );
                    }

					// Efeitos
					/*var _x = x;
					var _y = y - 20;
					var _texto = choose("QUE REAÇÃO!!", "VEM COMIGO", "BRUTAL...");
					var _cor = choose(c_red, c_purple);
					efeito_floating_text(_x, _y, _texto, _cor);
					*/
				
					if(distance_to_object(obj_player) <= DIST_PADRAO){
						camera_shake(5);
					}
				
					var _qtd_blood = irandom_range(15, 20);
					var _dir_blood = irandom_range(1, 360);
					blood_emit(x, y, _qtd_blood, _dir_blood);

                    // Remove o inimigo sem personalidade
                    instance_destroy();
					
					_atingiu = true;
                }
            }
        }
		
    }
	
	// Se atingi alguém
	if(_atingiu){
		
		if(distance_to_object(obj_player) <= DIST_PADRAO){
			aud_play_sfx(sfx_hit_inimigo_padrao);
		}
		
		efeito_squash(1.5, 0.6);
	}
}

// Callback em step
knockback_on_step = atingir_inimigos;

knockback_squash = function(){
	efeito_squash(0.7, 1.4);
}

knockback_on_start = knockback_squash//efeito_squash(0.7, 1.4);

#endregion

#region Máscaras

// Padrões
forca_knockback = 7;
dano_base = 5;
dano_final = dano_base;

// Máscara atual
personalidade = PERSONALIDADE.IRA;

// =====================
// IRA
// =====================

// Multiplicador do knockback causado
mascara_knockback_mult = 1;


// =====================
// MISERICÓRDIA
// =====================

// Delay para curar
mascara_cura_delay_base = irandom_range(FPS * 3, FPS * 5);
mascara_cura_delay = mascara_cura_delay_base;

// Cura ao causar dano
mascara_cura_hit = 0;

// Regeneração passiva (inimigos)
mascara_regeneracao = 0;


// =====================
// OBSESSÃO
// =====================

// Resistência ao knockback recebido
mascara_knockback_resistencia = 1;


// =====================
// VINGANÇA
// =====================

// Delay
mascara_vinganca_delay_base = FPS * 3;
mascara_vinganca_delay = mascara_vinganca_delay_base;

// Quantidade de acúmulos
mascara_vinganca_stack = 0;

// Bônus por acúmulo
mascara_vinganca_bonus = 0;

#endregion

hit = false;
imagescale = 1;

delay_atualizar_nav_base = FPS div 2;
delay_atualizar_nav = delay_atualizar_nav_base;

ultimo_x_player = 0;
ultimo_y_player = 0;

destino = noone;

nav = scr_nav_agent_create(id);

#region Estados

pode_ver_player = function()
{
    if (!instance_exists(obj_player))
        return false;

    if (obj_player.vida <= 0)
        return false;

    if (point_distance(x, y, obj_player.x, obj_player.y) > DIST_PADRAO / 2)
        return false;

    if (collision_line(
        x,
        y,
        obj_player.x,
        obj_player.y,
        obj_colisao,
        false,
        true
    ))
    {
        return false;
    }

    return true;
}


//---------------------------------------------------------
// PERSEGUINDO
//---------------------------------------------------------

inimigo_perseguindo = function()
{
    if (obj_player.vida <= 0)
    {
        nav.stop();
        exit;
    }


    if (pode_ver_player())
    {
        ultimo_x_player = obj_player.x;
        ultimo_y_player = obj_player.y;


        delay_atualizar_nav--;


        if(delay_atualizar_nav <= 0)
        {
            delay_atualizar_nav = delay_atualizar_nav_base;


            nav.goto(
                ultimo_x_player,
                ultimo_y_player
            );
        }


        imagescale = (obj_player.x >= x) ? 1 : -1;
    }
    else
    {
        nav.goto(
            ultimo_x_player,
            ultimo_y_player
        );

        estado = inimigo_investigando;
    }
}



//---------------------------------------------------------
// INVESTIGANDO
//---------------------------------------------------------

inimigo_investigando = function()
{
    if (obj_player.vida <= 0)
    {
        nav.stop();
        exit;
    }


    if (pode_ver_player())
    {
        delay_atualizar_nav = 0;

        estado = inimigo_perseguindo;
        exit;
    }


    imagescale = (ultimo_x_player >= x) ? 1 : -1;


    if(point_distance(
        x,
        y,
        ultimo_x_player,
        ultimo_y_player
    ) <= 16)
    {
        nav.stop();

        destino = noone;

        estado = inimigo_procurando_local;
    }
}



//---------------------------------------------------------
// PATRULHA
//---------------------------------------------------------

inimigo_procurando_local = function()
{
    if (pode_ver_player())
    {
        ultimo_x_player = obj_player.x;
        ultimo_y_player = obj_player.y;

        delay_atualizar_nav = 0;

        nav.stop();

        estado = inimigo_perseguindo;

        exit;
    }


    // já possui destino
    if(instance_exists(destino))
    {
        imagescale = (destino.x >= x) ? 1 : -1;
        exit;
    }


    var _qtd = instance_number(obj_local_inimigo);


    if(_qtd <= 0)
        exit;



    repeat(_qtd)
    {
        var _local = instance_find(
            obj_local_inimigo,
            irandom(_qtd - 1)
        );


        if(!instance_exists(_local))
            continue;


        destino = _local;


        nav.goto(
            destino.x,
            destino.y
        );


        imagescale = (destino.x >= x) ? 1 : -1;


        exit;
    }
}

#endregion

nav.on("on_destination_reached", function(_owner)
{
    with(_owner)
    {
        switch(estado)
        {
            case inimigo_procurando_local:

                destino = noone;

            break;


            case inimigo_investigando:

                destino = noone;

                estado = inimigo_procurando_local;

            break;
        }
    }
});

hitstop_ativo = false;
hitstop_tinha_nav = false;

nav.set_speed(irandom_range(8,14) / 10);

inimigo_morto = false;

estado = inimigo_procurando_local;

/*
randomize();
caminho = path_add();

hveloc = 0;
vveloc = 0;
veloc = random_range(1.4, 2.2);
dir = 0;
alvo_x = 0;
alvo_y = 0;

empurrar_dir = 0;
empurrar_veloc = 0;
hit = false;

//meu_spawn = noone;

imagescale = 1;

//pode_atacar = true;

//local_nasc = noone;

//tempo_para_atacar = irandom_range(room_speed * 2, room_speed * 4);
tempo_para_atacar = room_speed/2;
tempo_ataque = 0;
vida_max = 60;
vida = vida_max;

definiu_destino = false;
tempo_parado = 0;
tempo_ficar_parado = irandom_range(room_speed * 2, room_speed * 4);

destino_x = 0;
destino_y = 0;

dist_agressivo = 100;
dist_calmo = 140;
//dist_ataque = 40;

//atacou = false;

local_destino = noone;

nome = "i01";

estado = scr_inimigo_pai;