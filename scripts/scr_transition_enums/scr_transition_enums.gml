enum TRANSITION_MODE
{
    OUT,
    IN
}

enum TRANSITION_DIRECTION
{
    HOR_LR,           // Horizontal Esquerda -> Direita
    HOR_RL,           // Horizontal Direita -> Esquerda

    VER_TB,           // Vertical Cima -> Baixo
    VER_BT,           // Vertical Baixo -> Cima

    DIAG_TL,          // Diagonal Superior Esquerda -> Inferior Direita
    DIAG_TR,          // Diagonal Superior Direita -> Inferior Esquerda
    DIAG_BL,          // Diagonal Inferior Esquerda -> Superior Direita
    DIAG_BR,          // Diagonal Inferior Direita -> Superior Esquerda

    RADIAL_OUT,       // Centro -> Fora
    RADIAL_IN,        // Fora -> Centro

    WAVE_HOR,         // Onda horizontal
    WAVE_VER,         // Onda vertical

    RANDOM_FILL,      // Tiles aleatórios

    CHECKER,          // Padrão xadrez

    SHOCKWAVE_CENTER, // Onda a partir do centro
    SHOCKWAVE_TL,     // Onda a partir do canto superior esquerdo
    SHOCKWAVE_TR,     // Onda a partir do canto superior direito
    SHOCKWAVE_BL,     // Onda a partir do canto inferior esquerdo
    SHOCKWAVE_BR,     // Onda a partir do canto inferior direito

    TETRIS_FALL       // Colunas caindo em tempos diferentes
}