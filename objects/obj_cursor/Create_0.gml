///==================================================
/// Evita múltiplos cursores
///==================================================

if (instance_number(object_index) > 1)
{
    instance_destroy();
    exit;
}

persistent = true;

window_set_cursor(cr_none);

///==================================================
/// Configuração
///==================================================

cursor_enabled = true;
cursor_follow_mouse = true;

cursor_clicking = false;

///==================================================
/// Sprite
///==================================================

sprite_index = spr_cursor_padrao;
image_index = 0;
image_speed = 1;

// [FIX #7] target_sprite é lido em cursor_set_sprite() e precisa
// existir antes da primeira troca de contexto (chamada mais abaixo,
// ainda dentro deste Create).
target_sprite = sprite_index;

///==================================================
/// Visual 2.0
///==================================================

// Estado desenhado

draw_scale = 1;
draw_angle = 0;
draw_alpha = 1;

// [FIX #6] "draw_color" removido: não era lido por nenhuma função do
// package. A cor final de desenho já é resolvida via "target_color"
// dentro de cursor_effects_get_draw_data().

// Alvos

target_scale = 1;
target_angle = 0;
target_alpha = 1;
target_color = c_white;

// Suavização

smooth_scale = 0.35;
smooth_angle = 0.25;
smooth_alpha = 0.20;

///==================================================
/// Sistema de efeitos
///==================================================

effects_enabled = true;

cursor_effects_init();

///==================================================
/// Estado Interno
///==================================================

cursor_context = CURSOR_CONTEXT.DEFAULT;
cursor_previous_context = CURSOR_CONTEXT.DEFAULT;

hover_context = CURSOR_CONTEXT.DEFAULT;

cursor_target = noone;
cursor_previous_target = noone;

cursor_priority = -1;

///==================================================
/// Registro de Contextos
///==================================================

context_registry = {};

///==================================================
/// Contextos Ativos
///==================================================

active_contexts = [];

array_push(
    active_contexts,
    CURSOR_CONTEXT.DEFAULT
);

///==================================================
/// Objetos Interativos
///==================================================

interactive_objects = [];

///==================================================
/// Callbacks
///==================================================

cursor_entered = false;

///==================================================
/// Inicialização
///==================================================

cursor_register_defaults();

cursor_update_context();

// Pegar posição X e Y do cursor
global.x_cursor = 0;
global.y_cursor = 0;
