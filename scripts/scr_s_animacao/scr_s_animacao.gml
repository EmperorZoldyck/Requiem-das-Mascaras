#region Animações

//Verificar se é o fim da animação atual
function scr_fim_animacao(){
	
	var _spd = sprite_get_speed(sprite_index)/FPS;
	
	//Retorna true/false
	return image_index + _spd >= image_number
	
}

///@param sprite_index
///@param [image_index]
function scr_trocar_sprite(_sprite){
	
	//Evita trocas desnecessárias
	if(sprite_index != _sprite){
		sprite_index = _sprite;
	}
	
	if(argument_count > 1){
		image_index = argument[1];
	}
	
}

///@param sprite
///@param x
///@param y
///@param nome_variavel
function scr_animar_sprite(_sprite, _x_sprite, _y_sprite, _nome_variavel){
	
	if(!sprite_exists(_sprite)){
		return show_message("A sprite não existe.");
	}
	
	// Verifica se a variável de instância já existe, se não, cria
	if(!variable_instance_exists(id, _nome_variavel)){
		variable_instance_set(id, _nome_variavel, 0);
	}
	
	// Acessa a variável de instância pelo nome e faz a animação
	var _num_max = sprite_get_number(_sprite);
	var _veloc_animacao = sprite_get_speed(_sprite)/FPS;
	
	// Recupera o valor atual da variável de instância
	var _valor_atual = variable_instance_get(id, _nome_variavel);
	
	// Atualiza o valor da variável de instância
	_valor_atual += _veloc_animacao;
	_valor_atual %= _num_max;
	
	// Define o novo valor na variável de instância
	variable_instance_set(id, _nome_variavel, _valor_atual);
	
	// Desenha o sprite com base na variável de instância
	draw_sprite(_sprite, floor(_valor_atual), _x_sprite, _y_sprite);
}

#endregion