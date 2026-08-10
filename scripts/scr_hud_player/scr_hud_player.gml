function scr_gui_dash(_x, _y)
{
    var _esp = sprite_get_width(spr_hud_dash) + 5;
	
    for (var i = 0; i < dash_max; i++)
    {
        var _frame = (i < dash) ? 0 : 1;

        // Apenas os martelos disponíveis "flutuam"
        var _off = 0;

        if (_frame == 0)
        {
            _off = round(sin(current_time * 0.004 + i * 0.8) * 2);
        }

        draw_sprite(
            spr_hud_dash,
            _frame,
            _x + i * _esp,
            _y + _off
        );
    }
}