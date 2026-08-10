///==================================================
/// Module_Foliage
/// Inicialização
///==================================================

function scr_foliage_init()
{
	//------------------------------------------------
	// Evita inicialização dupla
	//------------------------------------------------

	if (variable_global_exists("foliage_affectors"))
		return;

	global.foliage_affectors = [];

	//------------------------------------------------
	// Evita múltiplos Managers
	//------------------------------------------------

	if (!instance_exists(obj_foliage_manager))
	{
		instance_create_layer(
			0,
			0,
			"Configuracoes",
			obj_foliage_manager
		);
	}
}

///==================================================
/// Registra uma instância que pode mover plantas
///==================================================

function scr_foliage_register_affector(_instance)
{
	if (!is_array(global.foliage_affectors))
		return;

	if (!instance_exists(_instance))
		return;

	if (array_contains(global.foliage_affectors, _instance))
		return;

	array_push(
		global.foliage_affectors,
		_instance
	);
}

///==================================================
/// Remove um affector registrado
///==================================================

function scr_foliage_unregister_affector(_instance)
{
	if (!is_array(global.foliage_affectors))
		return;

	var _index =
	array_index_of(
		global.foliage_affectors,
		_instance
	);

	if (_index == -1)
		return;

	array_delete(
		global.foliage_affectors,
		_index,
		1
	);
}

///==================================================
/// Configura o vento global
///==================================================
///
/// _strength
/// _speed
/// _direction
///
///==================================================

function scr_foliage_set_wind(
	_strength,
	_speed = 0.03,
	_direction = 1
)
{
	if (!instance_exists(obj_foliage_manager))
		return;

	var _manager =
	instance_find(
		obj_foliage_manager,
		0
	);

	_manager.wind_target_strength =
	max(
		0,
		_strength
	);

	_manager.wind_speed =
	max(
		0.001,
		_speed
	);

	_manager.wind_direction =
	sign(_direction);

	if (_manager.wind_direction == 0)
		_manager.wind_direction = 1;
}

///==================================================
/// Ativa / Desativa Debug
///==================================================

function scr_foliage_set_debug(_enable)
{
	with(obj_foliage_parent)
	{
		show_debug = _enable;
	}
}

