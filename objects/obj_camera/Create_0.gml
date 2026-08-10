/// ================================================
/// PACKAGE CAMERA V0.0.1
/// CREATE
/// ================================================


//================================
// RESOLUÇÃO
//================================

largura_resolucao = 1280;
altura_resolucao = 720;

escala_resolucao = 2;


//================================
// TAMANHO DA CAMERA
//================================

global.largura_camera = largura_resolucao / escala_resolucao;
global.altura_camera = altura_resolucao / escala_resolucao;


//================================
// JANELA
//================================

window_set_size(
	global.largura_camera * escala_resolucao,
	global.altura_camera * escala_resolucao
);

surface_resize(
	application_surface,
	global.largura_camera * escala_resolucao,
	global.altura_camera * escala_resolucao
);

display_set_gui_size(
	global.largura_camera,
	global.altura_camera
);

window_center();


//================================
// PIXEL PERFECT
//================================

gpu_set_texfilter(false);


//================================
// VIEW
//================================

view_enabled = true;
view_visible[0] = true;


//================================
// TARGET
//================================

alvo_camera = noone;


//================================
// POSIÇÃO
//================================

cam_x = x;
cam_y = y;

// Velocidade de acompanhamento da câmera
camera_follow_speed = 8;

//================================
// MODOS
//================================

camera_mode = CAMERA_MODE.PLAYER;


//================================
// FOCUS
//================================

focus_a = noone;
focus_b = noone;


//================================
// ZOOM
//================================

zoom = 1;

zoom_auto = 1;
zoom_effect = 1;

// Velocidade de transição do zoom
camera_zoom_speed = 5;


//================================
// SHAKE
//================================

shake = 0;
shake_decay = 6;


//================================
// MOUSE LOOK
//================================

mouse_look_enabled = true;

mouse_look = 12;
mouse_look_target = 12;

mouse_look_smooth = 0.08;

dist_max_mira = 180;


//================================
// CONFIGURAÇÕES DE FOCUS
//================================

// Quanto o player influencia no centro da câmera.
//
// 0.5 = centro perfeito
// 0.75 = 75% player / 25% alvo
// 0.9 = quase totalmente player

focus_priority = 0.75;


// Distância usada para calcular zoom.
//
// Valores menores = zoom afasta mais rápido.
// Valores maiores = zoom afasta mais devagar.

focus_zoom_distance = 350;


// Distância máxima considerada.
//
// Mesmo que os objetos estejam a
// 5000 pixels de distância, a câmera
// tratará como este valor.

focus_max_distance = 700;


// Zoom mínimo permitido

camera_zoom_min = 1;


// Zoom máximo permitido
//1.10 = Pega 110% da área original

camera_zoom_max = 1.10;

// Permite desligar o zoom automático
// durante o modo Focus.

focus_zoom_enabled = true;

//--------------------------------
// ROOM BOUNDS
//--------------------------------

// Se verdadeiro, a câmera ficará presa
// aos limites da room.
camera_use_room_bounds = true;

//--------------------------------
// TARGET CHECK
//--------------------------------

if(DEBUG_MODE){
	show_debug_message(
	    "[CAMERA] Package_Camera carregada."
	);
}

camera_zoom(DEFAULT_ZOOM);
