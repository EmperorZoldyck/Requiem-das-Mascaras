//====================================================
// SISTEMA GLOBAL DE RASTROS
//====================================================

global._ps_rastros = part_system_create();
part_system_draw_order(global._ps_rastros, true);


///--------------------------------------------------
/// PEDRA
///--------------------------------------------------

global.rastro_pedra = part_type_create();

part_type_sprite(global.rastro_pedra, spr_rastro_pedra, false, true,false);

part_type_size(global.rastro_pedra,
0.35,0.55,
-0.015,0);

part_type_scale(global.rastro_pedra,
1,
1.7);

part_type_speed(global.rastro_pedra,
0,0,
0,0);

part_type_direction(global.rastro_pedra,
0,360,
0,0);

part_type_gravity(global.rastro_pedra,
0.08,
270);

part_type_orientation(global.rastro_pedra,
0,0,
0,0,
false);

part_type_colour3(global.rastro_pedra,
$FFFFFF,
$EAEAEA,
$B5B5B5);

part_type_alpha3(global.rastro_pedra,
0.90,
0.55,
0);

part_type_blend(global.rastro_pedra,false);

part_type_life(global.rastro_pedra,
12,
20);





///--------------------------------------------------
/// FOGO
///--------------------------------------------------

global.rastro_fogo = part_type_create();

part_type_sprite(global.rastro_fogo,spr_rastro_fogo,false,true,false);

part_type_size(global.rastro_fogo,
0.40,0.65,
0.010,0);

part_type_scale(global.rastro_fogo,
1,
2.2);

part_type_speed(global.rastro_fogo,
0,0,
0,0);

part_type_direction(global.rastro_fogo,
0,360,
0,0);

part_type_gravity(global.rastro_fogo,
-0.03,
270);

part_type_orientation(global.rastro_fogo,
0,0,
0,0,
false);

part_type_colour3(global.rastro_fogo,
$FFF7B3,
$FF9C45,
$FF4015);

part_type_alpha3(global.rastro_fogo,
0.95,
0.65,
0);

part_type_blend(global.rastro_fogo,true);

part_type_life(global.rastro_fogo,
16,
28);





///--------------------------------------------------
/// TIRO (RAÍZES)
///--------------------------------------------------

global.rastro_tiro = part_type_create();

part_type_sprite(global.rastro_tiro,spr_rastro_tiro,false,true,false);

part_type_size(global.rastro_tiro,
0.32,0.50,
-0.008,0);

part_type_scale(global.rastro_tiro,
1,
2.6);

part_type_speed(global.rastro_tiro,
0,0,
0,0);

part_type_direction(global.rastro_tiro,
0,360,
0,0);

part_type_gravity(global.rastro_tiro,
-0.01,
270);

part_type_orientation(global.rastro_tiro,
0,0,
0,0,
false);

part_type_colour3(global.rastro_tiro,
$B7FFB3,
$5BFF63,
$169A20);

part_type_alpha3(global.rastro_tiro,
1,
0.75,
0);

part_type_blend(global.rastro_tiro,true);

part_type_life(global.rastro_tiro,
14,
24);

