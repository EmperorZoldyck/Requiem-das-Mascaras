/// ================================================
/// PACKAGE AUDIO UPDATE
/// ================================================


//--------------------------------
// GROUPS
//--------------------------------

audio_group_set_gain(
    audiogroup_sfx,
    global.VOL_SFX
    * global.VOL_MASTER,
    0
);

audio_group_set_gain(
    audiogroup_music,
    global.VOL_MUSIC
    * global.VOL_MASTER
    * music_duck_current,
    0
);

//--------------------------------
// DUCKING SUAVE
//--------------------------------

music_duck_current = lerp(
    music_duck_current,
    music_duck_target,
    music_duck_speed / FPS
);

//--------------------------------
// CROSSFADE
//--------------------------------

if(crossfade_active)
{
    crossfade_timer++;

    var t =
        crossfade_timer
        /
        crossfade_duration;

    t = clamp(t,0,1);

    if(audio_is_playing(crossfade_old))
    {
        audio_sound_gain(
            crossfade_old,
            1 - t,
            0
        );
    }

    if(audio_is_playing(crossfade_new))
    {
        audio_sound_gain(
            crossfade_new,
            t,
            0
        );
    }

    if(t >= 1)
    {
        if(audio_is_playing(crossfade_old))
        {
            audio_stop_sound(
                crossfade_old
            );
        }

        current_music =
            crossfade_new;

        crossfade_active = false;
    }
}

//--------------------------------
// MUSIC FADE
//--------------------------------

if(fade_active)
{
    fade_timer++;

    var t =
        fade_timer
        /
        fade_duration;

    t = clamp(t,0,1);

    switch(fade_type)
    {
        case "IN":

            audio_sound_gain(
                fade_sound,
                t,
                0
            );

        break;

        case "OUT":

            audio_sound_gain(
                fade_sound,
                1 - t,
                0
            );

        break;
    }

    if(t >= 1)
    {
        if(fade_type == "OUT")
        {
            audio_stop_sound(
                fade_sound
            );

            if(
                fade_sound
                ==
                current_music
            )
            {
                current_music = noone;
                current_music_asset = noone;
            }
        }

        fade_active = false;
    }
}