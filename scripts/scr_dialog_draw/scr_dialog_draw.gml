// Renderização da caixa de diálogo: fundo animado, retrato do
// personagem, opções de escolha e o texto (com seus efeitos por
// caractere). Chamadas, nessa ordem, pelo Draw GUI de obj_dialogue_box.
//
// Observação de organização (ver diagnóstico 1.3-e): scr_dialog_draw_opcoes
// também lê input (INPUT.UP/INPUT.DOWN) para navegar entre as opções.
// Isso foi mantido exatamente como no original — mover essa leitura para
// o Step mudaria a ordem relativa de leitura de input dentro do frame,
// o que violaria a preservação de comportamento exigida nesta revisão.

#region Renderização

/// @description
/// Desenha a caixa de fundo animada (sprite com múltiplos frames) na
/// posição calculada por scr_dialog_get_posicao.
function scr_dialog_draw_caixa()
{
	sprite_caixa_numero += sprite_caixa_velocidade;

	var _sprite = sprite_caixa[pagina];

	sprite_caixa_largura = sprite_get_width(_sprite);
	sprite_caixa_altura = sprite_get_height(_sprite);

	draw_sprite_ext(
		_sprite,
		sprite_caixa_numero,
		caixa_texto_x,
		caixa_texto_y,
		largura_caixa / sprite_caixa_largura,
		altura_caixa / sprite_caixa_altura,
		0,
		c_white,
		1
	);
}

/// @description
/// Desenha a caixinha e o retrato do falante da página atual, se houver
/// (falante_sprite[pagina] != noone). Congela o retrato no frame 0
/// quando a digitação da página termina.
function scr_dialog_draw_retrato()
{
	draw_set_alpha(1);
	draw_set_color(c_white);

	if (falante_sprite[pagina] == noone)
	{
		return;
	}

	sprite_index = falante_sprite[pagina];

	if (caractere_desenhado == tamanho_texto[pagina])
	{
		image_index = 0;
	}

	var _falante_x = caixa_texto_x + retrato_x_offset[pagina];
	var _falante_y = caixa_texto_y - sprite_height;

	var _flip_x = 0;

	if (falante_lado[pagina] == -1)
	{
		_flip_x = sprite_width;
	}

	// Caixa do retrato
	draw_sprite_ext(
		sprite_caixa[pagina],
		sprite_caixa_numero,
		_falante_x,
		_falante_y,
		sprite_width / sprite_get_width(sprite_caixa[pagina]),
		sprite_height / sprite_get_height(sprite_caixa[pagina]),
		0,
		c_white,
		1
	);

	// Retrato
	draw_sprite_ext(
		sprite_index,
		image_index,
		_falante_x + _flip_x,
		_falante_y,
		falante_lado[pagina],
		1,
		0,
		c_white,
		1
	);
}

/// @description
/// Quando a última página está totalmente digitada, desenha a lista de
/// opções e processa a navegação entre elas (input de cima/baixo). A
/// opção selecionada (opcao_pos) é usada por scr_dialog_update_paginas
/// ao encerrar o diálogo (dialog_update.gml).
function scr_dialog_draw_opcoes()
{
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_font(fnt_texto);

	var _mostrar =
		caractere_desenhado == tamanho_texto[pagina]
		&& pagina == numero_paginas - 1;

	if (!_mostrar)
	{
		return;
	}

	var _base_x = caixa_texto_x;
	var _base_y = caixa_texto_y;

	var _texto_x = texto_x_offset[pagina];

	var _op_espaco = 32;
	var _op_borda = 4;

	_texto_x += _op_espaco;

	#region Navegação (input)

	var _subir = input_check_pressed(INPUT.UP);
	var _descer = input_check_pressed(INPUT.DOWN);

	opcao_pos += _descer - _subir;

	opcao_pos = clamp(opcao_pos, 0, opcao_numero - 1);

	#endregion

	var _larg_indicador = _texto_x + (32 / 8);

	for (var _op = 0; _op < opcao_numero; _op++)
	{
		var _y =
			_base_y
			- (_op_espaco * opcao_numero)
			+ (_op_espaco * _op);

		var _largura = string_width(opcao[_op]) + (_op_borda * 2);

		draw_sprite_ext(
			sprite_caixa[pagina],
			sprite_caixa_numero,
			_base_x + _larg_indicador,
			_y,
			_largura / sprite_caixa_largura,
			(_op_espaco - 1) / sprite_caixa_altura,
			0,
			c_white,
			1
		);

		if (opcao_pos == _op)
		{
			draw_sprite(spr_indicador_dialogo, 0, _base_x, _y);
		}

		draw_text(
			_base_x + _larg_indicador + _op_borda,
			_y + 2,
			opcao[_op]
		);
	}

	draw_set_font(-1);
}

/// @description
/// Desenha cada caractere já revelado da página atual, aplicando os
/// efeitos configurados por caractere (flutuar, tremer, ghost) e a cor
/// em gradiente definida por scr_texto_cor (dialog_builder.gml).
function scr_dialog_draw_texto()
{
	var _base_x = caixa_texto_x;
	var _base_y = caixa_texto_y;

	draw_set_font(fnt_texto);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);

	for (var _c = 0; _c < caractere_desenhado; _c++)
	{
		#region Flutuar

		var _voar_y = 0;

		if (flutuar_texto[_c, pagina])
		{
			flutuar_dir[_c, pagina] += -6;

			_voar_y = dsin(flutuar_dir[_c, pagina]) * 3;
		}

		#endregion

		#region Tremer

		var _shake_x = 0;
		var _shake_y = 0;

		if (shake_texto[_c, pagina])
		{
			shake_tempo[_c, pagina]--;

			if (shake_tempo[_c, pagina] <= 0)
			{
				shake_tempo[_c, pagina] = irandom_range(4, 8);
				shake_dir[_c, pagina] = irandom(360);
			}

			if (shake_tempo[_c, pagina] <= 2)
			{
				_shake_x = lengthdir_x(1, shake_dir[_c, pagina]);
				_shake_y = lengthdir_y(1, shake_dir[_c, pagina]);
			}
		}

		#endregion

		#region Ghost

		var _alpha = 1;

		if (ghost_texto[_c, pagina])
		{
			ghost_dir[_c, pagina] += 4;

			_alpha = 0.5 + dsin(ghost_dir[_c, pagina]) * 0.5;
		}

		draw_set_alpha(_alpha);

		#endregion

		#region Desenhar caractere

		draw_text_color(
			_base_x + caractere_offset_x[_c, pagina] + _shake_x,
			_base_y + caractere_offset_y[_c, pagina] + _voar_y + _shake_y,
			caractere[_c, pagina],
			cor_1[_c, pagina],
			cor_2[_c, pagina],
			cor_3[_c, pagina],
			cor_4[_c, pagina],
			_alpha
		);

		draw_set_alpha(1);
		draw_set_color(c_white);

		#endregion
	}
}

#endregion