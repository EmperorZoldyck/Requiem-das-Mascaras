ROOM_ATUAL.comecou = false;

if(ROOM_ATUAL.qtd_inimigos <= 0){
	ROOM_ATUAL.terminou = true;
}else{
	ROOM_ATUAL.resetar_inimigos();	
}

criou_texto = false;