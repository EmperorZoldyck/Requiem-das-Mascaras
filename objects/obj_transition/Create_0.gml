//----------------------------------------
// CONFIGURAÇÃO PADRÃO
//----------------------------------------
// Valores padrão usados sempre que esta instância for criada
// diretamente (ex: via instance_create_layer), sem passar pela
// API pública scr_transition_create().

depth = -99991;

mode = TRANSITION_MODE.OUT;
direction_transition = TRANSITION_DIRECTION.RANDOM_FILL;

sprite_transition = spr_transition_square_32;
sprite_color = c_black;

current_sprite = 0;

destination_room = noone;
restart = false;

//----------------------------------------
// INICIZALIAÇÃO
//----------------------------------------
// Todos os dados derivados (dimensões da sprite, tamanho do grid,
// atrasos, estruturas auxiliares) são calculados em um único script
// centralizado. A API pública chama esse mesmo script novamente
// sempre que sobrescreve a configuração acima, então a instância
// nunca fica em um estado parcialmente inicializado, independente
// da ordem de execução.

scr_transition_initialize(self);