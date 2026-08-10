///==================================================
/// Module_Foliage
/// Vento Global
///==================================================

/// Intensidade atual
wind_strength = 0;

/// Intensidade desejada
wind_target_strength = 0;

/// Velocidade da transição
wind_change_speed = 0.08;

/// Velocidade do vento
wind_speed = 0.03;

/// Direção
/// 1 = direita
/// -1 = esquerda
wind_direction = 1;

/// Tempo acumulado do vento
wind_time = random(1000);

/// Oscilação lenta da intensidade
wind_breath_time = random(1000);

/// Intensidade máxima da respiração
wind_breath_amount = 0.40;

/// Velocidade da respiração
wind_breath_speed = 0.004;

/// Intensidade final usada pelas plantas
wind_final_strength = 0;