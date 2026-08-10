/// @description Insert description here
// You can write your code in this editor


if (event_data[? "event_type"] == "sprite event")
{
    switch (event_data[? "message"])
    {
        case "mexendo":
        {
            if(obj_player.vida > 0){
				if(distance_to_object(obj_player) <= DIST_PADRAO){
					aud_play_sfx(sfx_inimigo_saindo_folhas);
				}
			}
        }
        break;
    }
}