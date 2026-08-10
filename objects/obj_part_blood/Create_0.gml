///==================================================
/// Module_Blood
/// Blood Particle
///==================================================

///--------------------------------------------------
/// Sprite da partícula
///--------------------------------------------------

sprite_index = choose(
    spr_part_blood_01,
    spr_part_blood_02,
    spr_part_blood_03,
    spr_part_blood_04,
	spr_part_blood_05
);

image_index = 0;

///--------------------------------------------------
/// Aparência
///--------------------------------------------------

image_angle = random(360);

image_alpha = random_range(0.85, 1);

base_scale = random_range(0.35, 0.70);

base_scale_x = base_scale;

base_scale_y = base_scale * random_range(0.75,1.30);

image_xscale = base_scale_x;
image_yscale = base_scale_y;

///--------------------------------------------------
/// Movimento
///--------------------------------------------------

base_direction = 0;
spread = 360;

direction = base_direction + random_range(
    -spread * 0.5,
     spread * 0.5
);

speed = random_range(4, 10);

friction = 0.20;

///--------------------------------------------------
/// Rotação
///--------------------------------------------------

rotation_speed = random_range(-18, 18);

///--------------------------------------------------
/// Vida
///--------------------------------------------------

life_max = irandom_range(10, 18);
life = life_max;

///--------------------------------------------------
/// Decal
///--------------------------------------------------

stamp_sprite = choose(
    spr_blood_decal_01,
    spr_blood_decal_02,
    spr_blood_decal_03,
    spr_blood_decal_04,
    spr_blood_decal_05
);

stamp_mode = BLOOD_STAMP_SCALE.CURRENT;

stamp_scale_x = 1;
stamp_scale_y = 1;

stamp_alpha = 1;

///--------------------------------------------------
/// Cor
///--------------------------------------------------

blood_colors =
[
    make_color_rgb(120, 10, 10),
    make_color_rgb(140, 15, 15),
    make_color_rgb(90, 5, 5),
    make_color_rgb(110, 0, 0)
];

stamp_color = blood_colors[
    irandom(array_length(blood_colors) - 1)
];