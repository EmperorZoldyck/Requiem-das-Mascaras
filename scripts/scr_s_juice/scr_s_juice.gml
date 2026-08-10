/*

#region Game Juice

//Funções de squash and stretch
#region Efeito Squash and Stretch

//No evento create
function inicia_efeito_squash(){
	xscale = 1;
	yscale = 1;
	imagescale = 1;
}

//Adicionar quando levar o dano
function efeito_squash(_xscale = 1, _yscale = 1){
	xscale = _xscale;
	yscale = _yscale;
}

//Geralmente fica no step
function retorna_squash(_qtd = .1){
	xscale = lerp(xscale, 1, _qtd);
	yscale = lerp(yscale, 1, _qtd);
}

//No evento draw
function desenha_efeito_squash(){
	draw_sprite_ext(sprite_index, image_index, x, y, imagescale * xscale, yscale, image_angle, image_blend, image_alpha);	
}

#endregion

#endregion