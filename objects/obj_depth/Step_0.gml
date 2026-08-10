/// @description PACKAGE_DEPTH - DEBUG

//------------------------------------------------
// F8
//------------------------------------------------
if(DEBUG_MODE){
	
}

//------------------------------------------------
// Occlusion
//------------------------------------------------

with (obj_depth_entity)
{
	if (!depth_occluder)
	{
		continue;
	}
	
	image_alpha = 1;
	
	var _player = instance_find(obj_player,0);
	
	if (!instance_exists(_player))
	{
		continue;
	}
	
	if (point_in_rectangle(
		_player.x,
		_player.y,
		bbox_left,
		bbox_top,
		bbox_right,
		bbox_bottom
	))
	{
		image_alpha =
		depth_occlusion_alpha;
	}
}