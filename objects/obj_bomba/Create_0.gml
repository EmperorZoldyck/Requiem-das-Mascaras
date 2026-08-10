event_inherited();

explodindo = false;

cursor_set_interaction(CURSOR_CONTEXT.INFO);

image_index = irandom(image_number -1);

image_xscale = 0.1;
image_yscale = 0.1;

dano_final = 10;

var _qtd = irandom_range(30, 40);
particle_burst(PARTICLE.NASC_BOMBA, x, y + 10, _qtd);

gerador = noone;