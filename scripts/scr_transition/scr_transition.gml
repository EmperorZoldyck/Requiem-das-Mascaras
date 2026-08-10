//========================================
// PACKAGE_TRANSITION
// Sistema de transição de tela baseado em tiles (efeitos de
// fade-out/fade-in controlados por um grid de atrasos por tile).
// Versão: 1.0.0
//========================================

#region Configuration

/// @function scr_transition_setup()
/// @description Inicializa global.transition com a configuração
/// padrão do package. Deve ser chamada uma única vez (ex: no início
/// do jogo) antes de usar qualquer outra função deste package.
function scr_transition_setup()
{
    global.transition = {};

    global.transition.default_sprite =
        spr_transition_square_32;

    global.transition.default_color =
        make_colour_rgb(21, 19, 29);

    global.transition.default_layer =
        "Transitions";

    global.transition.default_direction =
        TRANSITION_DIRECTION.TETRIS_FALL;
}

#endregion


#region Initialization

/// @function scr_transition_initialize(_obj)
/// @description Fonte única de verdade para todo valor derivado da
/// configuração de uma instância de transição (sprite, direção,
/// etc.). Recalcula as dimensões da sprite, o tamanho do grid, os
/// atrasos e quaisquer estruturas auxiliares específicas da direção.
/// Seguro para chamar várias vezes: executar de novo (ex: depois que
/// a API pública altera a configuração da instância) sempre deixa a
/// instância totalmente e consistentemente inicializada, sem
/// depender da ordem de execução.
/// @param {Id.Instance} _obj A instância de transição a inicializar.
function scr_transition_initialize(_obj)
{
    // Libera qualquer recurso de uma inicialização anterior antes de
    // recalcular, para que reinicializar nunca vaze memória.
    scr_transition_free_grid_resources(_obj);

    //----------------------------------------
    // SPRITE
    //----------------------------------------

    _obj.sprite_width_transition =
        sprite_get_width(_obj.sprite_transition);

    _obj.sprite_height_transition =
        sprite_get_height(_obj.sprite_transition);

    _obj.sprite_frames =
        sprite_get_number(_obj.sprite_transition);
		
	_obj.sprite_increment =
		sprite_get_speed(_obj.sprite_transition)/FPS;

    //----------------------------------------
    // GRID
    //----------------------------------------

    _obj.x_max =
        display_get_gui_width()
        div _obj.sprite_width_transition;

    _obj.y_max =
        display_get_gui_height()
        div _obj.sprite_height_transition;

    //----------------------------------------
    // MAXIMUM DELAY
    //----------------------------------------

    _obj.max_delay =
    scr_transition_get_max_delay(
        _obj.direction_transition,
        _obj.x_max,
        _obj.y_max
    );

    //----------------------------------------
    // RANDOM_FILL HELPER DATA
    //----------------------------------------

    if (_obj.direction_transition == TRANSITION_DIRECTION.RANDOM_FILL)
    {
        _obj.grid_random =
        ds_grid_create(
            _obj.x_max + 1,
            _obj.y_max + 1
        );

        for (var _yy = 0; _yy <= _obj.y_max; _yy++)
        {
            for (var _xx = 0; _xx <= _obj.x_max; _xx++)
            {
                _obj.grid_random[# _xx, _yy] =
                    random(_obj.max_delay * .5);
            }
        }
    }

    //----------------------------------------
    // TETRIS_FALL HELPER DATA
    //----------------------------------------

    if (_obj.direction_transition == TRANSITION_DIRECTION.TETRIS_FALL)
    {
        _obj.column_array =
        array_create(_obj.x_max + 1);

        for (var _xx = 0; _xx <= _obj.x_max; _xx++)
        {
            _obj.column_array[_xx] =
                random(_obj.max_delay * .5);
        }
    }

    //----------------------------------------
    // FINAL FRAME INDEX
    //----------------------------------------

    _obj.final_frame_index =
        _obj.sprite_frames
        + _obj.max_delay;
}

/// @function scr_transition_free_grid_resources(_obj)
/// @description Destrói o ds_grid alocado para a direção
/// RANDOM_FILL, caso exista. Usado tanto quando a instância é
/// reinicializada (para não vazar o grid anterior) quanto quando a
/// instância é destruída.
/// @param {Id.Instance} _obj A instância de transição a limpar.
function scr_transition_free_grid_resources(_obj)
{
    if (variable_instance_exists(_obj, "grid_random"))
    {
        if (ds_exists(_obj.grid_random, ds_type_grid))
        {
            ds_grid_destroy(_obj.grid_random);
        }
    }
}

#endregion


#region Delay Calculation

/// @function scr_transition_get_max_delay(_direction, _xmax, _ymax)
/// @description Retorna o maior atraso possível por tile para uma
/// determinada direção e tamanho de grid. Usado para saber quantos
/// frames extras a animação precisa além da própria contagem de
/// frames da sprite, para que todo tile termine sua animação.
/// @param {Real} _direction Um dos valores de TRANSITION_DIRECTION.
/// @param {Real} _xmax Maior índice de coluna no grid de tiles.
/// @param {Real} _ymax Maior índice de linha no grid de tiles.
/// @returns {Real} O atraso máximo, em frames.
function scr_transition_get_max_delay(_direction, _xmax, _ymax)
{
    switch (_direction)
    {
        case TRANSITION_DIRECTION.HOR_LR:
        case TRANSITION_DIRECTION.HOR_RL:
            return _xmax;

        case TRANSITION_DIRECTION.VER_TB:
        case TRANSITION_DIRECTION.VER_BT:
            return _ymax;

        case TRANSITION_DIRECTION.DIAG_TL:
        case TRANSITION_DIRECTION.DIAG_TR:
        case TRANSITION_DIRECTION.DIAG_BL:
        case TRANSITION_DIRECTION.DIAG_BR:
            return _xmax + _ymax;

        case TRANSITION_DIRECTION.RADIAL_OUT:
        case TRANSITION_DIRECTION.RADIAL_IN:
            return point_distance(0, 0, _xmax, _ymax);

        case TRANSITION_DIRECTION.WAVE_HOR:
            return _ymax + 10;

        case TRANSITION_DIRECTION.WAVE_VER:
            return _xmax + 10;

        case TRANSITION_DIRECTION.RANDOM_FILL:
            return _xmax + _ymax;

        case TRANSITION_DIRECTION.CHECKER:
            return 1;

        case TRANSITION_DIRECTION.SHOCKWAVE_CENTER:
        case TRANSITION_DIRECTION.SHOCKWAVE_TL:
        case TRANSITION_DIRECTION.SHOCKWAVE_TR:
        case TRANSITION_DIRECTION.SHOCKWAVE_BL:
        case TRANSITION_DIRECTION.SHOCKWAVE_BR:
            return point_distance(0, 0, _xmax, _ymax);

        case TRANSITION_DIRECTION.TETRIS_FALL:
            return _xmax + _ymax;
    }

    return 0;
}

/// @function scr_transition_get_delay(_obj, _xx, _yy)
/// @description Retorna quantos frames a animação de um tile
/// específico deve atrasar, com base na direção da instância. É
/// isso que produz o formato característico de cada direção (wipe,
/// diagonal, radial, onda, aleatório, xadrez, shockwave, tetris).
/// @param {Id.Instance} _obj A instância de transição.
/// @param {Real} _xx Índice de coluna do tile.
/// @param {Real} _yy Índice de linha do tile.
/// @returns {Real} O atraso, em frames, para esse tile.
function scr_transition_get_delay(_obj, _xx, _yy)
{
    switch (_obj.direction_transition)
    {
        case TRANSITION_DIRECTION.HOR_LR:
            return _xx;

        case TRANSITION_DIRECTION.HOR_RL:
            return _obj.x_max - _xx;

        case TRANSITION_DIRECTION.VER_TB:
            return _yy;

        case TRANSITION_DIRECTION.VER_BT:
            return _obj.y_max - _yy;

        case TRANSITION_DIRECTION.DIAG_TL:
            return _xx + _yy;

        case TRANSITION_DIRECTION.DIAG_TR:
            return (_obj.x_max - _xx) + _yy;

        case TRANSITION_DIRECTION.DIAG_BL:
            return _xx + (_obj.y_max - _yy);

        case TRANSITION_DIRECTION.DIAG_BR:
            return (_obj.x_max - _xx) + (_obj.y_max - _yy);

        case TRANSITION_DIRECTION.RADIAL_OUT:

            var _cx = _obj.x_max * .5;
            var _cy = _obj.y_max * .5;

            return point_distance(_xx, _yy, _cx, _cy);

        case TRANSITION_DIRECTION.RADIAL_IN:

            var _cx = _obj.x_max * .5;
            var _cy = _obj.y_max * .5;

            return _obj.max_delay
                - point_distance(_xx, _yy, _cx, _cy);

        case TRANSITION_DIRECTION.WAVE_HOR:

            return _yy
                + sin(_xx * .5) * 3;

        case TRANSITION_DIRECTION.WAVE_VER:

            return _xx
                + sin(_yy * .5) * 3;

        case TRANSITION_DIRECTION.RANDOM_FILL:

            return _obj.grid_random[# _xx, _yy];

        case TRANSITION_DIRECTION.CHECKER:

            return ((_xx + _yy) mod 4);

        case TRANSITION_DIRECTION.SHOCKWAVE_CENTER:

            var _cx = _obj.x_max * .5;
            var _cy = _obj.y_max * .5;

            return point_distance(_xx, _yy, _cx, _cy);

        case TRANSITION_DIRECTION.SHOCKWAVE_TL:

            return point_distance(_xx, _yy, 0, 0);

        case TRANSITION_DIRECTION.SHOCKWAVE_TR:

            return point_distance(_xx, _yy, _obj.x_max, 0);

        case TRANSITION_DIRECTION.SHOCKWAVE_BL:

            return point_distance(_xx, _yy, 0, _obj.y_max);

        case TRANSITION_DIRECTION.SHOCKWAVE_BR:

            return point_distance(
                _xx,
                _yy,
                _obj.x_max,
                _obj.y_max
            );

        case TRANSITION_DIRECTION.TETRIS_FALL:

            return _obj.column_array[_xx]
                + _yy
                + sin(_yy * .5);
    }

    return 0;
}

#endregion


#region Drawing

/// @function scr_transition_draw_tile(_obj, _xx, _yy, _delay)
/// @description Desenha um único tile do grid da transição no frame
/// de animação implicado pelo índice de sprite atual da instância e
/// pelo atraso deste tile.
/// @param {Id.Instance} _obj A instância de transição.
/// @param {Real} _xx Índice de coluna do tile.
/// @param {Real} _yy Índice de linha do tile.
/// @param {Real} _delay Atraso, em frames, para esse tile (vindo de
/// scr_transition_get_delay).
function scr_transition_draw_tile(_obj, _xx, _yy, _delay)
{
    var _frame =
    clamp(
        _obj.current_sprite - _delay,
        0,
        _obj.sprite_frames - 1
    );

    draw_sprite_ext(
        _obj.sprite_transition,
        _frame,
        _xx * _obj.sprite_width_transition,
        _yy * _obj.sprite_height_transition,
        1,
        1,
        0,
        _obj.sprite_color,
        1
    );
}

#endregion


#region Public API

/// @function scr_transition_create(_room, _direction, _sprite, _color, _layer, _restart)
/// @description Cria uma instância de transição configurada com os
/// parâmetros informados (ou com os padrões do package). Esta é a
/// função base por trás de scr_transition_open() e
/// scr_transition_close(); chame-a diretamente quando precisar de
/// controle total sobre a transição. Falha silenciosamente
/// (retorna noone) se já existir uma transição ativa ou se a layer
/// de destino não existir.
/// @param {Asset.GMRoom, Constant.NoOne} [_room] Room para ir quando
/// a fase OUT terminar. Use noone para apenas fechar/abrir sem
/// trocar de room.
/// @param {Real} [_direction] Um dos valores de TRANSITION_DIRECTION.
/// @param {Asset.GMSprite} [_sprite] Sprite usada para desenhar cada
/// tile.
/// @param {Constant.Color} [_color] Cor com a qual a sprite é
/// mesclada (blend).
/// @param {String} [_layer] Layer onde a instância de transição é
/// criada.
/// @param {Bool} [_restart] Se true (e _room for noone), reinicia a
/// room atual quando a fase OUT terminar.
/// @returns {Id.Instance, Constant.NoOne} A instância criada, ou
/// noone se não foi possível criá-la.
function scr_transition_create(
    _room = noone,
    _direction = global.transition.default_direction,
    _sprite = global.transition.default_sprite,
    _color = global.transition.default_color,
    _layer = global.transition.default_layer,
    _restart = false
)
{
    //----------------------------------------
    // VALIDATION
    //----------------------------------------

    if (instance_exists(obj_transition))
        return noone;

    if (!layer_exists(_layer))
        return noone;

    //----------------------------------------
    // INSTANCE CREATION
    //----------------------------------------
    // instance_create_layer() executa o evento Create imediatamente,
    // o que define a configuração padrão da instância e realiza uma
    // primeira passagem de inicialização.

    var _tr = instance_create_layer(
        0,
        0,
        _layer,
        obj_transition
    );

    //----------------------------------------
    // APPLY REQUESTED CONFIGURATION
    //----------------------------------------

    _tr.destination_room = _room;
    _tr.restart = _restart;

    _tr.direction_transition = _direction;

    _tr.sprite_transition = _sprite;
    _tr.sprite_color = _color;

    //----------------------------------------
    // RE-INITIALIZE WITH THE FINAL CONFIGURATION
    //----------------------------------------
    // Executar a inicialização centralizada novamente aqui garante
    // que todo valor derivado (tamanho da sprite, tamanho do grid,
    // atrasos, estruturas auxiliares, frame final) corresponda à
    // configuração acima, sem depender da ordem em que o evento
    // Create rodou. É isso que elimina a antiga classe de erros do
    // tipo "grid_random não existe" / sprite desatualizada.

    scr_transition_initialize(_tr);

    return _tr;
}

/// @function scr_transition_restart()
/// @description Atalho que exibe a transição padrão e reinicia a
/// room atual quando ela terminar.
function scr_transition_restart()
{
    scr_transition_create(
        noone,
        global.transition.default_direction,
        global.transition.default_sprite,
        global.transition.default_color,
        global.transition.default_layer,
        true
    );
}

/// @function scr_transition_open(_direction)
/// @description Exibe uma transição que começa cobrindo totalmente
/// a tela e imediatamente a revela (apenas a fase IN) - normalmente
/// usada logo após uma troca de room para dar fade na room nova.
/// @param {Real} [_direction] Um dos valores de TRANSITION_DIRECTION.
/// @returns {Id.Instance, Constant.NoOne} A instância criada, ou
/// noone se não foi possível criá-la.
function scr_transition_open(
    _direction = global.transition.default_direction
)
{
    var _tr =
    scr_transition_create(
        noone,
        _direction
    );

    if (_tr != noone)
    {
        _tr.mode = TRANSITION_MODE.IN;
        _tr.current_sprite = _tr.final_frame_index;
    }

    return _tr;
}

/// @function scr_transition_close(_direction)
/// @description Exibe uma transição que cobre a tela (a fase OUT) -
/// normalmente usada logo antes de sair de uma room.
/// @param {Real} [_direction] Um dos valores de TRANSITION_DIRECTION.
/// @returns {Id.Instance, Constant.NoOne} A instância criada, ou
/// noone se não foi possível criá-la.
function scr_transition_close(
    _direction = global.transition.default_direction
)
{
    return scr_transition_create(
        noone,
        _direction
    );
}

/// @function scr_transition_defaults()
/// @description Retorna a struct de configuração padrão global do
/// package (ver scr_transition_setup()).
/// @returns {Struct} A struct global.transition.
function scr_transition_defaults()
{
    return global.transition;
}

#endregion
