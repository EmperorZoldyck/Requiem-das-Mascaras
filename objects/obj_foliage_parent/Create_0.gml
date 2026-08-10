event_inherited();

///==================================================
/// Configuração
///==================================================

foliage_weight = 1.0;

touch_strength = 12.0;

return_speed = 0.08;

max_bend = 18;

affect_radius = 18;

touch_falloff = 1.0;

wind_multiplier = 1.0;

/// Altura da região que reage ao toque
collision_height = 12;

///==================================================
/// Pequenas variações naturais
///==================================================

touch_strength *= random_range(0.95, 1.05);

return_speed *= random_range(0.95, 1.05);

wind_multiplier *= random_range(0.95, 1.05);

wind_phase = random(1000);

wind_speed_random = random_range(0.90, 1.10);

wind_amount = random_range(0.90, 1.10);

///==================================================
/// Runtime
///==================================================

touch_offset = 0;

target_touch_offset = 0;

wind_offset = 0;

final_offset = 0;

///==================================================
/// Debug
///==================================================

show_debug = false;