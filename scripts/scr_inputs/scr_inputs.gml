/// =======================================
/// INPUT ACTIONS
/// =======================================

enum INPUT
{
    //--------------------------------
    // MOVIMENTO
    //--------------------------------

    UP,
    DOWN,
    LEFT,
    RIGHT,

    //--------------------------------
    // COMBATE
    //--------------------------------

    ATTACK,
    DASH,

    //--------------------------------
    // INTERAÇÃO
    //--------------------------------

    INTERACT,
	BACK,

    //--------------------------------
    // SISTEMA
    //--------------------------------

    FULLSCREEN,
	
	//--------------------------------
    // MENU
    //--------------------------------
	
	MENU_LEFT,
	MENU_RIGHT,
	MENU_BACK
	
}

//Quais teclas fazem o quê
/// @function scr_input_init()
/// @description Inicializa o Package Input
function scr_input_init()
{
    //--------------------------------
    // MAPEAMENTO
    //--------------------------------

    global.input_map = [];

    //--------------------------------
    // MOVIMENTO
    //--------------------------------

    // UP
    global.input_map[INPUT.UP] =
    [
        ord("W"),
        ord("Z")
    ];

    // DOWN
    global.input_map[INPUT.DOWN] =
    [
        ord("S")
    ];

    // LEFT
    global.input_map[INPUT.LEFT] =
    [
        ord("A"),
        ord("Q")
    ];

    // RIGHT
    global.input_map[INPUT.RIGHT] =
    [
        ord("D")
    ];


    //--------------------------------
    // COMBATE
    //--------------------------------

    global.input_map[INPUT.ATTACK] =
    [
        mb_left
    ];

    global.input_map[INPUT.DASH] =
    [
        mb_right
    ];


    //--------------------------------
    // INTERAÇÃO
    //--------------------------------

    global.input_map[INPUT.INTERACT] =
    [
        vk_space
    ];
	
	 global.input_map[INPUT.BACK] =
    [
        vk_escape
    ];


    //--------------------------------
    // SISTEMA
    //--------------------------------

    global.input_map[INPUT.FULLSCREEN] =
    [
        vk_f11
    ];
	
	//--------------------------------
    // MENU
    //--------------------------------
	global.input_map[INPUT.MENU_BACK] =
	[
		vk_escape
	];
	
	global.input_map[INPUT.MENU_LEFT] =
	[
		ord("A"),
		vk_left,
		ord("Q")
	]
	
	global.input_map[INPUT.MENU_RIGHT] =
	[
		ord("D"),
		vk_right,
	]
	
}

//Botões segurados
/// @function input_check(_action)
function input_check(_action)
{
    var keys = global.input_map[_action];

    var count = array_length(keys);

    for(var i = 0; i < count; i++)
    {
        var key = keys[i];

        //--------------------------------
        // MOUSE
        //--------------------------------

        if (
            key == mb_left
            ||
            key == mb_right
            ||
            key == mb_middle
        )
        {
            if(mouse_check_button(key))
            {
                return true;
            }
        }

        //--------------------------------
        // TECLADO
        //--------------------------------

        else
        {
            if(keyboard_check(key))
            {
                return true;
            }
        }
    }

    return false;
}

//Botões pressioandos
/// @function input_check_pressed(_action)
function input_check_pressed(_action)
{
    var keys = global.input_map[_action];

    var count = array_length(keys);

    for(var i = 0; i < count; i++)
    {
        var key = keys[i];

        //--------------------------------
        // MOUSE
        //--------------------------------

        if (
            key == mb_left
            ||
            key == mb_right
            ||
            key == mb_middle
        )
        {
            if(mouse_check_button_pressed(key))
            {
                return true;
            }
        }

        //--------------------------------
        // TECLADO
        //--------------------------------

        else
        {
            if(keyboard_check_pressed(key))
            {
                return true;
            }
        }
    }

    return false;
}

//Botões soltos
/// @function input_check_released(_action)
function input_check_released(_action)

{
    var keys = global.input_map[_action];

    var count = array_length(keys);

    for(var i = 0; i < count; i++)
    {
        var key = keys[i];

        //--------------------------------
        // MOUSE
        //--------------------------------

        if (
            key == mb_left
            ||
            key == mb_right
            ||
            key == mb_middle
        )
        {
            if(mouse_check_button_released(key))
            {
                return true;
            }
        }

        //--------------------------------
        // TECLADO
        //--------------------------------

        else
        {
            if(keyboard_check_released(key))
            {
                return true;
            }
        }
    }

    return false;
}

//Substitui completamente os botões de uma ação.
/// @function input_set_keys(_action, _keys)
function input_set_keys(_action, _keys)
{
    global.input_map[_action] = _keys;
}

//Adiciona um botão sem remover os existentes.
/// @function input_add_key(_action, _key)
function input_add_key(_action, _key)
{
    array_push(
        global.input_map[_action],
        _key
    );
}

//Remove um botão específico.
/// @function input_remove_key(_action, _key)
function input_remove_key(_action, _key)
{
    var keys = global.input_map[_action];

    var new_keys = [];

    var count = array_length(keys);

    for(var i = 0; i < count; i++)
    {
        if(keys[i] != _key)
        {
            array_push(
                new_keys,
                keys[i]
            );
        }
    }

    global.input_map[_action] = new_keys;
}