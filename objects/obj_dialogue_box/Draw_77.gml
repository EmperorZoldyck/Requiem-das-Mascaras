crt_gui_begin();

/// @description
/// Configura o layout uma única vez (lazy init) e desenha a caixa, o
/// retrato, as opções e o texto, nessa ordem. Ao final, restaura o
/// estado padrão de desenho para não vazar alterações para outros
/// objetos que desenhem depois deste.
/// Depende de: dialog_core.gml, dialog_draw.gml.

#region Configuração (uma única vez)

if (!configurado)
{
	scr_dialog_configurar();
}

#endregion

#region Desenho

scr_dialog_draw_retrato();

scr_dialog_draw_caixa();

scr_dialog_draw_opcoes();

scr_dialog_draw_texto();

#endregion

#region Restaurar estado padrão de desenho

draw_set_alpha(1);

draw_set_color(c_white);

draw_set_font(-1);

draw_set_halign(fa_left);

draw_set_valign(fa_top);

gpu_set_blendenable(true);

gpu_set_blendmode(bm_normal);

#endregion

crt_gui_end();