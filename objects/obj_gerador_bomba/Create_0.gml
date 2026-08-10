pode_gerar = true;
tempo_gerar_base = FPS * 3;
tempo_gerar = tempo_gerar_base;

gerar_bomba = function(){
	if !pode_gerar exit;
	
	if(tempo_gerar > 0){
		tempo_gerar --;
	}else{
		var _bomba = instance_create_layer(x, y, "Inimigos", obj_bomba);
		_bomba.gerador = id;
		tempo_gerar = tempo_gerar_base;
		pode_gerar = false;
	}
	
}