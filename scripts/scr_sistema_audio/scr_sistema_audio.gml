/// ================================================
/// PACKAGE AUDIO V0.0.1
/// ENUMS
/// ================================================

enum AUDIO_TYPE
{
    SFX,
    MUSIC,
	UI,
	AMBIENT
}

/// ================================================
/// AUDIO INIT
/// ================================================

function scr_audio_init()
{
    //--------------------------------
    // LOAD AUDIO GROUPS
    //--------------------------------

    audio_group_load(
        audiogroup_sfx
    );

    audio_group_load(
        audiogroup_music
    );
}

/// ================================================
/// PLAY SFX
/// ================================================

function aud_play_sfx(
    _sound,
    _cooldown_ms = 30
)
{
    if(_sound == noone)
    {
        return noone;
    }

    //--------------------------------
    // CHAVE DO SOM
    //--------------------------------

    var snd_key = _sound;

    //--------------------------------
    // COOLDOWN
    //--------------------------------

    if(
        ds_map_exists(
            obj_audio.cooldown_map,
            snd_key
        )
    )
    {
        var last_time =
            obj_audio.cooldown_map[? snd_key];

        if(
            current_time
            <
            last_time + _cooldown_ms
        )
        {
            return noone;
        }
    }

    //--------------------------------
    // SALVAR TEMPO
    //--------------------------------

    obj_audio.cooldown_map[? snd_key]
        = current_time;

    //--------------------------------
    // TOCAR
    //--------------------------------

    return audio_play_sound(
        _sound,
        0,
        false
    );
}

/// ================================================
/// PLAY MUSIC
/// ================================================

function aud_play_music(
    _music
)
{
	if(_music == noone)
	{
	    return;
	}
	
    if(
        obj_audio.current_music_asset
        ==
        _music
    )
    {
        return;
    }

    aud_stop_music();

    obj_audio.current_music =
        audio_play_sound(
            _music,
            1,
            true
        );

    obj_audio.current_music_asset =
        _music;
}

/// ================================================
/// STOP MUSIC
/// ================================================


function aud_stop_music()
{
    if(
        audio_is_playing(
            obj_audio.current_music
        )
    )
    {
        audio_stop_sound(
            obj_audio.current_music
        );
    }

    obj_audio.current_music = noone;
    obj_audio.current_music_asset = noone;
}

function aud_get_music()
{
    return obj_audio.current_music_asset;
}

/// ================================================
/// MUSIC PLAYING
/// ================================================

function aud_is_music_playing()
{
    return audio_is_playing(
        obj_audio.current_music
    );
}

/// ================================================
/// CROSSFADE
/// ================================================

function aud_crossfade_music(
    _music,
    _milliseconds = 3000
)
{
	
	if(_music == noone)
	{
	    return;
	}
	
    if(
        obj_audio.current_music_asset
        ==
        _music
    )
    {
        return;
    }

    var new_music =
        audio_play_sound(
            _music,
            1,
            true
        );

    audio_sound_gain(
        new_music,
        0,
        0
    );

    obj_audio.crossfade_old =
        obj_audio.current_music;

    obj_audio.crossfade_new =
        new_music;

    obj_audio.crossfade_timer = 0;

    obj_audio.crossfade_duration =
        max(
            1,
            round(
                (_milliseconds / 1000)
                * FPS
            )
        );

	obj_audio.fade_active = false;

    obj_audio.crossfade_active = true;

    obj_audio.current_music_asset =
        _music;
}

/// ================================================
/// LOOP PLAY
/// ================================================

function aud_loop_play(
    _sound
)
{
    if(_sound == noone)
    {
        return noone;
    }

    return audio_play_sound(
        _sound,
        0,
        true
    );
}

function aud_loop_stop(
    _handle
)
{
    if(_handle == noone)
    {
        return;
    }

    if(audio_is_playing(_handle))
    {
        audio_stop_sound(
            _handle
        );
    }
}

/// ================================================
/// DUCKING
/// ================================================


function aud_duck_music(
    _amount = 0.35
)
{
    obj_audio.music_duck_target =
        clamp(
            _amount,
            0,
            1
        );
}

//Resturar a música
function aud_restore_music()
{
    obj_audio.music_duck_target = 1;
}

/// ================================================
/// VOLUEM
/// ================================================

function aud_set_master_volume(
    _value
)
{
    global.VOL_MASTER =
        clamp(
            _value,
            0,
            1
        );
}

function aud_set_music_volume(
    _value
)
{
    global.VOL_MUSIC =
        clamp(
            _value,
            0,
            1
        );
}

function aud_set_sfx_volume(
    _value
)
{
    global.VOL_SFX =
        clamp(
            _value,
            0,
            1
        );
}

/// ================================================
/// FADE
/// ================================================

function aud_fadein_music(
    _music,
    _milliseconds = 1000
)
{
    if(_music == noone)
    {
        return;
    }

    aud_stop_music();

    var snd =
        audio_play_sound(
            _music,
            1,
            true
        );

    audio_sound_gain(
        snd,
        0,
        0
    );

    obj_audio.current_music =
        snd;

    obj_audio.current_music_asset =
        _music;

    obj_audio.fade_sound =
        snd;

    obj_audio.fade_timer = 0;

    obj_audio.fade_duration =
        max(
            1,
            round(
                (_milliseconds / 1000)
                * FPS
            )
        );

    obj_audio.fade_type = "IN";

	obj_audio.crossfade_active = false;

    obj_audio.fade_active = true;
}

function aud_fadeout_music(
    _milliseconds = 1000
)
{
    if(
        !audio_is_playing(
            obj_audio.current_music
        )
    )
    {
        return;
    }

    obj_audio.fade_sound =
        obj_audio.current_music;

    obj_audio.fade_timer = 0;

    obj_audio.fade_duration =
        max(
            1,
            round(
                (_milliseconds / 1000)
                * FPS
            )
        );

    obj_audio.fade_type = "OUT";
	
	obj_audio.crossfade_active = false;

    obj_audio.fade_active = true;
}