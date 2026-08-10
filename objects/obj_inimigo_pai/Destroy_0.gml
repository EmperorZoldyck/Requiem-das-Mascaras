var _qtd = irandom_range(15, 25);

particle_burst(PARTICLE.EXP_INIMIGO, x, y, _qtd);

if(distance_to_object(obj_player) <= DIST_PADRAO){
	aud_play_sfx(sfx_inimigo_morrendo);
}

if(personalidade != PERSONALIDADE.NENHUMA){
	ROOM_ATUAL.remover_inimigos();
	STATS.add_morte_inimigo();
}

scr_nav_agent_destroy(id);

/// DESTROY EVENT
/// Reação em cadeia da explosão

//-----------------------------------------
// Se não possui personalidade, não explode
//-----------------------------------------
if (personalidade == PERSONALIDADE.NENHUMA)
    exit;


//-----------------------------------------
// Configuração da explosão
//-----------------------------------------
var _raio_explosao = 150;

// Guarda a personalidade antes de qualquer
// destruição/alteração de instâncias.
var _personalidade_explosao = personalidade;

var _x_explosao = x;
var _y_explosao = y;

var _forca_empurrao = forca_knockback;


//-----------------------------------------
// Lista temporária de inimigos atingidos
//-----------------------------------------
var _lista_inimigos = ds_list_create();

var _qtd_inimigos = collision_circle_list(
    _x_explosao,
    _y_explosao,
    _raio_explosao,
    obj_inimigo_pai,
    false,
    true,
    _lista_inimigos,
    false
);


if(_qtd_inimigos <= 0){
	ds_list_destroy(_lista_inimigos);
	exit;
}

//-----------------------------------------
// Processa cada inimigo atingido
//-----------------------------------------
for (var i = 0; i < _qtd_inimigos; i++)
{
    var _alvo = _lista_inimigos[|i];

    // Segurança
    if (!instance_exists(_alvo))
        continue;

    // Nunca processa o próprio inimigo que está morrendo
    if (_alvo == id)
        continue;


    //-----------------------------------------
    // Guarda informações do alvo
    //-----------------------------------------
    var _alvo_x = _alvo.x;
    var _alvo_y = _alvo.y;
    var _alvo_personalidade = _alvo.personalidade;


    //-----------------------------------------
    // DIREÇÃO DA EXPLOSÃO
    //
    // Do inimigo que morreu
    //          ↓
    //       para o alvo
    //-----------------------------------------
    var _direcao = point_direction(
        _x_explosao,
        _y_explosao,
        _alvo_x,
        _alvo_y
    );


    //-----------------------------------------
    // ALVO SEM PERSONALIDADE
    //-----------------------------------------
    if (_alvo_personalidade == PERSONALIDADE.NENHUMA)
    {
        // Destrói o inimigo vazio.
        instance_destroy(_alvo);


        //-------------------------------------
        // Cria um novo inimigo com a
        // personalidade do inimigo morto
        //-------------------------------------
        var _novo_inimigo = noone;

        switch (_personalidade_explosao)
        {
            case PERSONALIDADE.IRA:
                _novo_inimigo = instance_create_layer(
                    _alvo_x,
                    _alvo_y,
                    "Inimigos",
                    obj_inimigo_ira
                );
            break;


            case PERSONALIDADE.MISERICORDIA:
                _novo_inimigo = instance_create_layer(
                    _alvo_x,
                    _alvo_y,
                    "Inimigos",
                    obj_inimigo_misericordia
                );
            break;


            case PERSONALIDADE.OBSESSAO:
                _novo_inimigo = instance_create_layer(
                    _alvo_x,
                    _alvo_y,
                    "Inimigos",
                    obj_inimigo_obsessao
                );
            break;


            case PERSONALIDADE.VINGANCA:
                _novo_inimigo = instance_create_layer(
                    _alvo_x,
                    _alvo_y,
                    "Inimigos",
                    obj_inimigo_vinganca
                );
            break;
        }


        //-------------------------------------
        // Aplica o knockback no novo inimigo
        //-------------------------------------
        if (instance_exists(_novo_inimigo))
        {
            with (_novo_inimigo)
            {
                scr_knockback_start(
                    _direcao,
                    _forca_empurrao * mascara_knockback_resistencia
                );
            }
        }
    }


    //-----------------------------------------
    // ALVO JÁ POSSUI PERSONALIDADE
    //-----------------------------------------
    else
    {
        with (_alvo)
        {
            //---------------------------------
            // Knockback vindo da explosão
            //---------------------------------
            scr_knockback_start(
                _direcao,
                _forca_empurrao * mascara_knockback_resistencia
            );


            //---------------------------------
            // Transfere a personalidade do
            // inimigo que morreu para este alvo
            //---------------------------------
            
			if(_personalidade_explosao != _alvo_personalidade){
				scr_aplicar_mascara(
					_personalidade_explosao, true
	            );
			}
        }
    }
}


//-----------------------------------------
// Libera a lista temporária
//-----------------------------------------
ds_list_destroy(_lista_inimigos);