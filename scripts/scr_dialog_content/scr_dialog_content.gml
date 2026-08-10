// Conteúdo específico DESTE JOGO (não é parte reutilizável do pacote).
// Árvore de diálogos: cada case é um "nó", identificado por um id de
// texto, que monta as páginas via scr_texto/scr_opcao (dialog_builder.gml)
// e pode encadear para outros nós através dos ids passados a scr_opcao.

/// @param texto_id 
/// @description
/// Monta o diálogo correspondente a texto_id, chamando scr_texto/
/// scr_opcao/scr_texto_cor/scr_texto_flutuar/scr_texto_tremer/
/// scr_texto_ghost (dialog_builder.gml) e, quando aplicável,
/// dialog_on_finish (dialog_callbacks.gml).
function scr_texto_dialogo(_texto_id)
{
	switch (_texto_id)
	{
		#region Prologo
		
		case "prologo":
			scene_create(_texto_id);
			
			// PRÓLOGO
			scr_texto("Sentenciador.");
			scr_texto_cor(0, 11, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);

			scr_texto("É como a escória me chama antes do fim.");
			scr_texto("Um nome justo para o trabalho que faço.");


			// DISTRITO VÉU
			scr_texto("[event=scene2]Próxima missão: Distrito Véu");
			scr_texto_cor(16, 27, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);

			scr_texto("Há boatos de que o Mascareiro está aqui.");
			scr_texto_cor(19, 28, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);

			scr_texto("Roubando as personalidades desses vermes...");
			scr_texto("Qual será o seu plano?");
			scr_texto("Eu mesmo vou descobrir.");
			
		break;
		
		#endregion
		
		#region Tutoriais
		
		case "tutorial_inimigo":
			scene_create(_texto_id);
		
			scr_texto("Parecem casulos vazios, apodrecendo.");
			scr_texto("Para cruzar essa fronteira, tive que deixar para trás quem eu era.");
			scr_texto("Agora, dependo do que a Brigada Infernal espalhou por aí.");
			scr_texto("Cadê as máscaras?");
			scr_texto_cor(8, 14, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);

		break;
		
		case "tutorial_mask01":
			scene_create(_texto_id);
			
			scr_texto("A máscara da Ira...");
			scr_texto_cor(13, 15, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);

			scr_texto("Consigo sentir meu sangue ferver.");
			scr_texto("Dá pra arremessar \"qualquer coisa\" com isso.");

			scr_texto("[event=scene2]Obsessão.");
			scr_texto_cor(0, 7, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);

			scr_texto("O mundo fica lento, meus pés ficam leves.");
			scr_texto("Quando começo, não paro");

		break;
		
		case "tutorial_mask02":
			scene_create(_texto_id);
			
			scr_texto("Vingança.");
			scr_texto_cor(0, 7, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);

			scr_texto("Cada golpe dado, devolverei mais forte.");
			scr_texto("Afinal... olho por olho, soco por soco.");

			scr_texto("[event=scene2]Misericórdia.");
			scr_texto_cor(0, 11, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);

			scr_texto("Neste mundo, até um golpe pode ser uma cura.");
			
		break;
		
		#endregion
		
		#region Brigada
		
		case "brigada":
			scene_create(_texto_id);
			
			scr_texto("Falta apenas um bairro para sentenciar.");
			scr_texto_cor(28, 36, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);

			scr_texto("Meu relatório atual:");

			var _qtd_ira = STATS.qtd_ira;

			scr_texto(string(_qtd_ira)+" ataques de Ira");
			scr_texto_cor(0, string_length(string(_qtd_ira)) - 1, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);
			
			var _qtd_obsessao = STATS.qtd_obsessao;

			scr_texto(string(_qtd_obsessao)+" obsessões registradas");
			scr_texto_cor(0, string_length(string(_qtd_obsessao)) - 1, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);
			
			var _qtd_vinganca = STATS.qtd_vinganca;

			scr_texto(string(_qtd_vinganca)+" vinganças concluídas");
			scr_texto_cor(0, string_length(string(_qtd_vinganca)) - 1, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);
			
			var _qtd_misericordia = STATS.qtd_misericordia;

			scr_texto(string(_qtd_misericordia)+" piedades \"concedidas\"");
			scr_texto_cor(0, string_length(string(_qtd_misericordia)) - 1, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);
			
			scr_texto("Agora... é hora de terminar o que comecei.");
			scr_texto_cor(19, 40, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);

			
		break;
		
		#endregion
		
		#region Finais
		
		case "final_ira":
			scene_create(_texto_id);
			
			scr_texto("A raiva não precisa de um alvo.");
			scr_texto("No fim, todos tinham um inimigo.");
			scr_texto_cor(21, 32, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);
			
		break;
		
		case "final_misericordia":
			scene_create(_texto_id);
			
			scr_texto("Nem toda alma precisa ser sentenciada.");
			scr_texto("Algumas só precisam ser ouvidas.");
			scr_texto_cor(20, 30, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);
			
		break;
		
		case "final_obsessao":
			scene_create(_texto_id);
			
			scr_texto("O Mascareiro queria controlar suas mentes.");
			scr_texto("E agora... eles só pensam nele.");
			scr_texto_cor(16, 29, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);
			
		break;
		
		case "final_vinganca":
			scene_create(_texto_id);
			
			scr_texto("O Mascareiro queria vingança.");
			scr_texto("É... ele conseguiu.");
			scr_texto_cor(9, 17, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE, COR_TEXTO_DESTAQUE);
			
		break;
		
		#endregion

		default:
			scr_texto("A borboleta fugiu e você não deveria estar vendo isso. Desculpe pelo erro.");
		break;
	}
}