/// @description Avança a animação da transição quadro a quadro e
/// controla a troca entre as fases OUT (cobrindo a tela) e IN
/// (revelando a tela), incluindo a troca/reinício de room opcional
/// e a autodestruição final da instância.

switch (mode)
{
    case TRANSITION_MODE.OUT:

        // Avançando o índice de frame da sprite até a transição
        // terminar de cobrir a tela.
        if (current_sprite < final_frame_index)
        {
            current_sprite += sprite_increment;
        }
        else
        {
            // Fase OUT concluída - troca para a fase IN (revelar).
            mode = TRANSITION_MODE.IN;

            if (destination_room != noone)
            {
                if (room_exists(destination_room))
                {
                    room_goto(destination_room);
                }
            }
            else if (restart)
            {
                room_restart();
            }
        }

    break;

    case TRANSITION_MODE.IN:

        // Revertendo o efeito para revelar a room por baixo.
        if (current_sprite > 0)
        {
            current_sprite -= sprite_increment;
        }
        else
        {
            // Fase IN concluída - a instância não é mais necessária.
            instance_destroy(id);
            exit;
        }

    break;
}