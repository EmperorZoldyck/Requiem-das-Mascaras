/// ================================================
/// PACKAGE AUDIO V0.0.1
/// CREATE
/// ================================================


//--------------------------------
// VOLUMES
//--------------------------------

global.VOL_MASTER = .5;
global.VOL_MUSIC  = .5;
global.VOL_SFX    = .5;


//--------------------------------
// MÚSICA
//--------------------------------

current_music = noone;
current_music_asset = noone;


//--------------------------------
// CROSSFADE
//--------------------------------

crossfade_active = false;

crossfade_old = noone;
crossfade_new = noone;

crossfade_timer = 0;
crossfade_duration = 1;


//--------------------------------
// DUCKING SUAVE
//--------------------------------

music_duck_current = 1;
music_duck_target = 1;

music_duck_speed = 8;

//--------------------------------
// FADE
//--------------------------------

fade_active = false;

fade_sound = noone;

fade_timer = 0;
fade_duration = 1;

fade_type = "";

//--------------------------------
// COOLDOWNS
//--------------------------------

// Utilizado para impedir spam
// excessivo de sons.

cooldown_map = ds_map_create();


//--------------------------------
// DUCKING
//--------------------------------

music_duck_current = 1;
music_duck_target = 1;

music_duck_speed = 8;

//--------------------------------
// DEBUG
//--------------------------------

if(DEBUG_MODE)
{
    show_debug_message(
        "[AUDIO] Package_Audio carregado."
    );
}