/// =======================================
/// PLATAFORMAS
/// =======================================

enum PLATFORM
{
    WINDOWS,
    HTML
}

/// =======================================
/// MODOS DE EXIBIÇÃO
/// =======================================

enum DISPLAY_MODE
{
    WINDOW,
    BORDERLESS
}

/// @function scr_display_init(_platform)
/// @description Inicializa o Package Display
function scr_display_init(_platform)
{
    //--------------------------------
    // Plataforma
    //--------------------------------

    global.game_platform = _platform;

    //--------------------------------
    // Estado
    //--------------------------------

    global.display_fullscreen = false;

    global.display_mode = DISPLAY_MODE.WINDOW;

    //--------------------------------
    // Dados da janela
    //--------------------------------

    global.display_window_x = window_get_x();
    global.display_window_y = window_get_y();

    global.display_window_w = window_get_width();
    global.display_window_h = window_get_height();
}

/// @function scr_display_is_fullscreen()
/// @returns bool
function scr_display_is_fullscreen()
{
    return global.display_fullscreen;
}

/// @function scr_display_set_platform(_platform)
function scr_display_set_platform(_platform)
{
    global.game_platform = _platform;
}

/// @function scr_display_set_window()
/// @description Força modo janela
function scr_display_set_window()
{
    if (!global.display_fullscreen)
        return;

    window_set_showborder(true);

    window_set_size(
        global.display_window_w,
        global.display_window_h
    );

    window_set_position(
        global.display_window_x,
        global.display_window_y
    );

    global.display_fullscreen = false;

    global.display_mode = DISPLAY_MODE.WINDOW;
}

/// @function scr_display_set_borderless()
/// @description Força modo borderless
function scr_display_set_borderless()
{
    if (global.display_fullscreen)
        return;

    global.display_window_x = window_get_x();
    global.display_window_y = window_get_y();

    global.display_window_w = window_get_width();
    global.display_window_h = window_get_height();

    window_set_showborder(false);

    window_set_position(
        0,
        0
    );

    window_set_size(
        display_get_width(),
        display_get_height()
    );

    global.display_fullscreen = true;

    global.display_mode = DISPLAY_MODE.BORDERLESS;
}

/// @function scr_display_toggle_fullscreen()
/// @description Alterna entre janela e borderless

function scr_display_toggle_fullscreen()
{
    switch(global.game_platform)
    {
        //--------------------------------
        // WINDOWS
        //--------------------------------

        case PLATFORM.WINDOWS:

            if (global.display_fullscreen)
            {
                scr_display_set_window();
            }
            else
            {
                scr_display_set_borderless();
            }

        break;


        //--------------------------------
        // HTML
        //--------------------------------

        case PLATFORM.HTML:

            /*
            Coloque aqui a chamada da extensão
            utilizada pelo seu projeto HTML.

            Exemplo:

            html_toggle_fullscreen();
            */

        break;
    }
}

/// @function scr_display_get_mode()
function scr_display_get_mode()
{
    return global.display_mode;
}