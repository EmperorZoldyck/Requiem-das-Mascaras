
if(room == rm_bairro01 || room == rm_bairro02 || room == rm_bairro03){
	scr_blood_init();
}

aud_restore_music();

if(room == rm_menu){
	STATS.resetar_estatisticas();
	
	if(!aud_is_music_playing()){
		aud_play_music(msc_menu);
	}else{
		aud_crossfade_music(msc_menu, 2000);	
	}
	
}

if(room == rm_prologo){
	aud_crossfade_music(msc_prologo, 2000);	
}

if(room == rm_bairro01){
	aud_crossfade_music(msc_fases, 2000);	
}

if(room == rm_reuniao){
	aud_crossfade_music(msc_reuniao, 2000);	
}

if(room == rm_bairro03){
	aud_crossfade_music(msc_fases, 2000);	
}

if(room == rm_final){
	aud_crossfade_music(msc_finais, 2000);	
}

ROOM_ATUAL.comecou = true;
ROOM_ATUAL.terminou = false;
