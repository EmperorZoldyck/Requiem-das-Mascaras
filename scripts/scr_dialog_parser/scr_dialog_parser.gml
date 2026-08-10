// Interpretação das tags inline dentro do texto bruto de uma página:
//   [event=nome]  -> dispara um evento nomeado quando a digitação chega
//                     naquela posição (ver dialog_callbacks.gml)
//   [pause=N]     -> pausa a digitação por N frames naquela posição
//   [speed=N]     -> muda a velocidade de digitação a partir daquela
//                     posição
// As tags são removidas do texto (texto[_pagina] é reescrito sem elas) e
// suas posições/valores ficam guardados em arrays paralelos, usados por
// scr_dialog_update_digitacao (dialog_update.gml).

#region API Interna (chamada por dialog_builder.gml, via scr_texto)

/// @param pagina
/// @description
/// Extrai as ocorrências de [event=nome] do texto da página e preenche
/// evento_inline_pos / evento_inline_nome / evento_inline_executado.
function scr_dialog_parse_events(_pagina)
{
	var _texto = texto[_pagina];

	var _evento_num = 0;

	while (string_pos("[event=", _texto) > 0)
	{
		var _inicio = string_pos("[event=", _texto);
		var _fim = string_pos("]", _texto);

		var _tag = string_copy(_texto, _inicio, (_fim - _inicio) + 1);

		var _nome = string_copy(_tag, 8, string_length(_tag) - 8);

		evento_inline_pos[_evento_num, _pagina] = _inicio - 1;
		evento_inline_nome[_evento_num, _pagina] = _nome;
		evento_inline_executado[_evento_num, _pagina] = false;

		_evento_num++;

		show_debug_message("Evento encontrado: " + _nome);

		_texto = string_delete(_texto, _inicio, string_length(_tag));
	}

	evento_inline_num[_pagina] = _evento_num;

	texto[_pagina] = _texto;
}

/// @param pagina
/// @description
/// Extrai as ocorrências de [pause=N] e [speed=N] do texto da página e
/// preenche pause_tag_* / speed_tag_*.
function scr_dialog_parse_pause_speed(_pagina)
{
	var _texto = texto[_pagina];

	#region Pause

	var _pause_num = 0;

	while (string_pos("[pause=", _texto) > 0)
	{
		var _ini = string_pos("[pause=", _texto);
		var _fim = string_pos("]", _texto);

		var _tag = string_copy(_texto, _ini, (_fim - _ini) + 1);

		var _tempo = real(string_copy(_tag, 8, string_length(_tag) - 8));

		pause_tag_pos[_pause_num, _pagina] = _ini - 1;
		pause_tag_tempo[_pause_num, _pagina] = _tempo;

		_pause_num++;

		_texto = string_delete(_texto, _ini, string_length(_tag));
	}

	pause_tag_num[_pagina] = _pause_num;

	#endregion

	#region Speed

	var _speed_num = 0;

	while (string_pos("[speed=", _texto) > 0)
	{
		var _ini = string_pos("[speed=", _texto);
		var _fim = string_pos("]", _texto);

		var _tag = string_copy(_texto, _ini, (_fim - _ini) + 1);

		var _vel = real(string_copy(_tag, 8, string_length(_tag) - 8));

		speed_tag_pos[_speed_num, _pagina] = _ini - 1;
		speed_tag_valor[_speed_num, _pagina] = _vel;

		_speed_num++;

		_texto = string_delete(_texto, _ini, string_length(_tag));
	}

	speed_tag_num[_pagina] = _speed_num;

	#endregion

	texto[_pagina] = _texto;
}

#endregion