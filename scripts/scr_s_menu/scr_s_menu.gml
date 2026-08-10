#macro MENU_VOLUME_STEP 0.10

/// @function scr_menu_create_option(_text, _on_select, _on_left, _on_right)
function scr_menu_create_option(
    _text,
    _on_select = noone,
    _on_left = noone,
    _on_right = noone
)
{
    return
    {
        //--------------------------------
        // TEXTO
        //--------------------------------

        text : _text,
        draw_text : _text,

        //--------------------------------
        // VALOR
        //--------------------------------

        value : "",

        //--------------------------------
        // EVENTOS
        //--------------------------------

        on_select : _on_select,

        on_left : _on_left,

        on_right : _on_right,

        update : noone,

        //--------------------------------
        // ESTADO
        //--------------------------------

        enabled : true,

        visible : true,

        //--------------------------------
        // DESENHO
        //--------------------------------

        x : 0,
        y : 0,

        draw_x : 0,
        draw_y : 0,

        manual_position : false,

        //--------------------------------
        // VISUAL
        //--------------------------------

        scale : 1,
        alpha : 1,

        //--------------------------------
        // HORIZONTAL
        //--------------------------------

        can_left : false,

        can_right : false
    };
}

/// @function scr_menu_create_page(_name)
function scr_menu_create_page(_name)
{
    return
    {
        //--------------------------------
        // IDENTIFICAÇÃO
        //--------------------------------

        name : _name,

        //--------------------------------
        // OPÇÕES
        //--------------------------------

        options : [],

        //--------------------------------
        // SELEÇÃO
        //--------------------------------

        selected : 0,

        default_option : 0,

        //--------------------------------
        // LAYOUT
        //--------------------------------

        x : 0,

        y : 0,

        spacing : 48,

        font : fnt_menu,

        //--------------------------------
        // CORES
        //--------------------------------

        normal_color : COR_POP_AMARELO,

        selected_color : COR_TEXTO_DESTAQUE,

        //--------------------------------
        // EVENTOS
        //--------------------------------

        on_enter : noone,

        on_exit : noone
    };
}

/// @function scr_menu_add_option(_page, _option)
function scr_menu_add_option(
    _page,
    _option
)
{
    array_push(
        _page.options,
        _option
    );
}

/// @function scr_menu_set_page(_page)
function scr_menu_set_page(_page)
{
    with(obj_menu)
    {
        // Sai da página atual
        if (current_page != noone)
        {
            if (is_method(current_page.on_exit))
            {
                current_page.on_exit();
            }
        }

        // Entra na nova página
        current_page = _page;

        current_page.selected = current_page.default_option;
		scr_menu_refresh_page(current_page);

        if (is_method(current_page.on_enter))
        {
            current_page.on_enter();
        }
    }
}

/// @function scr_menu_init()
function scr_menu_init()
{
	menu_pages = {};
	
    pages = [];

    current_page = noone;

    current_option = noone;

    //--------------------------------
    // HISTÓRICO
    //--------------------------------

    page_history = [];

    //--------------------------------
    // ESTADO
    //--------------------------------

    menu_open = true;

    menu_locked = false;
}

#region Ler inputs

/// @function scr_menu_step()
function scr_menu_step()
{
    //--------------------------------
    // MENU FECHADO
    //--------------------------------

    if (!menu_open) exit;

    //--------------------------------
    // MENU BLOQUEADO
    //--------------------------------

    if (menu_locked) exit;

    //--------------------------------
    // SEM PÁGINA
    //--------------------------------

    if (current_page == noone) exit;

    //--------------------------------
    // EVENTO DAS OPÇÕES
    //--------------------------------

    var _options = current_page.options;

    var _count = array_length(_options);

    for (var i = 0; i < _count; i++)
    {
        var _option = _options[i];

        if (is_method(_option.update))
        {
            _option.update(_option);
        }
    }

    //--------------------------------
    // NAVEGAR PARA CIMA
    //--------------------------------

    if (input_check_pressed(INPUT.UP))
    {
		aud_play_sfx(sfx_movimentacao_menu);
        repeat (_count)
        {
            current_page.selected--;

            if (current_page.selected < 0)
            {
                current_page.selected = _count - 1;
            }

            if (_options[current_page.selected].enabled)
            {
                break;
            }
        }
    }

    //--------------------------------
    // NAVEGAR PARA BAIXO
    //--------------------------------

    if (input_check_pressed(INPUT.DOWN))
    {
		aud_play_sfx(sfx_movimentacao_menu);
        repeat (_count)
        {
            current_page.selected++;

            if (current_page.selected >= _count)
            {
                current_page.selected = 0;
            }

            if (_options[current_page.selected].enabled)
            {
                break;
            }
        }
    }

    //--------------------------------
	// CONFIRMAR
	//--------------------------------

	if (input_check_pressed(INPUT.INTERACT))
	{
		aud_play_sfx(sfx_selecao_menu);
	    current_option = _options[current_page.selected];

	    if (is_method(current_option.on_select))
	    {
	        current_option.on_select();
	    }
	}
	
	//--------------------------------
	// ESQUERDA
	//--------------------------------

	if (input_check_pressed(INPUT.LEFT))
	{
		aud_play_sfx(sfx_movimentacao_menu);
	    current_option = _options[current_page.selected];

	    if (current_option.can_left)
	    {
	        if (is_method(current_option.on_left))
	        {
	            current_option.on_left();
	        }
	    }
	}

	//--------------------------------
	// DIREITA
	//--------------------------------

	if (input_check_pressed(INPUT.RIGHT))
	{
		aud_play_sfx(sfx_movimentacao_menu);
	    current_option = _options[current_page.selected];

	    if (current_option.can_right)
	    {
	        if (is_method(current_option.on_right))
	        {
	            current_option.on_right();
	        }
	    }
	}

    //--------------------------------
    // VOLTAR
    //--------------------------------

    if (input_check_pressed(INPUT.BACK))
    {
		aud_play_sfx(sfx_selecao_menu);
        scr_menu_back();
    }
	
	//--------------------------------
	// ATUALIZAÇÃO VISUAL
	//--------------------------------

	for (var i = 0; i < _count; i++)
	{
	    var _option = _options[i];

	    var _target_scale = 1;
	    var _target_alpha = .75;

	    if (i == current_page.selected)
	    {
	        _target_scale = 1.25;
	        _target_alpha = 1;
	    }

	    _option.scale = scr_damp(
	        _option.scale,
	        _target_scale,
	        0.18
	    );

	    _option.alpha = scr_damp(
	        _option.alpha,
	        _target_alpha,
	        0.18
	    );
	}
}

#endregion

#region Desenhar

/// @function scr_menu_draw()
function scr_menu_draw()
{
    //--------------------------------
    // MENU FECHADO
    //--------------------------------

    if (!menu_open) exit;

    //--------------------------------
    // SEM PÁGINA
    //--------------------------------

    if (current_page == noone) exit;

    //--------------------------------
    // FONTE
    //--------------------------------

    draw_set_font(current_page.font);

    //--------------------------------
    // TÍTULO
    //--------------------------------

    /*if (current_page.title != "")
    {
        draw_set_halign(fa_center);

        draw_text(
            current_page.x,
            current_page.y - current_page.spacing,
            current_page.title
        );
    }*/

    //--------------------------------
    // OPÇÕES
    //--------------------------------

    var _options = current_page.options;

    var _count = array_length(_options);

    for (var i = 0; i < _count; i++)
    {
        var _option = _options[i];

        if (!_option.visible)
            continue;

        //--------------------------------
        // POSIÇÃO
        //--------------------------------

		if (_option.manual_position)
		{
		    _option.draw_x = _option.x;
		    _option.draw_y = _option.y;
		}
		else
		{
		    _option.draw_x = current_page.x;
		    _option.draw_y = current_page.y + (i * current_page.spacing);
		}

        //--------------------------------
        // COR
        //--------------------------------

        if (i == current_page.selected)
        {
			draw_set_color(COR_TEXTO_DESTAQUE)//current_page.selected_color);
        }
        else
        {
            draw_set_color(COR_POP_AMARELO)//current_page.normal_color);
        }

        //--------------------------------
		// STRING FINAL
		//--------------------------------

		var _display = _option.draw_text;

		if (_option.value != "")
		{
		    _display += " " + string(_option.value);
		}

		var _text_width =
	    string_width(_display) *
	    _option.scale;

		var _text_x = _option.draw_x - (_text_width * .5);

		draw_set_alpha(_option.alpha);

		draw_text_transformed(
		    _text_x,
		    _option.draw_y,
		    _display,
		    _option.scale,
		    _option.scale,
		    0
		);

		var _margin = 10;

		if(i == current_page.selected)
		{
		    _margin += 6;
		}

		_margin *= _option.scale;

		if (_option.can_left)
		{
		    draw_sprite(
		        spr_seta_esquerda_menu,
		        0,
		        _text_x - _margin,
		        _option.draw_y
		    );
		}

		if (_option.can_right)
		{
		    draw_sprite(
		        spr_seta_direita_menu,
		        0,
		        _text_x + _text_width + _margin,
		        _option.draw_y
		    );
		}

    }
	

    draw_set_alpha(1);

    draw_set_color(c_white);
}

#endregion

#region Submenus

/// @function scr_menu_open_page(_page)
function scr_menu_open_page(_page)
{
    with (obj_menu)
    {
        //--------------------------------
        // SALVA PÁGINA ATUAL
        //--------------------------------

        if (current_page != noone)
        {
            array_push(
                page_history,
                current_page
            );

            if (is_method(current_page.on_exit))
            {
                current_page.on_exit();
            }
        }

        //--------------------------------
        // ENTRA NA NOVA
        //--------------------------------

        current_page = _page;

        current_page.selected =
            current_page.default_option;

        if (is_method(current_page.on_enter))
        {
            current_page.on_enter();
        }
    }
}

/// @function scr_menu_back()
function scr_menu_back()
{
    with (obj_menu)
    {
        //--------------------------------
        // NÃO HÁ HISTÓRICO
        //--------------------------------

        if (array_length(page_history) <= 0)
            exit;

        //--------------------------------
        // SAI DA PÁGINA
        //--------------------------------

        if (is_method(current_page.on_exit))
        {
            current_page.on_exit();
        }

        //--------------------------------
        // VOLTA
        //--------------------------------

        current_page =
            array_pop(page_history);

        //--------------------------------
        // RESETA SELEÇÃO
        //--------------------------------

        current_page.selected =
        current_page.default_option;
		scr_menu_refresh_page(current_page);

        //--------------------------------
        // ENTRA
        //--------------------------------

        if (is_method(current_page.on_enter))
        {
            current_page.on_enter();
        }
    }
}

#endregion

#region Extras

/// @function scr_menu_refresh_page(_page)
function scr_menu_refresh_page(_page)
{
    var _options = _page.options;

    var _count = array_length(_options);

    for(var i = 0; i < _count; i++)
    {
        var _option = _options[i];

        _option.scale = 1;
        _option.alpha = .75;
    }

    if(_count > 0)
    {
        _options[_page.selected].scale = 1.25;
        _options[_page.selected].alpha = 1;
    }
}

#endregion

#region Menu padrão

/// @function scr_menu_build_main(_main, _config, _on_play)
function scr_menu_build_main(
    _main,
    _config,
    _on_play
)
{
    //--------------------------------
    // JOGAR
    //--------------------------------

    var _play =
    scr_menu_create_option(

        "Jogar",

        function()
        {
            //--------------------------------
            // BLOQUEIA O MENU
            //--------------------------------

            menu_locked = true;

            //--------------------------------
            // CALLBACK
            //--------------------------------

            /*if (is_method(_on_play))
            {
                _on_play();
            }*/
			
			scr_transition_create(rm_prologo);
			
        }

    );

    scr_menu_add_option(
        _main,
        _play
    );

    //--------------------------------
    // CONFIGURAÇÕES
    //--------------------------------

    var _config_option =
    scr_menu_create_option(

        "Configurações",

        function()
        {
            scr_menu_open_page(menu_pages.config);
        }

    );

    scr_menu_add_option(
        _main,
        _config_option
    );

    //--------------------------------
    // SAIR
    //--------------------------------

    var _exit =
    scr_menu_create_option(

        "Sair",

        function()
        {
            game_end();
        }

    );

    scr_menu_add_option(
        _main,
        _exit
    );
}

/// @function scr_menu_build_config(_config, _audio, _video)
function scr_menu_build_config(
    _config,
    _audio,
    _video
)
{
    //--------------------------------
    // ÁUDIO
    //--------------------------------

    var _audio_option =
    scr_menu_create_option(

        "Áudio",

        function()
        {
            scr_menu_open_page(menu_pages.audio);
        }

    );

    scr_menu_add_option(
        _config,
        _audio_option
    );

    //--------------------------------
    // VÍDEO
    //--------------------------------

    var _video_option =
    scr_menu_create_option(

        "Vídeo",

        function()
        {
            scr_menu_open_page(menu_pages.video);
        }

    );

    scr_menu_add_option(
        _config,
        _video_option
    );

    //--------------------------------
    // VOLTAR
    //--------------------------------

    var _back =
    scr_menu_create_option(

        "Voltar",

        function()
        {
            scr_menu_back();
        }

    );

    scr_menu_add_option(
        _config,
        _back
    );
}

/// @function scr_menu_build_audio(_audio)
function scr_menu_build_audio(_audio)
{
    //--------------------------------
    // GERAL
    //--------------------------------

    var _master =
    scr_menu_create_option(
        "Geral"
    );

    _master.can_left = true;
    _master.can_right = true;

    _master.on_left = function()
    {
        global.VOL_MASTER -= MENU_VOLUME_STEP;
        global.VOL_MASTER = clamp(global.VOL_MASTER,0,1);
    };

    _master.on_right = function()
    {
        global.VOL_MASTER += MENU_VOLUME_STEP;
        global.VOL_MASTER = clamp(global.VOL_MASTER,0,1);
    };

    _master.update = function(_self)
	{
	    _self.value =
	        string(round(global.VOL_MASTER * 100)) + "%";

	    _self.can_left =
	        global.VOL_MASTER > 0;

	    _self.can_right =
	        global.VOL_MASTER < 1;
	};

    scr_menu_add_option(
        _audio,
        _master
    );

    //--------------------------------
    // MÚSICA
    //--------------------------------

    var _music =
    scr_menu_create_option(
        "Música"
    );

    _music.can_left = true;
    _music.can_right = true;

    _music.on_left = function()
    {
        global.VOL_MUSIC -= MENU_VOLUME_STEP;
        global.VOL_MUSIC = clamp(global.VOL_MUSIC,0,1);
    };

    _music.on_right = function()
    {
        global.VOL_MUSIC += MENU_VOLUME_STEP;
        global.VOL_MUSIC = clamp(global.VOL_MUSIC,0,1);
    };

    _music.update = function(_self)
	{
	    _self.value =
	        string(round(global.VOL_MUSIC * 100)) + "%";

	    _self.can_left =
	        global.VOL_MUSIC > 0;

	    _self.can_right =
	        global.VOL_MUSIC < 1;
	};

    scr_menu_add_option(
        _audio,
        _music
    );

    //--------------------------------
    // SFX
    //--------------------------------

    var _sfx =
    scr_menu_create_option(
        "SFX"
    );

    _sfx.can_left = true;
    _sfx.can_right = true;

    _sfx.on_left = function()
    {
        global.VOL_SFX -= MENU_VOLUME_STEP;
        global.VOL_SFX = clamp(global.VOL_SFX,0,1);
    };

    _sfx.on_right = function()
    {
        global.VOL_SFX += MENU_VOLUME_STEP;
        global.VOL_SFX = clamp(global.VOL_SFX,0,1);
    };

    _sfx.update = function(_self)
	{
	    _self.value =
	        string(round(global.VOL_SFX * 100)) + "%";

	    _self.can_left =
	        global.VOL_SFX > 0;

	    _self.can_right =
	        global.VOL_SFX < 1;
	};

    scr_menu_add_option(
        _audio,
        _sfx
    );

    //--------------------------------
    // VOLTAR
    //--------------------------------

    var _back =
    scr_menu_create_option(

        "Voltar",

        function()
        {
            scr_menu_back();
        }

    );

    scr_menu_add_option(
        _audio,
        _back
    );
}

/// @function scr_menu_build_video(_video)
function scr_menu_build_video(_video)
{
    //--------------------------------
    // MODO DE TELA
    //--------------------------------

    var _fullscreen =
    scr_menu_create_option(
        "Modo de Tela: "
    );

    //--------------------------------
    // NAVEGAÇÃO HORIZONTAL
    //--------------------------------

    _fullscreen.can_left = true;
    _fullscreen.can_right = true;

    _fullscreen.on_left = function()
    {
        scr_display_toggle_fullscreen();
    };

    _fullscreen.on_right = function()
    {
        scr_display_toggle_fullscreen();
    };
	
	// ENTER / ESPAÇO
	_fullscreen.on_select = function()
	{
	    scr_display_toggle_fullscreen();
	};

    //--------------------------------
    // ATUALIZAÇÃO
    //--------------------------------

	_fullscreen.update = function(_self)
	{
	    if(scr_display_is_fullscreen())
	    {
	        _self.value = "Tela Cheia";
	    }
	    else
	    {
	        _self.value = "Janela";
	    }

	    _self.can_left = true;
	    _self.can_right = true;
	};

    scr_menu_add_option(
        _video,
        _fullscreen
    );

	//--------------------------------
	// CRT
	//--------------------------------

	var _crt =
	scr_menu_create_option(
	    "CRT: "
	);

	_crt.can_left = true;
	_crt.can_right = true;

	_crt.on_left = function()
	{
	    if (crtpkg_get_current_preset() == CRT_PRESET.NONE)
	    {
			crtpkg_set_preset(CRT_PRESET.CRT_CLASSIC);
	    }
	    else
	    {
	        crtpkg_set_preset(CRT_PRESET.NONE);
	    }
	};

	_crt.on_right = _crt.on_left;

	_crt.on_select = _crt.on_left;

	_crt.update = function(_self)
	{
	    if (crtpkg_get_current_preset() == CRT_PRESET.NONE)
	    {
	        _self.value = "Desativado";
	    }
	    else
	    {
	        _self.value = "Ativado";
	    }

	    _self.can_left = true;
	    _self.can_right = true;
	};

	scr_menu_add_option(
	    _video,
	    _crt
	);

    //--------------------------------
    // VOLTAR
    //--------------------------------

    var _back =
    scr_menu_create_option(

        "Voltar",

        function()
        {
            scr_menu_back();
        }

    );

    scr_menu_add_option(
        _video,
        _back
    );
}

function scr_menu_create_default(_on_play = noone)
{
    //--------------------------------
    // PÁGINAS
    //--------------------------------

    var _main   = scr_menu_create_page("MAIN");
    var _config = scr_menu_create_page("CONFIG");
    var _audio  = scr_menu_create_page("AUDIO");
    var _video  = scr_menu_create_page("VIDEO");

    //--------------------------------
    // LAYOUT
    //--------------------------------

    var _pages =
    [
        _main,
        _config,
        _audio,
        _video
    ];

    var _x = display_get_gui_width() * .5;
    var _y = 120;

    for(var i = 0; i < array_length(_pages); i++)
    {
        _pages[i].x = _x;
        _pages[i].y = _y;

        _pages[i].font = fnt_menu;

        _pages[i].selected_color = c_yellow;
    }

    //--------------------------------
    // CONSTRÓI
    //--------------------------------

    scr_menu_build_main(
        _main,
        _config,
        _on_play
    );

    scr_menu_build_config(
        _config,
        _audio,
        _video
    );

    scr_menu_build_audio(_audio);

    scr_menu_build_video(_video);

    //--------------------------------
    // PRIMEIRA PÁGINA
    //--------------------------------

	menu_pages.main   = _main;
	menu_pages.config = _config;
	menu_pages.audio  = _audio;
	menu_pages.video  = _video;

    scr_menu_set_page(_main);
}

#endregion