scr_knockback_setup();

inicia_squash();

// O que ele vai colidir
scr_knockback_set_collision(
	[]
);

knockback_weight = 0.3;
knockback_friction = 0.2;

colidir_bomba = function(_bomba)
{
	if(instance_exists(_bomba))
	{
		with(_bomba){
			if(!explodindo){
				explodindo = true;
				alarm[0] = 10;
			}
		}
	}
};

// Tempo de vida
vida = FPS * 3;

// Lista de inimigos já atingidos pela pedra
lista_inimigos_acertados = ds_list_create();

// Configuração do ataque
dano = 5;
forca_knockback = 8;