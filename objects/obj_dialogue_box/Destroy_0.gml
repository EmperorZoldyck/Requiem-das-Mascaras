if(room == rm_bairro01 || room == rm_bairro02){
	aud_restore_music();
}

if(room == rm_prologo){
	scr_transition_create(rm_bairro01);
}

if(room == rm_reuniao){
	scr_transition_create(rm_bairro03);
}

if(room == rm_final){
	scr_transition_create(rm_menu);
}