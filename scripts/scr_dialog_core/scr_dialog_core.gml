// Estado e configuração da caixa de diálogo: valores padrão de página,
// posição na GUI e layout de texto (quebras de linha / offsets de
// caractere). Nada aqui desenha na tela nem lê input.

#region API Pública (chamada pela construção de diálogo / pelo objeto)

/// @description
/// Inicializa os valores padrão de uma nova página de diálogo (quebras de
/// linha, efeitos de caractere, caixa e som padrão). Chamada tanto no
/// Create (para a página 0) quanto no início de scr_texto (para a
/// próxima página que está sendo criada).
/// Depende de: constantes/assets do projeto (spr_caixa_texto,
/// snd_fala_padrao).
function scr_padrao_para_textos()
{
	// Posição da quebra de linha
	quebra_linha_pos[0, numero_paginas] = 999;

	// Quantas quebras de linha por página vão existir
	quebra_linha_num[numero_paginas] = 0;

	// Largura em pixels usada para redefinir a posição de cada caractere
	quebra_linha_offset[numero_paginas] = 0;

	auto_advance[numero_paginas] = false;
	auto_advance_tempo[numero_paginas] = 0;

	// Variáveis de caracteres para efeitos
	for (var _c = 0; _c < 500; _c++)
	{
		cor_1[_c, numero_paginas] = COR_TEXTO;
		cor_2[_c, numero_paginas] = COR_TEXTO;
		cor_3[_c, numero_paginas] = COR_TEXTO;
		cor_4[_c, numero_paginas] = COR_TEXTO;

		flutuar_texto[_c, numero_paginas] = 0;
		flutuar_dir[_c, numero_paginas] = _c * 20;

		shake_texto[_c, numero_paginas] = 0;
		shake_dir[_c, numero_paginas] = irandom(360);
		shake_tempo[_c, numero_paginas] = irandom(4);

		ghost_texto[_c, numero_paginas] = false;
		ghost_dir[_c, numero_paginas] = _c * 15;
	}

	// Caixa de texto usada para o falador
	sprite_caixa[numero_paginas] = spr_caixa_texto;

	// Sprite do falador
	falante_sprite[numero_paginas] = noone;

	// Lado do falante: 1 = esquerda, -1 = direita, 0/noone = meio
	falante_lado[numero_paginas] = 1;

	// Som do texto
	snd[numero_paginas] = sfx_fala_padrao;
}

/// @description
/// Recalcula gui_width/gui_height e a posição (caixa_texto_x/y) da caixa
/// de diálogo na GUI, com base na câmera/resolução atual. Chamada no
/// Create e a cada Step, pois a resolução da GUI pode mudar.
function scr_dialog_get_posicao()
{
	// Dimensões da GUI
	gui_width  = display_get_gui_width();
	gui_height = display_get_gui_height();

	// Posição da caixa
	caixa_texto_x = gui_margin_x;

	caixa_texto_y =
		gui_height
		- altura_caixa
		- gui_margin_bottom;
}

/// @description
/// Configura todas as páginas do diálogo: calcula quebras de linha e o
/// offset (x,y) de cada caractere. Executada apenas uma vez por
/// instância (guardada pela flag "configurado"), na primeira Draw GUI.
/// Depende de: fnt_texto (fonte usada para medir largura de texto).
function scr_dialog_configurar()
{
	if (configurado)
	{
		return;
	}

	configurado = true;

	draw_set_font(fnt_texto);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);

	for (var _p = 0; _p < numero_paginas; _p++)
	{
		#region Reset da página

		var ultimo_espaco_livre = 0;

		quebra_linha_num[_p] = 0;
		quebra_linha_offset[_p] = 0;

		#endregion

		#region Texto

		tamanho_texto[_p] = string_length(texto[_p]);

		#endregion

		#region Offsets base (posição do texto / retrato)

		texto_x_offset[_p] = borda;

		retrato_x_offset[_p] = 8;

		if (falante_lado[_p] == -1)
		{
			retrato_x_offset[_p] =
				largura_caixa
				- sprite_get_width(falante_sprite[_p])
				- 8;
		}

		if (falante_lado[_p] == noone)
		{
			texto_x_offset[_p] = 64;
		}

		#endregion

		#region Encontrar quebras de linha

		var _largura_linha =
			largura_caixa
			- (texto_x_offset[_p] + borda)
			- borda;

		for (var _c = 0; _c < tamanho_texto[_p]; _c++)
		{
			var _pos = _c + 1;

			caractere[_c, _p] = string_char_at(texto[_p], _pos);

			var _texto = string_copy(texto[_p], 1, _pos);

			var _largura =
				string_width(_texto)
				- string_width(caractere[_c, _p]);

			if (caractere[_c, _p] == " ")
			{
				ultimo_espaco_livre = _pos;
			}

			if (_largura - quebra_linha_offset[_p] > _largura_linha)
			{
				var _quebra = ultimo_espaco_livre;

				if (_quebra <= 0)
				{
					_quebra = _pos;
				}

				quebra_linha_pos[quebra_linha_num[_p], _p] = _quebra;

				quebra_linha_num[_p]++;

				var _texto_quebra = string_copy(texto[_p], 1, _quebra);
				var _char_quebra = string_char_at(texto[_p], _quebra);

				quebra_linha_offset[_p] =
					string_width(_texto_quebra)
					- string_width(_char_quebra);
			}
		}

		#endregion

		#region Coordenadas de cada caractere

		for (var _c = 0; _c < tamanho_texto[_p]; _c++)
		{
			var _pos = _c + 1;

			var _texto_x = texto_x_offset[_p] + borda;
			var _texto_y = borda;

			var _texto = string_copy(texto[_p], 1, _pos);

			var _largura =
				string_width(_texto)
				- string_width(caractere[_c, _p]);

			var _linha = 0;

			for (var _ql = 0; _ql < quebra_linha_num[_p]; _ql++)
			{
				if (_pos > quebra_linha_pos[_ql, _p])
				{
					var _str = string_copy(
						texto[_p],
						quebra_linha_pos[_ql, _p],
						_pos - quebra_linha_pos[_ql, _p]
					);

					_largura = string_width(_str);

					_linha = _ql + 1;
				}
			}

			caractere_offset_x[_c, _p] = _texto_x + _largura;

			caractere_offset_y[_c, _p] =
				_texto_y + (_linha * linha_sep);
		}

		#endregion
	}
}

#endregion
