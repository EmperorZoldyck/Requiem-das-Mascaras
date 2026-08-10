
enum NAV_STATE
{
    NAV_STATE_NONE,         // Agente sem destino e sem path
    NAV_STATE_IDLE,         // Destino definido, aguardando cálculo
    NAV_STATE_CALCULATING,  // Path sendo calculado neste frame
    NAV_STATE_FOLLOWING,    // Seguindo o path normalmente
    NAV_STATE_PAUSED,       // Path pausado (mantém posição no path)
    NAV_STATE_ARRIVED,      // Chegou ao destino final
    NAV_STATE_FAILED,       // mp_grid_path não encontrou caminho
    NAV_STATE_CANCELLED     // Path cancelado manualmente
}

enum NAV_LOOP_MODE
{
    NAV_LOOP_NONE,      // Para ao chegar no último nó
    NAV_LOOP_LOOP,      // Volta ao nó 1 ao chegar no fim
    NAV_LOOP_PINGPONG,  // Inverte direção ao chegar nas pontas
    NAV_LOOP_REVERSE    // Percorre o path de trás para frente uma vez
}

enum NAV_GRID_STATE
{
    NAV_GRID_CLEAN,  // Grid não precisa reconstrução
    NAV_GRID_DIRTY   // Grid marcada para reconstrução no próximo ciclo
}

// ---------------------------------------------------------
// NOVO NA v1.1
// ---------------------------------------------------------

enum NAV_UPDATE_POLICY
{
    NAV_UPDATE_ALWAYS,  // Atualiza todo Step 
    NAV_UPDATE_TIMER,   // Atualiza a cada N steps (nav_update_interval)
    NAV_UPDATE_MANUAL,  // Só atualiza quando o usuário chamar scr_nav_agent_update_manual
    NAV_UPDATE_NEVER    // Nunca atualiza (path congelado, útil para pausar um agente específico)
}