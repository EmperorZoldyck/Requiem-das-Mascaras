function scr_depth_init(){
	//------------------------------------------------
	// Evita duplicação
	//------------------------------------------------

	if (instance_exists(obj_depth))
	{
		return;
	}

	//------------------------------------------------
	// Cria controlador
	//------------------------------------------------

	instance_create_depth(0, 0, 0, obj_depth);	
}

function scr_depth_set_offset(){
	var _value = argument0;

	depth_offset = _value;	
}

function scr_depth_set_priority(){
	var _value = argument0;

	depth_priority = _value;	
}

function scr_depth_set_flying(){
	var _value = argument0;

	depth_flying = _value;	
}

function scr_depth_set_occluder(){
	depth_occluder = argument0;
}