var _offset = final_offset;

draw_sprite_pos(

    sprite_index,
    image_index,

    bbox_left + _offset,
    bbox_top,

    bbox_right + _offset,
    bbox_top,

    bbox_right,
    bbox_bottom,

    bbox_left,
    bbox_bottom,

    image_alpha

);

if (show_debug)
{
    draw_set_alpha(0.25);

    draw_set_color(c_lime);

    draw_rectangle(

        bbox_left,

        bbox_bottom - collision_height,

        bbox_right,

        bbox_bottom,

        false

    );

    draw_circle(
        x,
        bbox_bottom,
        affect_radius,
        false
    );

    draw_set_alpha(1);

    draw_set_color(c_white);

    draw_text(

        x,

        bbox_top - 16,

        string_format(final_offset, 1, 2)

    );
}