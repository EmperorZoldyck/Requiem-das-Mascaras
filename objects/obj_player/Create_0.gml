/// @description Insert description here
// You can write your code in this editor

event_inherited();

#region Efeitos visuais

inicia_tilt();
inicia_squash();
efeito_hitflash();

#endregion

#region Combate

timer_combate_max = FPS/2;
timer_combate = timer_combate_max;
atacar = true;
vida_max = 60;
vida = vida_max;
tomar_dano = true;
sprite_mask = noone;

delay_tomar_dano_base = FPS;
delay_tomar_dano = delay_tomar_dano_base;

resetou = false;

#endregion

#region Máscaras

// Padrões
forca_knockback = 15;
dano_base = 5;
dano_final = dano_base;

// Máscara atual
personalidade = PERSONALIDADE.NENHUMA;

// =====================
// IRA
// =====================

// Multiplicador do knockback causado
mascara_knockback_mult = 1;


// =====================
// MISERICÓRDIA
// =====================

// Cura ao causar dano
mascara_cura_hit = 0;

// Regeneração passiva (inimigos)
mascara_regeneracao = 0;


// =====================
// OBSESSÃO
// =====================

// Resistência ao knockback recebido
mascara_knockback_resistencia = 1;


// =====================
// VINGANÇA
// =====================

// Delay
mascara_vinganca_delay_base = FPS * 30;
mascara_vinganca_delay = mascara_vinganca_delay_base;

// Quantidade de acúmulos
mascara_vinganca_stack = 0;

// Bônus por acúmulo
mascara_vinganca_bonus = 0;

#endregion

sprite_hud = spr_hud_p;

//Planta
scr_foliage_register_affector(id);

camera_set_target(id);

inicia_hud_inertia();

//Colisoes do player
colisoes_player = [obj_colisao];

//Alterando a orientação (aqui só serve para mono)
//audio_listener_orientation(1, 0, 0, 0, -1, 1);

//Deveria ser assim
//audio_listener_orientation(0, 0, 1000, 0, -1, 0);

//estado = scr_player_andar;

scr_player_setup();
scr_player_set_sprites(spr_p_p, spr_p_a, spr_p_morrendo, spr_p_morto);
scr_player_set_collisions(colisoes_player);

#region Dash
scr_dash_setup();

//Dash colisões
scr_dash_set_collision(move_collisions);
scr_dash_set_afterimage_object(obj_dash);

dash_speed = 18;
dash_distance = 120;

dash_max = 3;
dash = dash_max;

dash_recover_time = FPS * 3;

//Callbacks
scr_dash_set_on_start(player_dash_start);
scr_dash_set_on_start(player_dash_start);
#endregion

#region Knockback

// Knockback
scr_knockback_setup();

// Configurando
scr_knockback_set_collision(move_collisions);

scr_knockback_set_weight(1);

// Callbacks do knockback
knockback_on_start = player_knockback_start;

knockback_on_end = player_knockback_end;

knockback_on_collision = player_hit_wall;

#endregion

#region Círculo de HP

//======================================================
// CIRCLE PROGRESS
//======================================================

progress = circle_progress_create();

progress.hp = circle_progress_add(progress);

// Valor máximo
circle_progress_set_max(progress.hp, vida_max);

// Delay de dano
circle_progress_set_delay(progress.hp, true, 0.12);

// Estilo
circle_progress_set_style(
    progress.hp,
    CIRCLE_PROGRESS_STYLE.RING,
    9
);

// Começa por cima
circle_progress_set_angle(
    progress.hp,
    -90,
    true
);

// Fundo sempre visível
circle_progress_set_background(
    progress.hp,
    true,
    0.90
);

// Cor inicial (vida cheia)
circle_progress_set_colors(

    progress.hp,

    make_color_rgb(82,205,110),      // vida

    make_color_rgb(170,255,150),     // delay

    make_color_rgb(42,18,22)         // fundo
);

// Transformação
circle_progress_set_transform(

    progress.hp,

    34,     // raio

    1,

    0,

    0,

    0
);

// Ícone central
circle_progress_set_center_icon(

    progress.hp,

    sprite_hud,

    1,

    0,

    c_white,

    1
);

// Esconde quando morrer
circle_progress_set_hide_center_when_empty(
    progress.hp,
    true
);

#endregion
