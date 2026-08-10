///==================================================
/// Atualização do tempo
///==================================================

wind_time += wind_speed;
wind_breath_time += wind_breath_speed;

/// Evita números infinitos
if (wind_time >= 1000000)
    wind_time = wind_time mod 1000000;

if (wind_breath_time >= 1000000)
    wind_breath_time = wind_breath_time mod 1000000;

///==================================================
/// Aproxima intensidade do alvo
///==================================================

wind_strength = scr_damp(
    wind_strength,
    wind_target_strength,
    wind_change_speed
);

///==================================================
/// Respiração natural
///==================================================

var _breath =
sin(wind_breath_time)
*
wind_breath_amount;

///==================================================
/// Intensidade final
///==================================================

wind_final_strength =
max(
    0,
    wind_strength + _breath
);