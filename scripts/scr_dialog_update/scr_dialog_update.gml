// Lógica executada a cada Step: revelar o texto letra a letra (com som,
// pausas por pontuação/tag e eventos inline) e decidir quando a página
// avança ou o diálogo é encerrado.

#region Atualização — Digitação

/// @description
/// Revela o texto da página atual, um "tick" de velocidade_texto por
/// frame. Toca o som de digitação, respeita pausas (por tag [pause=] ou
/// por pontuação), aplica mudanças de velocidade (tag [speed=]) e
/// dispara eventos inline (tag [event=]) quando a digitação alcança a
/// posição deles.
/// Depende de: dialog_callbacks.gml (scr_dialog_executar_evento).
function scr_dialog_update_digitacao()
{
	#region Esperar transição da Scene

	if (scene_exists())
	{
		if (!scene_is_ready())
		{
			return;
		}
	}

	#endregion
	
	#region Já terminou de digitar?

	var _nao_digitou_tudo = caractere_desenhado < tamanho_texto[pagina];

	if (!_nao_digitou_tudo)
	{
		// Garantir parada do som
		if (audio_is_playing(snd[pagina]))
		{
			audio_stop_sound(snd[pagina]);
		}

		return;
	}

	#endregion

	#region Pausa ativa?

	if (texto_pausa_temporizador > 0)
	{
		texto_pausa_temporizador--;
		return;
	}

	#endregion

	#region Revelar letras

	//caractere_desenhado += velocidade_texto;

	var _proximo = caractere_desenhado + velocidade_texto;

	// Eventos inline
	for (var i = 0; i < evento_inline_num[pagina]; i++)
	{
		if (!evento_inline_executado[i, pagina]
			&& caractere_desenhado >= evento_inline_pos[i, pagina])
		{
			evento_inline_executado[i, pagina] = true;

			scr_dialog_executar_evento(evento_inline_nome[i, pagina]);
			
			// Se o evento iniciou uma transição,
			// espera terminar antes de revelar letras.
			if (scene_exists() && scene_is_busy())
			{
				return;
			}
			
		}
	}
	
	caractere_desenhado = _proximo

	// Pause (tag [pause=])
	for (var i = 0; i < pause_tag_num[pagina]; i++)
	{
		if (caractere_desenhado == pause_tag_pos[i, pagina])
		{
			texto_pausa_temporizador = pause_tag_tempo[i, pagina];
		}
	}

	// Speed (tag [speed=])
	for (var i = 0; i < speed_tag_num[pagina]; i++)
	{
		if (caractere_desenhado == speed_tag_pos[i, pagina])
		{
			velocidade_texto = speed_tag_valor[i, pagina];
		}
	}

	caractere_desenhado = clamp(caractere_desenhado, 0, tamanho_texto[pagina]);

	#endregion

	#region Pausa por pontuação

	var _char = string_char_at(texto[pagina], caractere_desenhado);

	var _pausar =
		_char == "."
		|| _char == ","
		|| _char == "!"
		|| _char == "?";

	if (_pausar)
	{
		texto_pausa_temporizador = texto_pausa_tempo;

		// Parar som
		if (audio_is_playing(snd[pagina]))
		{
			audio_stop_sound(snd[pagina]);

			snd_contador = snd_delay;
		}

		return;
	}

	#endregion

	#region Som das letras

	if (snd_contador < snd_delay)
	{
		snd_contador++;
	}
	else
	{
		snd_contador = 0;

		if (!audio_is_playing(snd[pagina]))
		{
			audio_play_sound(snd[pagina], 0, false);
		}
	}

	#endregion
}

#endregion

#region Atualização — Páginas

/// @description
/// Reseta o estado interno ao trocar de página: contador de digitação,
/// timer de pausa, timer de auto-advance, contador de som, e para o som
/// da página anterior se ainda estiver tocando.
function scr_dialog_reset_pagina()
{
	caractere_desenhado = 0;

	texto_pausa_temporizador = 0;

	evento_numero = 0;

	snd_contador = snd_delay;

	auto_advance_timer = 0;

	if (audio_is_playing(snd[pagina]))
	{
		audio_stop_sound(snd[pagina]);
	}
}

/// @description
/// Controle de avanço de página: lê o input de interação, decide se pula
/// para o fim da digitação, se avança de página (com auto-advance
/// opcional), ou — na última página — segue para a opção escolhida (se
/// houver) e encerra o diálogo (callback de término + destruição da
/// instância).
/// Depende de: dialog_builder.gml (scr_criar_caixadetexto),
/// dialog_callbacks.gml (dialog_finish_callback).
function scr_dialog_update_paginas()
{
	#region Input

	// (chamada antiga substituída — mantida como referência)
	// keyboard_check_pressed(...);

	var avancar_dialogo = input_check_pressed(INPUT.INTERACT);

	if (!avancar_dialogo)
	{
		return;
	}

	#endregion

	#region Página completa?

	var _pagina_completa = caractere_desenhado == tamanho_texto[pagina];

	#endregion

	#region Auto Advance

	if (_pagina_completa)
	{
		if (auto_advance[pagina] == true)
		{
			auto_advance_timer++;

			if (auto_advance_timer >= auto_advance_tempo[pagina])
			{
				avancar_dialogo = true;
			}
		}
	}

	#endregion

	#region Ainda digitando -> pular para o final da página

	if (!_pagina_completa)
	{
		/*
		caractere_desenhado = tamanho_texto[pagina];
		*/
		
		// Se existir uma Scene abrindo,
		// termina o fade imediatamente.

		if (scene_exists())
		{
			if (!scene_is_ready())
			{
				scene_finish_transition();
			}
		}

		// Executa todos os eventos
		// que ainda não aconteceram.

		for (var i = 0; i < evento_inline_num[pagina]; i++)
		{
			if (!evento_inline_executado[i, pagina])
			{
				evento_inline_executado[i, pagina] = true;

				scr_dialog_executar_evento(
					evento_inline_nome[i, pagina]
				);
			}
		}

		caractere_desenhado = tamanho_texto[pagina];

		return;
	}

	#endregion

	#region Próxima página

	if (pagina < numero_paginas - 1)
	{
		pagina++;

		scr_dialog_reset_pagina();

		return;
	}

	#endregion

	#region Última página: seguir opção + encerrar

	#region Encerrar

	if (scene_exists())
	{
		if (!scene_is_busy())
		{
			scene_on_finish(function()
			{
				if (opcao_numero > 0)
				{
					scr_criar_caixadetexto(
						opcao_link_id[opcao_pos]
					);
				}

				if (is_callable(dialog_finish_callback))
				{
					dialog_finish_callback();
				}

				instance_destroy(id);
			});

			scene_close();

			return;
		}
	}

	if (opcao_numero > 0)
	{
		scr_criar_caixadetexto(opcao_link_id[opcao_pos]);
	}

	if (is_callable(dialog_finish_callback))
	{
		dialog_finish_callback();
	}

	instance_destroy(id);

	#endregion

	#endregion
}

#endregion
