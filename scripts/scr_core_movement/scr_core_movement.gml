function scr_move()
{
    scr_move_x();
    scr_move_y();
}

function scr_move_x()
{
    if(move_x == 0)
        return;

    if(place_meeting(x + move_x, y, move_collisions))
    {
        while(!place_meeting(x + sign(move_x), y, move_collisions))
        {
            x += sign(move_x);
        }

        move_x = 0;
    }

    x += move_x;
}

function scr_move_y()
{
    if(move_y == 0)
        return;

    if(place_meeting(x, y + move_y, move_collisions))
    {
        while(!place_meeting(x, y + sign(move_y), move_collisions))
        {
            y += sign(move_y);
        }

        move_y = 0;
    }

    y += move_y;
}

