cursor_update_hover();

#region Callbacks

if (cursor_target != noone)
{
    with (cursor_target)
    {
        if (mouse_check_button_pressed(mb_left))
        {
            if (variable_instance_exists(id, "cursor_on_left_click"))
            {
				if (is_callable(cursor_on_left_click))
                {
					cursor_on_left_click();
				}
            }
        }

        if (mouse_check_button_pressed(mb_right))
        {
            if (variable_instance_exists(id, "cursor_on_right_click"))
            {
				if (is_callable(cursor_on_right_click))
                {
					cursor_on_right_click();
				}
            }
        }
    }
}

#endregion

#region Efeitos Visuais

cursor_effects_update();

#endregion
