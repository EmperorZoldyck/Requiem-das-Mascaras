/// @description Desenha cada tile do grid da transição, cada um
/// deslocado no tempo pelo seu próprio atraso calculado, produzindo
/// o padrão geral da transição (wipe, onda, radial, etc.).

/*
for (var _yy = 0; _yy <= y_max; _yy++)
{
    for (var _xx = 0; _xx <= x_max; _xx++)
    {
        var _tile_delay  = scr_transition_get_delay(id, _xx, _yy);

        scr_transition_draw_tile(id, _xx, _yy, _tile_delay);
    }
}