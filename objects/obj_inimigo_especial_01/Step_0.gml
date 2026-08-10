//----------------------------
// HITSTOP
//----------------------------

if(scr_hitstop() || instance_exists(obj_dialogue_box))
{
    image_speed = 0;
    exit;
}
else
{
    image_speed = 1;
}

var _p = obj_player;

if !instance_exists(_p) exit;

if(is_callable(estado)){
	script_execute(estado)
}