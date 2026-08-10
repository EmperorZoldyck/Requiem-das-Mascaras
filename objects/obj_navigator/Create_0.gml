// ----------------------------------------------------------
// Create Event
// ----------------------------------------------------------

var _grid_ok = scr_nav_grid_create(
    0,
    0,
    room_width,
    room_height,
    16,
    16
);

// NOVO v1.1.2: scr_nav_grid_create agora retorna bool — vale a pena
// checar, principalmente durante um jam, onde é fácil ter uma room
// com tamanho 0 ou mal configurada em um projeto novo.
if (!_grid_ok)
{
    show_debug_message("[Navigator] ERRO CRÍTICO: a grid não pôde ser criada no Create Event de obj_navigator. Verifique room_width/room_height.");
}

scr_nav_grid_add_object(obj_colisao);

scr_nav_grid_rebuild();

// Deixe true durante o desenvolvimento/jam para ver o overlay de debug
// (grid, paths, e o painel de estatísticas descrito no README).
global.Navigator.nav_debug_enabled = false;