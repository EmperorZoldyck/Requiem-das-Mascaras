function scr_scene(_id)
{
	switch(_id)
	{
		case "texto01":

			scene_add(spr_cena01_pt01,320,40);

			scene_add(spr_cena01_pt02,320,40);

			scene_add(spr_cena01_pt03,320,40);

		break;

		case "texto02":

			scene_add(spr_cena02_pt01,250,80);

			scene_add(spr_cena02_pt02,250,80);

		break;
		
		case "intro":

			scene_add(spr_intro01,320,260);

			scene_add(spr_intro02,320,260);

			scene_add(spr_intro03,320,260);

		break;
		
		#region Prologo
		
		case "prologo":
			scene_add(spr_prologo01, 320, 235);
			scene_add(spr_prologo02, 320, 235);
		break;
		
		#endregion
		
		#region Tutoriais
		
		case "tutorial_inimigo":
			scene_add(spr_tutorial_i01, 320, 235);
		break;
		
		case "tutorial_mask01":
			scene_add(spr_tutorial_mask01, 320, 235);
			scene_add(spr_tutorial_mask02, 320, 235);
		break;
		
		case "tutorial_mask02":
			scene_add(spr_tutorial_mask03, 320, 235);
			scene_add(spr_tutorial_mask04, 320, 235);
		break;
		
		#endregion
		
		#region Brigada
		
		case "brigada":
			scene_add(spr_brigada, 320, 235);
		break;
		
		#endregion
		
		#region Finais
		
		case "final_ira":
			scene_add(spr_final_ira, 320, 235);
		break;
		
		case "final_misericordia":
			scene_add(spr_final_misericordia, 320, 235);
		break;
		
		case "final_obsessao":
			scene_add(spr_final_obsessao, 320, 235);
		break;
		
		case "final_vinganca":
			scene_add(spr_final_vinganca, 320, 235);
		break;
		
		#endregion
		
	}
}