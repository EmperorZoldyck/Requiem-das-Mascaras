if(debug_enabled)
{
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);

    draw_set_color(c_white);

    draw_text(
        20,
        20,
        "Blood Debug"
    );

    draw_text(
        20,
        40,
        "Particles: " + string(stats_particles)
    );

    draw_text(
        20,
        60,
        "Buffer: " + string(stats_buffer)
    );

    draw_text(
        20,
        80,
        "Surface: " + string(surface_exists(surface_blood))
    );
	
	draw_text(
	    20,
	    100,
	    "Enabled: " + string(blood_enabled)
	);

	draw_text(
	    20,
	    120,
	    "Quality: " + string(quality)
	);
}