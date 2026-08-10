// API pública usada por QUEM ESCREVE os diálogos do jogo (ver exemplo de
// uso em dialog_content.gml): adicionar páginas de texto, opções, efeitos
// visuais por caractere, e instanciar a caixa de diálogo na tela.

#region API Pública — Efeitos de Texto

/// @param primeiro_caractere
/// @param segundo_caractere
/// @param cor01
/// @param cor02
/// @param cor03
/// @param cor04
/// @description Muda a cor (com gradiente de 4 cores) de um intervalo de
/// caracteres da última página adicionada.
function scr_texto_cor(_inicio, _fim, _cor01, _cor02, _cor03, _cor04)
{
	for (var _c = _inicio; _c <= _fim; _c++)
	{
		cor_1[_c, numero_paginas - 1] = _cor01;
		cor_2[_c, numero_paginas - 1] = _cor02;
		cor_3[_c, numero_paginas - 1] = _cor03;
		cor_4[_c, numero_paginas - 1] = _cor04;
	}
}

/// @param primeiro_caractere
/// @param segundo_caractere
/// @description Faz um intervalo de caracteres da última página flutuar.
function scr_texto_flutuar(_inicio, _fim)
{
	for (var _c = _inicio; _c <= _fim; _c++)
	{
		flutuar_texto[_c, numero_paginas - 1] = true;
	}
}

/// @param primeiro_caractere
/// @param segundo_caractere
/// @description Faz um intervalo de caracteres da última página tremer.
function scr_texto_tremer(_inicio, _fim)
{
	for (var _c = _inicio; _c <= _fim; _c++)
	{
		shake_texto[_c, numero_paginas - 1] = true;
	}
}

/// @param primeiro_caractere
/// @param segundo_caractere
/// @description Faz um intervalo de caracteres da última página oscilar
/// entre transparente e opaco ("efeito fantasma").
function scr_texto_ghost(_inicio, _fim)
{
	for (var _c = _inicio; _c <= _fim; _c++)
	{
		ghost_texto[_c, numero_paginas - 1] = true;
	}
}

#endregion

#region API Pública — Construção do Diálogo

/// @param texto Texto da página (pode conter [event=], [pause=], [speed=])
/// @param [personagem] "p" ou "v" — define sprite/retrato/som do falante
/// @param [lado] Lado do falante: 1 esquerda, -1 direita, 0/noone meio
/// @description
/// Adiciona uma nova página de texto ao diálogo. Chama
/// scr_padrao_para_textos antes de preencher, e os parsers de tags
/// (dialog_parser.gml) depois de definir o texto e o falante.
/// Mantém a assinatura variádica original (argument_count/argument) —
/// não convertida para parâmetros nomeados, para preservar 100% a API
/// pública (ver sugestão de modernização opcional na seção 5).
function scr_texto(_text)
{
	scr_padrao_para_textos();

	// Preenchendo a página do texto
	texto[numero_paginas] = _text;

	// Se tenho mais de um argumento
	if (argument_count > 1)
	{
		switch (argument[1])
		{
			case "p":
				falante_sprite[numero_paginas] = spr_pv01_retrato;
				sprite_caixa[numero_paginas] = spr_caixa_p_v01;
				snd[numero_paginas] = sfx_fala_padrao;
			break;

			case "v":
				falante_sprite[numero_paginas] = spr_pv01_retrato;
				sprite_caixa[numero_paginas] = spr_caixa_p_v01;
				snd[numero_paginas] = sfx_fala_padrao;
			break;
		}
	}

	// Se tenho mais de dois argumentos
	if (argument_count > 2)
	{
		falante_lado[numero_paginas] = argument[2];
	}

	scr_dialog_parse_events(numero_paginas);

	scr_dialog_parse_pause_speed(numero_paginas);

	// Incrementando, pois antes começava em 0
	numero_paginas++;
}

/// @param opcao_texto
/// @param link_id
/// @description
/// Adiciona uma opção de escolha à página atual. link_id é o id passado
/// para scr_texto_dialogo (dialog_content.gml) quando essa opção for
/// selecionada e o jogador avançar na última página.
function scr_opcao(_opcao, _link_id)
{
	opcao[opcao_numero] = _opcao;
	opcao_link_id[opcao_numero] = _link_id;

	opcao_numero++;
}

/// @param texto_id
/// @description
/// Cria uma instância de obj_dialogue_box na posição (0,0) e inicia nela
/// o diálogo correspondente a texto_id (ver scr_texto_dialogo, em
/// dialog_content.gml).
function scr_criar_caixadetexto(_texto_id)
{	
	if instance_exists(obj_dialogue_box) exit;
	
	var _depth = -9999;

	with (instance_create_depth(0, 0, _depth, obj_dialogue_box))
	{
		scr_texto_dialogo(_texto_id);
	}
}

#endregion

