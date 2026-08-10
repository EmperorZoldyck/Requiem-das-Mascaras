/// @description Insert description here
// You can write your code in this editor


if (event_data[? "event_type"] == "sprite event")
{
    switch (event_data[? "message"])
    {
        case "p_fumaca":
        {
            var _quantidade = irandom_range(10, 15);

            var _dist = 4;

            var _px = x - lengthdir_x(_dist, move_dir) + random_range(-1.5, 1.5);
            var _py = bbox_bottom - lengthdir_y(_dist, move_dir) + random_range(-1, 1);
			
			aud_play_sfx(choose(sfx_passos_v01, sfx_passos_v02, sfx_passos_v03));

            particle_burst(PARTICLE.SMOKER_P, _px, _py, _quantidade);
        }
        break;
    }
}