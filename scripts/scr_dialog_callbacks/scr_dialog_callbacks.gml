// Tudo relacionado a "avisar código externo de algo que aconteceu":
//   - Sistema de eventos NOMEADOS (registro global + execução por nome),
//     usado pela tag [event=nome] (ver dialog_parser.gml e
//     scr_dialog_update_digitacao em dialog_update.gml).
//   - Callbacks públicos opcionais: dialog_on_finish (fim do diálogo) e
//     dialog_auto_advance (avanço automático de página).
//
// Nota sobre nomenclatura: "evento nomeado" aqui (dialog_evento_*) é o
// REGISTRO global (ex.: "pulsar" -> function(){ camera_pulse(...) }),
// diferente de "evento inline" (evento_inline_*, em dialog_parser.gml),
// que é a OCORRÊNCIA desse evento dentro de um texto específico.

#region API Pública

/// @param nome
/// @param callback
/// @description
/// Registra um evento nomeado que pode ser disparado de dentro de um
/// texto usando a tag [event=nome]. Deve ser chamado uma vez por nome
/// (o Create já registra os 7 eventos padrão do pacote: pulsar, rapido,
/// lento, normal, pausa_curta, pausa_media, pausa_longa).
function dialog_register_event(_nome, _callback)
{
	dialog_evento_nome[dialog_evento_numero] = _nome;
	dialog_evento_callback[dialog_evento_numero] = _callback;

	dialog_evento_numero++;
}

/// @param callback
/// @description
/// Define o callback executado quando o diálogo é totalmente concluído
/// (última página, sem mais opções a seguir), imediatamente antes da
/// instância ser destruída. Único callback de término existente hoje.
function dialog_on_finish(_callback)
{
	dialog_finish_callback = _callback;
}

/// @param frames
/// @description
/// Marca a página atual (a última adicionada) para avançar sozinha após
/// "frames" frames parada, sem precisar de input do jogador — desde que
/// a digitação daquela página já tenha terminado.
function dialog_auto_advance(_frames)
{
	auto_advance[numero_paginas - 1] = true;
	auto_advance_tempo[numero_paginas - 1] = _frames;
}

#endregion

#region Execução Interna (chamada por dialog_update.gml)

/// @param nome
/// @description
/// Procura um evento nomeado registrado com dialog_register_event e
/// executa seu callback, se houver. Não faz nada se o nome não existir.

//Antiga
/*
function scr_dialog_executar_evento(_nome)
{
	for (var i = 0; i < dialog_evento_numero; i++)
	{
		if (dialog_evento_nome[i] == _nome)
		{
			if (is_callable(dialog_evento_callback[i]))
			{
				dialog_evento_callback[i]();
			}

			return;
		}
	}
}
*/

//Nova - Adaptada para Module_Scene
function scr_dialog_executar_evento(_nome)
{
	//---------------------------------------------------
	// Eventos do Module_Scene
	//---------------------------------------------------

	if (string_copy(_nome, 1, 5) == "scene")
	{
		var _numero = real(string_delete(_nome, 1, 5));

		if (_numero > 0)
		{
			scene_goto(_numero - 1);
			return;
		}
	}

	//---------------------------------------------------
	// Eventos registrados
	//---------------------------------------------------

	for (var i = 0; i < dialog_evento_numero; i++)
	{
		if (dialog_evento_nome[i] == _nome)
		{
			if (is_callable(dialog_evento_callback[i]))
			{
				dialog_evento_callback[i]();
			}

			return;
		}
	}
}

#endregion

#region Legado (mantido comentado por compatibilidade — não usado hoje)

// Função antiga de eventos por posição, anterior ao sistema de eventos
// nomeados (dialog_register_event / [event=nome]). Substituída, mas
// preservada como referência conforme a diretriz de não remover código
// que pode existir por compatibilidade.
//
// @param posicao — posição do caractere
// @param callback
//
// function scr_evento_texto(_posicao, _callback)
// {
// 	evento_pos[evento_numero] = _posicao;
// 	evento_callback[evento_numero] = _callback;
// 	evento_executado[evento_numero] = false;
//
// 	evento_numero++;
// }

#endregion